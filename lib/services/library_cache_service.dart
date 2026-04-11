import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../models/cached_library_item.dart';
import '../models/library.dart';

/// Service for caching library items with Hive.
/// Implements a sliding window cache with disk persistence.
class LibraryCacheService {
  static const String _boxName = 'library_cache';
  static const int _maxDiskPages = 50; // ~1000 items max on disk
  static const String _encryptionKeyName = 'hive_library_cache_key';

  Box<CachedLibraryItem>? _box;
  bool _initialized = false;

  /// Initializes the cache service.
  /// Must be called before any other methods.
  /// If [customPath] is provided, uses that instead of app documents dir.
  /// If [testCipher] is provided, skips secure storage (para tests).
  Future<void> init({String? customPath, HiveAesCipher? testCipher}) async {
    if (_initialized) return;

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(CachedLibraryItemAdapter());
    }

    if (customPath != null) {
      Hive.init(customPath);
    } else {
      final appDocDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocDir.path);
    }

    final cipher = testCipher ?? await _getOrCreateCipher();

    // Si la box existía sin cifrar, borrarla y empezar de cero (es cache — pérdida aceptable)
    try {
      _box = await Hive.openBox<CachedLibraryItem>(_boxName,
          encryptionCipher: cipher);
    } catch (e) {
      debugPrint('[LibraryCache] Error abriendo box cifrado, recreando: $e');
      await Hive.deleteBoxFromDisk(_boxName);
      _box = await Hive.openBox<CachedLibraryItem>(_boxName,
          encryptionCipher: cipher);
    }
    _initialized = true;
  }

  Future<HiveAesCipher> _getOrCreateCipher() async {
    const storage = FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );
    var keyString = await storage.read(key: _encryptionKeyName);
    if (keyString == null) {
      final key = Hive.generateSecureKey();
      keyString = base64Url.encode(key);
      await storage.write(key: _encryptionKeyName, value: keyString);
    }
    return HiveAesCipher(base64Url.decode(keyString));
  }

  /// Ensures the service is initialized.
  void _ensureInitialized() {
    if (!_initialized || _box == null) {
      throw StateError('LibraryCacheService not initialized. Call init() first.');
    }
  }

  /// Gets a page of cached items.
  /// Returns null if the page is not in cache or filters don't match.
  List<LibraryItem>? getPage({
    required int pageNumber,
    required String filterHash,
  }) {
    _ensureInitialized();
    final prefix = CachedLibraryItem.pageKeyPrefix(filterHash, pageNumber);

    final items = <LibraryItem>[];

    // Collect all items for this page
    for (final key in _box!.keys) {
      if (key.toString().startsWith(prefix)) {
        final cached = _box!.get(key);
        if (cached != null) {
          items.add(_toLibraryItem(cached));
        }
      }
    }

    if (items.isEmpty) return null;

    // Sort by position
    items.sort((a, b) {
      final aCached = _box!.get('${prefix}0')!;
      final bCached = _box!.get('${prefix}0')!;
      return aCached.positionInPage.compareTo(bCached.positionInPage);
    });

    return items;
  }

  /// Gets the total count from cache (stored on first item of page 1).
  int? getTotalCount(String filterHash) {
    _ensureInitialized();
    final firstItem = _box!.get('${filterHash}_1_0');
    return firstItem?.totalCount;
  }

  /// Stores a page of items in cache.
  /// Automatically cleans up old pages if exceeding max disk pages.
  Future<void> storePage({
    required List<LibraryItem> items,
    required int pageNumber,
    required String filterHash,
    required int totalCount,
  }) async {
    _ensureInitialized();

    // Store items
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      final cached = CachedLibraryItem(
        id: item.id,
        catalogCardId: item.catalogCardId,
        cardName: item.cardName,
        imageUri: item.imageUri,
        quantity: item.quantity,
        condition: item.condition,
        language: item.language,
        isFoil: item.isFoil,
        locationId: item.locationId,
        locationName: item.locationName,
        deckId: item.deckId,
        deckName: item.deckName,
        deckLocationName: item.deckLocationName,
        createdAt: item.createdAt,
        updatedAt: item.updatedAt,
        pageNumber: pageNumber,
        positionInPage: i,
        filterHash: filterHash,
        totalCount: i == 0 && pageNumber == 1 ? totalCount : null,
      );

      await _box!.put(cached.cacheKey, cached);
    }

    // Clean up old pages if needed
    await _cleanupOldPages(pageNumber);
  }

  /// Invalidates a specific item in cache.
  Future<void> invalidateItem(String itemId) async {
    _ensureInitialized();

    final keysToDelete = <dynamic>[];
    for (final key in _box!.keys) {
      final cached = _box!.get(key);
      if (cached?.id == itemId) {
        keysToDelete.add(key);
      }
    }

    for (final key in keysToDelete) {
      await _box!.delete(key);
    }
  }

  /// Updates an item in cache.
  /// If the item is not in cache, does nothing.
  Future<void> updateItem(LibraryItem updatedItem) async {
    _ensureInitialized();

    for (final key in _box!.keys) {
      final cached = _box!.get(key);
      if (cached?.id == updatedItem.id) {
        final newCached = CachedLibraryItem(
          id: updatedItem.id,
          catalogCardId: updatedItem.catalogCardId,
          cardName: updatedItem.cardName,
          imageUri: updatedItem.imageUri,
          quantity: updatedItem.quantity,
          condition: updatedItem.condition,
          language: updatedItem.language,
          isFoil: updatedItem.isFoil,
          locationId: updatedItem.locationId,
          locationName: updatedItem.locationName,
          deckId: updatedItem.deckId,
          deckName: updatedItem.deckName,
          deckLocationName: updatedItem.deckLocationName,
          createdAt: updatedItem.createdAt,
          updatedAt: updatedItem.updatedAt,
          pageNumber: cached!.pageNumber,
          positionInPage: cached.positionInPage,
          filterHash: cached.filterHash,
          totalCount: cached.totalCount,
        );
        await _box!.put(key, newCached);
        break;
      }
    }
  }

  /// Clears all cached data.
  Future<void> clearAll() async {
    _ensureInitialized();
    await _box!.clear();
  }

  /// Clears cache for a specific filter hash.
  Future<void> clearForFilter(String filterHash) async {
    _ensureInitialized();

    final keysToDelete = <dynamic>[];
    for (final key in _box!.keys) {
      if (key.toString().startsWith(filterHash)) {
        keysToDelete.add(key);
      }
    }

    for (final key in keysToDelete) {
      await _box!.delete(key);
    }
  }

  /// Removes old pages when exceeding max disk pages.
  Future<void> _cleanupOldPages(int currentPage) async {
    // Get all unique page numbers
    final pageNumbers = <int>{};
    for (final key in _box!.keys) {
      final cached = _box!.get(key);
      if (cached != null) {
        pageNumbers.add(cached.pageNumber);
      }
    }

    // If we have more than max pages, remove the oldest ones
    if (pageNumbers.length > _maxDiskPages) {
      final sortedPages = pageNumbers.toList()..sort();
      final pagesToRemove = sortedPages.take(sortedPages.length - _maxDiskPages);

      for (final pageNum in pagesToRemove) {
        // Remove all items from this page
        final keysToDelete = <dynamic>[];
        for (final key in _box!.keys) {
          final cached = _box!.get(key);
          if (cached?.pageNumber == pageNum) {
            keysToDelete.add(key);
          }
        }
        for (final key in keysToDelete) {
          await _box!.delete(key);
        }
      }
    }
  }

  /// Converts a CachedLibraryItem to LibraryItem.
  LibraryItem _toLibraryItem(CachedLibraryItem cached) {
    return LibraryItem(
      id: cached.id,
      catalogCardId: cached.catalogCardId,
      cardName: cached.cardName,
      imageUri: cached.imageUri,
      quantity: cached.quantity,
      condition: cached.condition,
      language: cached.language,
      isFoil: cached.isFoil,
      locationId: cached.locationId,
      locationName: cached.locationName,
      deckId: cached.deckId,
      deckName: cached.deckName,
      deckLocationName: cached.deckLocationName,
      createdAt: cached.createdAt,
      updatedAt: cached.updatedAt,
    );
  }

  /// Gets the number of items currently in cache.
  int get cachedItemCount {
    _ensureInitialized();
    return _box!.length;
  }

  /// Disposes the cache service.
  Future<void> dispose() async {
    await _box?.close();
    _initialized = false;
  }
}
