import 'dart:math';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Encodea un frame del preview a JPEG para mandar a /ocr/extract.
///
/// La conversión YUV→RGB es pura Dart y pesada: corre en isolate via
/// compute() para no bloquear el UI thread. Los bytes de los planos se
/// copian ANTES de cruzar el isolate: la memoria nativa del frame puede
/// reciclarse cuando el callback del stream devuelve.
///
/// Formatos: yuv420 de 3 planos (default Android) y bgra8888 (default iOS).
/// Downsample x2 si el lado largo es >= 2000 px (4K → ~1080p): el OCR del
/// nombre no necesita más resolución y son 4x menos píxeles.
///
/// [sensorOrientation]: ángulo horario (valor de CameraDescription en
/// Android) para dejar el frame en orientación de display, igual que lo que
/// produce takePicture. Sin rotación, los frames de stream llegan en
/// orientación de sensor (landscape) y el OCR server no lee texto lateral.
Future<Uint8List?> encodeFrameToJpeg(
  CameraImage frame, {
  int sensorOrientation = 0,
}) async {
  try {
    final data = _FrameData(
      width: frame.width,
      height: frame.height,
      group: frame.format.group,
      sensorOrientation: sensorOrientation,
      planes: frame.planes
          .map(
            (p) => FramePlane(
              bytes: Uint8List.fromList(p.bytes),
              bytesPerRow: p.bytesPerRow,
              bytesPerPixel: p.bytesPerPixel ?? 1,
            ),
          )
          .toList(growable: false),
    );
    return compute(_encodeTask, data);
  } catch (e) {
    debugPrint('[FrameEncoder] frame descartado: $e');
    return null;
  }
}

/// Plano de frame ya copiado a memoria Dart. [bytesPerPixel] es null en iOS
/// del lado del plugin: ahí el layout es fijo (4 para bgra, 1 para planos Y).
class FramePlane {
  const FramePlane({
    required this.bytes,
    required this.bytesPerRow,
    this.bytesPerPixel = 1,
  });

  final Uint8List bytes;
  final int bytesPerRow;
  final int bytesPerPixel;
}

/// Conversión + encode sobre datos de frame ya copiados. Punto de entrada
/// testeable sin CameraImage (el plugin no permite construir uno sintético
/// sin importar camera_platform_interface).
Uint8List? encodeFrameDataToJpeg({
  required int width,
  required int height,
  required ImageFormatGroup group,
  required List<FramePlane> planes,
  int sensorOrientation = 0,
}) {
  return _encodeTask(_FrameData(
    width: width,
    height: height,
    group: group,
    sensorOrientation: sensorOrientation,
    planes: planes,
  ));
}

class _FrameData {
  const _FrameData({
    required this.width,
    required this.height,
    required this.group,
    required this.planes,
    this.sensorOrientation = 0,
  });

  final int width;
  final int height;
  final ImageFormatGroup group;
  final int sensorOrientation;
  final List<FramePlane> planes;
}

Uint8List? _encodeTask(_FrameData d) {
  try {
    img.Image image;
    if (d.group == ImageFormatGroup.bgra8888) {
      image = _fromBgra(d);
    } else if (d.group == ImageFormatGroup.yuv420) {
      image = _fromYuv420(d);
    } else {
      return null;
    }
    // copyRotate con ángulo positivo = horario (misma convención de
    // sensorOrientation en Android: ángulo a girar la imagen del sensor
    // para mostrarla derecha).
    if (d.sensorOrientation % 360 != 0) {
      image = img.copyRotate(image, angle: d.sensorOrientation);
    }
    return Uint8List.fromList(img.encodeJpg(image, quality: 85));
  } catch (e) {
    debugPrint('[FrameEncoder] conversión falló (frame descartado): $e');
    return null;
  }
}

int _clamp8(double v) {
  final r = v.round();
  return r < 0 ? 0 : (r > 255 ? 255 : r);
}

int _stepFor(int width, int height) => max(width, height) >= 2000 ? 2 : 1;

img.Image _fromYuv420(_FrameData d) {
  final y = d.planes[0];
  final u = d.planes[1];
  final v = d.planes[2];
  final step = _stepFor(d.width, d.height);
  final outW = d.width ~/ step;
  final outH = d.height ~/ step;
  final rgb = Uint8List(outW * outH * 3);
  var i = 0;
  for (var oy = 0; oy < outH; oy++) {
    final sy = oy * step;
    final uvRow = (sy >> 1);
    for (var ox = 0; ox < outW; ox++) {
      final sx = ox * step;
      final luma = y.bytes[sy * y.bytesPerRow + sx * y.bytesPerPixel];
      final cb = u.bytes[uvRow * u.bytesPerRow + (sx >> 1) * u.bytesPerPixel] - 128;
      final cr = v.bytes[uvRow * v.bytesPerRow + (sx >> 1) * v.bytesPerPixel] - 128;
      rgb[i++] = _clamp8(luma + 1.402 * cr);
      rgb[i++] = _clamp8(luma - 0.344136 * cb - 0.714136 * cr);
      rgb[i++] = _clamp8(luma + 1.772 * cb);
    }
  }
  return _rgbImage(rgb, outW, outH);
}

img.Image _fromBgra(_FrameData d) {
  final p = d.planes[0];
  final step = _stepFor(d.width, d.height);
  final outW = d.width ~/ step;
  final outH = d.height ~/ step;
  final rgb = Uint8List(outW * outH * 3);
  var i = 0;
  for (var oy = 0; oy < outH; oy++) {
    final rowBase = oy * step * p.bytesPerRow;
    for (var ox = 0; ox < outW; ox++) {
      final o = rowBase + ox * step * 4;
      rgb[i++] = p.bytes[o + 2];
      rgb[i++] = p.bytes[o + 1];
      rgb[i++] = p.bytes[o];
    }
  }
  return _rgbImage(rgb, outW, outH);
}

img.Image _rgbImage(Uint8List rgb, int width, int height) {
  return img.Image.fromBytes(
    width: width,
    height: height,
    bytes: rgb.buffer,
    numChannels: 3,
    order: img.ChannelOrder.rgb,
  );
}
