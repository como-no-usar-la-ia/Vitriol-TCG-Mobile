import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:mtcg_mobile/features/scan/utils/frame_encoder.dart';

FramePlane _plane(Uint8List bytes, int bytesPerRow, {int bytesPerPixel = 1}) {
  return FramePlane(
    bytes: bytes,
    bytesPerRow: bytesPerRow,
    bytesPerPixel: bytesPerPixel,
  );
}

/// Frame YUV420 planar sintético de color uniforme (Y, Cb, Cr fijos).
List<FramePlane> _yuvPlanes(
  int width,
  int height, {
  required int luma,
  required int cb,
  required int cr,
  int uvBytesPerPixel = 1,
}) {
  final yPlane = Uint8List(width * height)..fillRange(0, width * height, luma);
  final uvW = width ~/ 2;
  final uvH = height ~/ 2;
  final uvLen = uvW * uvH * uvBytesPerPixel;
  final uPlane = Uint8List(uvLen)..fillRange(0, uvLen, cb);
  final vPlane = Uint8List(uvLen)..fillRange(0, uvLen, cr);
  return [
    _plane(yPlane, width),
    _plane(uPlane, uvW * uvBytesPerPixel, bytesPerPixel: uvBytesPerPixel),
    _plane(vPlane, uvW * uvBytesPerPixel, bytesPerPixel: uvBytesPerPixel),
  ];
}

FramePlane _bgraPlane(int width, int height, int b, int g, int r) {
  final bytes = Uint8List(width * height * 4);
  for (var i = 0; i < width * height; i++) {
    bytes[i * 4] = b;
    bytes[i * 4 + 1] = g;
    bytes[i * 4 + 2] = r;
    bytes[i * 4 + 3] = 255;
  }
  return _plane(bytes, width * 4);
}

void main() {
  group('encodeFrameDataToJpeg', () {
    test('YUV420 rojo puro produce JPEG con tono rojo', () {
      // Y=82, Cb=90, Cr=240 → R≈239, G≈15, B≈15 (BT.601).
      final jpeg = encodeFrameDataToJpeg(
        width: 64,
        height: 48,
        group: ImageFormatGroup.yuv420,
        planes: _yuvPlanes(64, 48, luma: 82, cb: 90, cr: 240),
      );

      expect(jpeg, isNotNull);
      final decoded = img.decodeJpg(jpeg!);
      expect(decoded, isNotNull);
      expect(decoded!.width, 64);
      expect(decoded.height, 48);
      final px = decoded.getPixel(decoded.width ~/ 2, decoded.height ~/ 2);
      // Tolerancia amplia: el JPEG comprime croma.
      expect(px.r, greaterThan(190));
      expect(px.g, lessThan(60));
      expect(px.b, lessThan(60));
    });

    test('YUV420 semi-planar (bytesPerPixel=2, layout Android) mismo color', () {
      final jpeg = encodeFrameDataToJpeg(
        width: 64,
        height: 48,
        group: ImageFormatGroup.yuv420,
        planes: _yuvPlanes(
          64,
          48,
          luma: 82,
          cb: 90,
          cr: 240,
          uvBytesPerPixel: 2,
        ),
      );

      final decoded = img.decodeJpg(jpeg!);
      final px = decoded!.getPixel(decoded.width ~/ 2, decoded.height ~/ 2);
      expect(px.r, greaterThan(190));
      expect(px.g, lessThan(60));
    });

    test('downsample x2 con lado largo >= 2000 px', () {
      // 2048x32 → step 2 → salida 1024x16. Gris neutro (Cb=Cr=128).
      final jpeg = encodeFrameDataToJpeg(
        width: 2048,
        height: 32,
        group: ImageFormatGroup.yuv420,
        planes: _yuvPlanes(2048, 32, luma: 200, cb: 128, cr: 128),
      );

      final decoded = img.decodeJpg(jpeg!);
      expect(decoded!.width, 1024);
      expect(decoded.height, 16);
      final px = decoded.getPixel(512, 8);
      expect(px.r, greaterThan(180));
      expect(px.r, lessThan(220));
    });

    test('BGRA8888 azul puro produce JPEG con tono azul', () {
      final jpeg = encodeFrameDataToJpeg(
        width: 32,
        height: 32,
        group: ImageFormatGroup.bgra8888,
        planes: [_bgraPlane(32, 32, 200, 100, 50)],
      );

      final decoded = img.decodeJpg(jpeg!);
      final px = decoded!.getPixel(16, 16);
      expect(px.b, greaterThan(150));
      expect(px.g, inInclusiveRange(60, 140));
      expect(px.r, lessThan(90));
    });

    test('formato no soportado (jpeg) devuelve null', () {
      final jpeg = encodeFrameDataToJpeg(
        width: 32,
        height: 32,
        group: ImageFormatGroup.jpeg,
        planes: _yuvPlanes(32, 32, luma: 128, cb: 128, cr: 128),
      );

      expect(jpeg, isNull);
    });
  });

  group('rotación por sensorOrientation', () {
    /// YUV420 con mitad izquierda roja (Y=82, Cb=90, Cr=240) y mitad
    /// derecha azul (Y=29, Cb=255, Cr=107), para verificar el mapeo de la
    /// rotación en el JPEG resultante.
    List<FramePlane> _yuvSplitVertical(int width, int height) {
      final y = Uint8List(width * height);
      final uvW = width ~/ 2;
      final uvH = height ~/ 2;
      final u = Uint8List(uvW * uvH);
      final v = Uint8List(uvW * uvH);
      for (var row = 0; row < height; row++) {
        for (var col = 0; col < width; col++) {
          y[row * width + col] = col < width ~/ 2 ? 82 : 29;
        }
      }
      for (var row = 0; row < uvH; row++) {
        for (var col = 0; col < uvW; col++) {
          // cada muestra de croma cubre 2 px: roja si su par cae a la izquierda
          final red = col * 2 < width ~/ 2;
          u[row * uvW + col] = red ? 90 : 255;
          v[row * uvW + col] = red ? 240 : 107;
        }
      }
      return [
        _plane(y, width),
        _plane(u, uvW),
        _plane(v, uvW),
      ];
    }

    test('90° horario: 64x48 pasa a 48x64 y columnas del src quedan como filas', () {
      // dst(x,y) = src(y, H-1-x): la fila y del destino barre la columna y
      // del source → el split vertical rojo|azul queda horizontal arriba|abajo.
      final jpeg = encodeFrameDataToJpeg(
        width: 64,
        height: 48,
        group: ImageFormatGroup.yuv420,
        planes: _yuvSplitVertical(64, 48),
        sensorOrientation: 90,
      );

      final decoded = img.decodeJpg(jpeg!);
      expect(decoded!.width, 48);
      expect(decoded.height, 64);
      final top = decoded.getPixel(24, 16);
      expect(top.r, greaterThan(150));
      final bottom = decoded.getPixel(24, 48);
      expect(bottom.b, greaterThan(150));
    });

    test('sensorOrientation 0 deja el frame como viene', () {
      final jpeg = encodeFrameDataToJpeg(
        width: 64,
        height: 48,
        group: ImageFormatGroup.yuv420,
        planes: _yuvSplitVertical(64, 48),
      );

      final decoded = img.decodeJpg(jpeg!);
      expect(decoded!.width, 64);
      expect(decoded.height, 48);
      expect(decoded.getPixel(16, 24).r, greaterThan(150));
      expect(decoded.getPixel(48, 24).b, greaterThan(150));
    });
  });
}
