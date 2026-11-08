# .claude/architecture.md — mobile/
# Mapa de abstracciones reutilizables de ESTE repo.
# El agente lee esto ANTES de crear código nuevo para evitar duplicación.
# Generado por discover-project — 2026-09-29 (VIT-27 K3a), verificado contra código.

## Patrones base

| Patrón | Ubicación | Cuándo usar |
|--------|-----------|-------------|
| `AppConfig` | `lib/core/config/app_config.dart` | Única fuente del baseUrl: `--dart-define=API_BASE_URL` (default `https://vitrioltcg.com/api/v1`). Nunca hardcodear URLs |
| `dioProvider` | `lib/core/api/client.dart:15` | ÚNICO Dio de la app: timeouts 15s/30s, header JSON, `AuthInterceptor` inyectado. Consumirlo con ref.watch/read en services |
| `parseDioError` | `lib/core/api/client.dart:35` | Conversión DioException → `ApiError` (espejo de `frontend/src/lib/api/client.ts parseError`). Usar en TODO catch de services |
| `AuthInterceptor` | `lib/core/api/auth_interceptor.dart:13` | Adjunta access token y maneja refresh (QueuedInterceptorsWrapper). No duplicar lógica de tokens en services |
| `TokenStorage` | `lib/core/auth/token_storage.dart:4` | Tokens en flutter_secure_storage. Único punto de acceso a tokens |
| `AppPrefs` | `lib/core/prefs/app_prefs.dart:6` | Preferencias (flag de onboarding, futuras prefs) |
| `appRouterProvider` | `lib/core/router/app_router.dart:58` | GoRouter único: `refreshListenable` :64 escucha auth+onboarding; `redirect` :65 resuelve auth/splash. Rutas :94-190 |
| Tokens de diseño | `lib/core/theme/vitriol_theme.dart` — `VitrioleColors` :8, `VitrioleSpacing` :48, `VitrioleRadius` :61, `VitrioleFont` :78, `VitrioleTheme` :133 | TODO color/spacing/radius/fuente de UI sale de acá |
| Services HTTP | `lib/services/<domain>_service.dart` (AuthService :7, LibraryService :7, ...) | Toda llamada al BFF: clases puras sobre `dioProvider`, sin lógica de UI. 9 servicios: auth, deck, game, import, library, library_cache, location, ocr, search |
| Providers | `lib/providers/<domain>_provider.dart` | Riverpod StateNotifier + state freezed: auth, deck, game, import, library, location, scan, search, onboarding, profile_stats |
| Models | `lib/models/` | freezed + json_serializable, SIEMPRE snake_case contra el API (`.g.dart` generados; `cached_library_item` usa hive) |
| Validators | `lib/core/validators/validators.dart` | Validación de formularios compartida |
| `context_extensions` | `lib/core/extensions/context_extensions.dart` | Helpers de BuildContext (theming/navegación) |
| Widgets compartidos | `lib/features/shared/widgets/` — `EmptyState` (empty_state.dart:7), `SkeletonBox` (skeleton_box.dart:6), `KpiCard` (kpi_card.dart:6), `RarityBadge` (rarity_badge.dart:8), `LanguageBadge` (language_badge.dart:5), `DeckChip` (deck_chip.dart:16), `SimilarityBadge` (similarity_badge.dart:6), app_scaffold, app_drawer, card_image_viewer, error_snackbar, password_checklist, splash_screen, vitriol_symbol | Revisar acá ANTES de crear cualquier widget transversal |
| Fakes de test | `test/helpers/fake_services.dart` — FakeAuthService :22, FakeLibraryService :102, FakeSearchService :209, FakeDeckService :310, FakeGameService :342 + `test_app.dart` | Tests de widgets/providers: extender los fakes existentes, no crear mocks nuevos |
| l10n | `lib/l10n/app_es.arb` + `l10n.yaml` | Strings de UI en .arb (`generate: true` en pubspec.yaml:90); tras editar correr codegen |

## Rutas (GoRouter — lib/core/router/app_router.dart:94-190)

| Path | Pantalla |
|------|----------|
| `/splash` | SplashScreen |
| `/login` / `/register` / `/forgot-password` | Flujo de auth |
| `/onboarding` | Onboarding (una sola vez, flag en AppPrefs; el redirect del router lo maneja) |
| `/` | HomeScreen (dashboard) |
| `/collection` + `/:id` | CollectionScreen / detalle |
| `/locations` + `/:id` | LocationsScreen / detalle |
| `/decks` + `/:id` + `/:id/analysis` | DecksScreen / detalle / AnalysisTab |
| `/search` | SearchScreen (semántica, scope colección/catálogo) |
| `/scan` | ScanScreen (cámara + OCR) |
| `/profile` + `/profile/change-password` + `/profile/devices` | Perfil / cambio de contraseña / sesiones |
| `/import` | ImportScreen (CSV/XLSX, progreso por WebSocket) |

## Estructura de módulos

```
mobile/lib/
├── core/           # config, router, theme, api (dio), auth, prefs, validators, extensions, constants
├── models/         # freezed + json_serializable (+ hive cache)
├── services/       # 9 servicios Dio (auth, deck, game, import, library, library_cache, location, ocr, search)
├── providers/      # Riverpod StateNotifier + freezed states
├── l10n/           # app_es.arb
└── features/       # auth, collection, decks, home, import, locations, onboarding, profile, scan, search, shared/widgets
```

## Anti-patrones

- NO usar `Colors.black54`/`Colors.white`/`Colors.black` en UI → `VitrioleColors.*` (vitriol_theme.dart:8)
- NO usar `BorderRadius.circular(N)` con número fijo → `VitrioleRadius.*` (:61)
- NO hardcodear `fontFamily` → `VitrioleFont.display/body/mono` (:78)
- NO crear badge/chip nuevo sin revisar `RarityBadge`, `LanguageBadge`, `DeckChip`, `SimilarityBadge` (lib/features/shared/widgets/)
- NO crear estado vacío genérico → `EmptyState` (empty_state.dart:7)
- NO usar `Container` estático como placeholder de carga → `SkeletonBox` (skeleton_box.dart:6)
- NO instanciar `Dio()` en features/screens → `dioProvider` (client.dart:15)
- NO mostrar onboarding en cada sesión → flag en `AppPrefs` (app_prefs.dart:6); el redirect del router ya lo maneja
- Después de tocar anotaciones freezed/json/riverpod/hive → correr codegen (`dart run build_runner build --delete-conflicting-outputs`); los `.g.dart`/`.freezed.dart` NO se editan a mano

## Anti-patrones de testing

- Tests de services → `http_mock_adapter` sobre Dio (patrón de test/services/), no mockear las clases de service completas salvo vía los fakes de test/helpers/fake_services.dart
- Tests de widgets → fakes existentes + `TestApp` (test/helpers/test_app.dart); p.ej. `FakeDeckService` para pantallas que usan decks
- Models y states freezed → JSON real y equality directa, sin mocks (test/models/)
- 0 tests ejecutados NUNCA es éxito: `flutter test` de los módulos tocados en cada chunk

## Escaneo: detección de carta (2026-11)

Pipeline de encuadre del escaneo (`features/scan/utils/`), espejo del
server-side (`microservices/ocr` `_detect_card_region`):

| Pieza | Rol |
|-------|-----|
| `card_quad.dart` | Modelo inmutable del quad + geometría pura compartida (`cornersTlBr`, `quadDimensions`, `quadArea`, `isConvexQuad`). Mismos rangos de aspect/área que el OCR (semántica display: evaluar sobre el quad ROTADO a portrait) |
| `card_detector.dart` | Canny+findContours+approxPolyDP vía `opencv_dart` sobre plano Y downsamplado (stream) o bytes de imagen (foto/galería). Score área·cercanía-al-aspect. **Gate orientación-aware**: en plano landscape (sensor) la carta se ve acostada (7:5). Fallback al alineador cuando el contorno no cierra (`CardDetection.method` = contour/align/none) |
| `card_aligner.dart` | Motor centrado (puro Dart, sin FFI): barre un rect de carta desde el centro (offsets ±8%) midiendo energía de gradiente del perímetro (integral image); cobertura por lado (carta cortada no lockea) y confianza pico/mediana |
| `card_quad_tracker.dart` | Estabilidad temporal (IoU ≥0.8 en 3 frames consecutivos) para el gate de captura |
| `preview_quad_analyzer.dart` | Análisis del preview para el overlay en AMBOS modos (sin OCR): dueño del stream en foto, attach+`feed` desde el tap `onRawFrame` del StreamScanner en stream (plugin camera: un solo consumidor). Gracia de 2 frames nulos antes de reportar pérdida |
| `overlay_sweep.dart` | `sweepRect`: rect del barrido de búsqueda (centro → límites del guía, siempre en proporción de carta, easeOutCubic) |
| `image_crop.dart` | `cropToCardRegionWithQuad`: recorte por bounding+margen 2% y quad re-expresado en px del JPEG (`card_quad` del contrato); sin detección → recorte fijo histórico |

Flujo: foto/galería detectan sobre la imagen FINAL (no el preview —
discrepancia documentada); el stream detecta sobre el JPEG encodeado y los
frames sin carta no viajan al server (hint `no_card`). El contrato
`card_quad` es opcional end-to-end (mobile→BFF→OCR, backward compatible).
El overlay (`scan_overlay.dart`) tiene dos estados constantes: barrido de
búsqueda animado (sin quad) y lock sobre el quad detectado (amarillo
inestable / verde estable).

⚠️ Deps: `opencv_dart ^1.3.3` + pin exacto `dartcv4: 1.0.1` (los bindings
deben matchear el tag nativo que el paquete compila; con 1.1.7 crashea el
FFI). Tests FFI del detector requieren lib nativa host: `DARTCV_LIB_PATH`
(ver README sección "Tests del detector de carta").

## Notas

- Flutter vía fvm: `/home/desarrollador/fvm/versions/3.24.0/bin/flutter` (analysis_options.yaml incluye flutter_lints).
- Estado 2026-09-29: `flutter analyze` → 4 issues en archivos del WIP del board (scan_screen.dart, stream_scanner.dart); `flutter test` → +294 / -5 (fallos preexistentes en test/widgets/search/search_screen_test.dart). No son deuda de este manifest; se citan como línea de base.
- Estado 2026-11-08 (detección de carta): `flutter analyze` → 0 issues; `flutter test` → +370 / -1 (el fallo es `OcrService.checkHealth returns false on network error`, que cuelga 30s sin DNS en sandbox — preexistente, pasa con red).
- Estado 2026-11-08 (recuadro continuo + alineador): `flutter analyze` → 0 issues; `flutter test` → +388 / ~12 skip (FFI sin lib en CI) / -1 (el mismo preexistente de checkHealth).
- Integration tests (integration_test/: auth_flow_test.dart, collection_flow_test.dart) requieren dispositivo/emulador: `flutter test integration_test`.
