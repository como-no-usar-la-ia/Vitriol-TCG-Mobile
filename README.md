# MTCG Mobile

Cliente móvil nativo para el sistema de gestión de colecciones de TCG (Magic: The Gathering, Pokémon, Yu-Gi-Oh!, Lairen TCG).

## Tech Stack

- Flutter 3.24
- Dart 3.5
- Riverpod 2.x (state management)
- GoRouter 14 (navigation)
- Dio 5 (HTTP client)
- freezed + json_serializable (modelos inmutables)
- camera + image_picker (escaneo de cartas)
- cached_network_image (imágenes de cartas)
- Hive 2.2 (caché local)

## Features implementados

### Fase 0: Setup ✅
- Proyecto base con Riverpod + GoRouter
- Auth JWT con refresh automático
- Logout callback global

### Fase 1: CRUD Colección ✅
- Listado de cartas con paginación
- Agregar/editar/eliminar items
- Filtros por condición, foil, ubicación

### Fase 2: Escaneo OCR ✅
- Cámara con marco 5:7 para cartas
- OCR multi-región (nombre + set info)
- Detección de idioma automática
- Exact match flow (set + collector number)
- Quick add form post-escaneo
- Feedback de progreso: "¡Capturado! Podés mover la cámara"
- **Batch mode:** Configurar contenedor/mazo una vez, aplicar a todas las cartas de la sesión
- Fuzzy matching para OCR (n→ñ, acentos) - backend

### Fase 3: Locations/Decks/Search ✅
- CRUD de contenedores
- CRUD de mazos
- Búsqueda semántica con filtros
- CardImageViewer (modal de imagen con zoom)
- **Sideboard:** toggle para marcar cartas como sideboard en mazos
- **Comandante:** selección de comandante para formato Commander
- **Deck Analysis:** validación de formatos, análisis de mana curve, sugerencias

### Fase 3.5: Rediseño Colección + Caché Hive ✅
- **GridView responsive** en lugar de ListView (1/2/3 columnas según ancho)
- **ItemCard vertical** con imagen arriba, info compacta abajo
- **Backdrop blur** + fondo translúcido en info section
- **Caché Hive** para library items (offline-first, ventana deslizante)
- Nuevos widgets: QuantitySelector, ConditionBadge
- Sliding window: max 3 páginas en RAM (~60 items)

### Fase 4: Diseño Vitriol — Filtros + Detalle ✅
- **Search — filtros avanzados completos:** COLOR (W/U/B/R/G/C), RAREZA (C/U/R/M), TIPO, CMC (pills 0-6 + 7+)
  - CMC calculado client-side desde `manaCost` (e.g. `{2}{R}{G}` → 4); no requiere cambio de backend
  - Filtros client-side sobre resultados del API (sin round-trip extra)
  - `Limpiar filtros` resetea todos los filtros activos
- **`CollectionItemScreen` — hero layout completo:**
  - `SliverAppBar` con parallax, imagen de carta a full-width (con `Hero` tag y `CachedNetworkImage`)
  - Placeholder alquímico (`_CardPlaceholder`) cuando no hay imagen
  - Badges: `ConditionBadge`, `_LanguagePill`, `_FoilPill`, `_QuantityPill`
  - Secciones de datos: ubicación, mazo, sideboard, fechas (con `_InfoSection` / `_DataRow`)
  - Acciones inline: editar (abre `ItemFormSheet.edit`) y eliminar (con `AlertDialog` de confirmación)
  - CTA "Agregar otra copia" → abre `ItemFormSheet.add()`
  - Ícono de zoom → abre `CardImageViewer`

## Comandos de desarrollo

```bash
cd /home/desarrollador/ProyectoMagicTCG/mobile

# Instalar dependencias
flutter pub get

# Generar código (modelos freezed, providers)
flutter pub run build_runner build --delete-conflicting-outputs

# Correr en dispositivo conectado
# - Contra el entorno de test (túnel notebook; make tunnel-up en infra/):
flutter run --flavor qa -d <device_id> --dart-define=API_BASE_URL=https://test.vitrioltcg.com/api/v1
# - Contra producción (homelab):
# flutter run --flavor prod -d <device_id> --dart-define=API_BASE_URL=https://vitrioltcg.com/api/v1

# Build APK debug (flavor qa → entorno de test)
flutter build apk --debug --flavor qa --dart-define=API_BASE_URL=https://test.vitrioltcg.com/api/v1
# APK en: build/app/outputs/flutter-apk/app-qa-debug.apk

# Build APK release (flavor prod → producción; firmado con debug key hasta tener keystore)
flutter build apk --release --flavor prod --dart-define=API_BASE_URL=https://vitrioltcg.com/api/v1
# APK en: build/app/outputs/flutter-apk/app-prod-release.apk

# Build sin Android SDK local (Docker con la imagen de la CI; útil si el SDK
# no está instalado o el runner del homelab está apagado). El sed neutraliza
# org.gradle.java.home del gradle.properties (apunta al JBR de Android Studio,
# inexistente en la imagen). El mount de ~/.android es OBLIGATORIO: sin él el
# container firma con una debug keystore efímera propia y Android rechaza la
# instalación con "conflicto de paquete" sobre la app ya instalada. Volúmenes
# nombrados = NDK/CMake y caches persisten entre builds.
docker run --rm \
  -v "$PWD":/app -w /app \
  -v ~/.android:/root/.android \
  -v mtcg-android-sdk:/opt/android-sdk-linux \
  -v mtcg-gradle-cache:/root/.gradle \
  -v mtcg-pub-cache:/root/.pub-cache \
  ghcr.io/cirruslabs/flutter:3.24.0 \
  sh -c 'cp android/gradle.properties /tmp/gp.bak && sed -i "/org.gradle.java.home/d" android/gradle.properties && flutter pub get && flutter build apk --debug --flavor qa --dart-define=API_BASE_URL=https://test.vitrioltcg.com/api/v1; BUILD=$?; cp /tmp/gp.bak android/gradle.properties; exit $BUILD'
# APK en la misma ruta; los archivos que deja el container (root) se corrigen con:
# docker run --rm -v "$PWD":/app alpine chown -R $(id -u):$(id -g) /app/build /app/.dart_tool
# NOTA: el `flutter pub get` dentro del container es OBLIGATORIO si se corrió
# pub get/analyze/test en el host: .dart_tool/package_config.json queda con
# rutas absolutas del host (/home/.../fvm, ~/.pub-cache) inexistentes en la
# imagen → todos los imports fallan y los switches exhaustivos explotan con
# el críptico "type 'dynamic' is not exhaustively matched".
# APK más liviano (solo arm64): agregar --target-platform android-arm64

# Análisis estático
flutter analyze

# Tests
flutter test

# Ver logs de la app
adb logcat -s ScanScreen:V flutter:V
```

## Flavors y ambientes

La app tiene dos flavors (dimension `environment`, en `android/app/build.gradle`):

| Flavor | Entorno | applicationId | Label | Versión |
|--------|---------|---------------|-------|---------|
| `qa` | test (`test.vitrioltcg.com`) | `com.mtcg.mtcg_mobile.test` | Vitriol TCG (Test) | `-test` |
| `prod` | producción (`vitrioltcg.com`) | `com.mtcg.mtcg_mobile` | Vitriol TCG | — |

- **El ambiente se fija en compile-time** vía `--dart-define=API_BASE_URL` (lo lee `AppConfig` en `lib/core/config/app_config.dart`). El par (flavor, API_BASE_URL) va siempre junto: el flavor empaqueta la identidad, el dart-define fija el backend.
- **Coexistencia:** al tener `applicationId` distinto, ambos APKs pueden instalarse lado a lado en el mismo dispositivo.
- El flavor del entorno de test se llama `qa` y no `test` porque AGP prohíbe nombres de flavor que empiecen con `test` (`ProductFlavor names cannot start with 'test'`).

## CI/CD

El pipeline vive en el template compartido `ci-templates/templates/mobile.yml` (incluido desde `.gitlab-ci.yml` de este repo, ref master):

- `analyze` + `test`: automáticos en cada push/MR (`flutter analyze`, `flutter test test/`).
- `build:debug-test`: manual — APK debug del flavor `qa` apuntando a test (`app-qa-debug.apk`).
- `build:release-prod`: manual y solo si el grupo tiene keystore configurado (variables `KEYSTORE_B64`, `KEY_ALIAS`, `KEY_PASSWORD`, `STORE_PASSWORD`); sin keystore el job ni aparece, para no generar nunca un release debug-firmado por accidente.

Los builds manuales se disparan desde GitLab (CI/CD → Pipelines → job ▶) o por API (`POST /projects/:id/pipeline` + `POST /projects/:id/jobs/:job_id/play`).

## Estructura del proyecto

```
lib/
├── main.dart
├── core/
│   └── api/                    # Dio client, interceptors, error handling
├── models/                     # Modelos freezed con @JsonKey
│   ├── auth.dart
│   ├── library.dart
│   ├── deck.dart
│   ├── search.dart
│   ├── ocr.dart
│   ├── game.dart
│   └── cached_library_item.dart  # Modelo Hive para caché
├── services/                   # Capa de red
│   ├── auth_service.dart
│   ├── library_service.dart
│   ├── library_cache_service.dart  # Caché Hive
│   ├── location_service.dart
│   ├── deck_service.dart
│   ├── search_service.dart
│   ├── ocr_service.dart
│   └── game_service.dart
├── providers/                  # Riverpod providers
│   ├── auth_provider.dart
│   ├── library_provider.dart
│   ├── location_provider.dart
│   ├── deck_provider.dart
│   ├── search_provider.dart
│   └── scan_provider.dart
├── features/
│   ├── auth/
│   │   └── login_screen.dart
│   ├── collection/
│   │   ├── collection_screen.dart
│   │   ├── collection_item_screen.dart
│   │   └── widgets/
│   │       ├── item_card.dart           # Diseño vertical con blur
│   │       ├── item_form_sheet.dart
│   │       ├── quantity_selector.dart   # +/- buttons
│   │       ├── condition_badge.dart     # Badge con colores
│   │       └── collection_stats_bar.dart
│   ├── locations/
│   │   ├── locations_screen.dart
│   │   ├── location_detail_screen.dart
│   │   └── widgets/
│   │       └── location_form_sheet.dart
│   ├── decks/
│   │   ├── decks_screen.dart
│   │   ├── deck_detail_screen.dart
│   │   └── widgets/
│   │       └── deck_form_sheet.dart
│   ├── search/
│   │   └── search_screen.dart
│   ├── scan/
│   │   ├── scan_screen.dart
│   │   ├── utils/
│   │   │   └── image_crop.dart
│   │   └── widgets/
│   │       ├── scan_overlay.dart
│   │       ├── scan_result_sheet.dart
│   │       ├── card_match_list.dart
│   │       └── quick_add_form.dart
│   └── shared/
│       └── widgets/
│           ├── app_drawer.dart
│           ├── error_snackbar.dart
│           └── card_image_viewer.dart
└── router/
    └── app_router.dart
```

## Configuración de cámara para escaneo

La pantalla de escaneo (`scan_screen.dart`) tiene configuración especial:

### Resolución
- `ResolutionPreset.max` para máxima calidad OCR

### Recuadro de encuadre (barrido + lock)
El overlay (`scan_overlay.dart`) tiene dos estados constantes, en ambos modos:

- **Buscando:** un rect en proporción de carta (5:7) barre desde el centro
  hasta los límites del marco guía en loop (`overlay_sweep.dart`). Nunca
  falta referencia de encuadre en pantalla.
- **Lock:** cuando la detección encuentra la carta, el rect frena sobre
  ella — amarillo ganando estabilidad, verde cuando es estable (3 frames
  con IoU ≥ 0.8). Al perder la carta hay una gracia de ~700ms (2 frames
  sin detección) antes de volver a barrer.

Detección con defensa en profundidad (`card_detector.dart`):
1. **Contornos** (Canny + findContours, OpenCV FFI): quad preciso con
   perspectiva. El gate de aspect es orientación-aware: en el plano
   landscape del sensor la carta se ve acostada (7:5).
2. **Alineador centrado** (`card_aligner.dart`, puro Dart): barrido de un
   rect 5:7 desde el centro con offsets ±8% midiendo energía de gradiente
   en el perímetro (integral image). Fallback cuando el contorno no
   cierra: fondo ruidoso, sleeve brillante, contraste bajo.

Plomería del analyzer (`preview_quad_analyzer.dart`): en modo foto es
dueño del image stream; en modo stream se alimenta del tap `onRawFrame`
del `StreamScanner` (el plugin camera permite un solo consumidor). Se
detiene y rearranca con el lifecycle — si no, quedaba "running" sobre un
controller dispuesto y el feedback moría con el primer background.

### Selección de cámara
Heurística para elegir cámara principal en dispositivos multi-cámara:
1. sensorOrientation == 90 (típico de cámara principal Android)
2. ID numérico más bajo (camera "0" suele ser principal)
3. Primera cámara trasera disponible

### Preview
- `OverflowBox` + `FittedBox` para mantener aspect ratio correcto
- Dimensiones invertidas del `previewSize` (landscape → portrait)

### Focus
- Auto-focus con punto central
- Botón manual de refocus (esquina superior derecha)

### Lifecycle
- Cámara se libera al ir a background (`inactive`)
- Se reinicializa al volver (`resumed`)

### Orientación
- Bloqueado a portrait durante escaneo
- Se restaura al salir

### Issues conocidos

| Issue | Descripción | Workaround |
|-------|-------------|------------|
| Preview vs captura OCR | Puede haber discrepancia menor entre el preview y la imagen enviada a OCR | Verificar encuadre antes de capturar |
| Enfoque | El auto-focus puede no ser óptimo en todos los dispositivos | Usar botón de refocus manual |

## CardImageViewer

Widget reutilizable para ver cartas con zoom:

```dart
CardImageViewer.show(
  context,
  imageUri: card.imageUri,
  cardName: card.name,
  setCode: 'M21',
  rarity: 'Rare',
);
```

Usado en: search_screen, item_card, collection_item_screen, scan_result_sheet, quick_add_form, item_form_sheet.

## Tests

```bash
# Todos los tests
flutter test

# Tests específicos
flutter test test/models/
flutter test test/providers/
flutter test test/widgets/

# Tests de integración (requiere dispositivo)
flutter test integration_test/
```

### Tests del detector de carta (FFI OpenCV)

`test/utils/card_detector_test.dart` usa OpenCV real vía FFI. En device la
lib nativa la compila el build de Flutter (plugin `opencv_dart`), pero en
`flutter test` (host) hay que proveerla:

```bash
# 1. Compilar la lib nativa una vez (guardada fuera del repo):
cmake -S ~/.pub-cache/hosted/pub.dev/opencv_dart-1.3.3/src -B /tmp/dartcv-build \
  -DCMAKE_BUILD_TYPE=Release
cmake --build /tmp/dartcv-build -j$(nproc)

# 2. Correr los tests apuntando a la lib:
export DARTCV_LIB_PATH=/tmp/dartcv-build/_deps/libdartcv-build/dartcv/libdartcv.so
export LD_LIBRARY_PATH="/tmp/dartcv-build/_deps/libopencv-src/ffmpeg/lib:$LD_LIBRARY_PATH"
flutter test test/utils/card_detector_test.dart
```

Sin `DARTCV_LIB_PATH` los tests FFI se skipean (los de geometría pura de
`card_quad_test.dart` corren siempre). Los bindings Dart están pineados a
`dartcv4: 1.0.1` para matchear el tag nativo que `opencv_dart 1.3.3`
compila (ver comentario en `pubspec.yaml`).

### Cobertura de widgets tests

| Archivo | Tests | Qué cubre |
|---------|-------|-----------|
| `test/widgets/collection/collection_screen_test.dart` | 14 | Loading, empty state, lista, FAB, RefreshIndicator, barra de búsqueda, debounce, sin resultados, offline banner, fuzzy fallback, clear search, reset al volver |
| `test/widgets/collection/collection_item_screen_test.dart` | 7 | Hero layout (nombre, not found, condición, foil, cantidad), CTA "Agregar otra copia" (visible + abre ItemFormSheet) |
| `test/widgets/search/search_screen_test.dart` | 14 | UI básica, resultados debounced, panel FILTROS AVANZADOS, secciones COLOR/RAREZA/TIPO/CMC, pills CMC 0-6/7+, filtrado client-side, limpiar filtros |

## Dispositivos de prueba

| Dispositivo | Android | Notas |
|-------------|---------|-------|
| Motorola GX290 | 10 (API 29) | Desarrollo USB |
| Motorola Edge 50 Pro | 14 | 3 cámaras traseras, APK manual |
| Android 15 genérico | 15 | APK manual |

## Dependencias clave

```yaml
dependencies:
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  go_router: ^14.2.0
  dio: ^5.4.3+1
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0
  camera: ^0.11.0+2
  image_picker: ^1.1.2
  permission_handler: ^11.3.1
  cached_network_image: ^3.3.1
  image: ^4.2.0

dev_dependencies:
  riverpod_generator: ^2.4.0
  build_runner: ^2.4.9
  freezed: ^2.5.2
  json_serializable: ^6.8.0
  flutter_test:
    sdk: flutter
  integration_test:
    sdk: flutter
```
