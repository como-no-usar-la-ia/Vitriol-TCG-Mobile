import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mtcg_mobile/models/cached_library_item.dart';
import 'package:mtcg_mobile/models/library.dart';
import 'package:mtcg_mobile/services/library_cache_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LibraryCacheService cacheService;
  late Directory tempDir;

  setUp(() async {
    // Create temp directory for test Hive storage
    tempDir = await Directory.systemTemp.createTemp('hive_test_');

    // Generar cipher de test sin usar FlutterSecureStorage
    final testKey = base64Url.encode(Hive.generateSecureKey());
    final testCipher = HiveAesCipher(base64Url.decode(testKey));

    cacheService = LibraryCacheService();
    await cacheService.init(customPath: tempDir.path, testCipher: testCipher);
  });

  tearDown(() async {
    await cacheService.clearAll();
    await cacheService.dispose();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('LibraryCacheService', () {
    group('storePage and getPage', () {
      test('stores and retrieves a page of items', () async {
        final items = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Lightning Bolt',
            quantity: 4,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
          const LibraryItem(
            id: 'item-2',
            catalogCardId: 'card-2',
            cardName: 'Counterspell',
            quantity: 2,
            isFoil: true,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];
        const filterHash = 'test-filter-hash';

        await cacheService.storePage(
          items: items,
          pageNumber: 1,
          filterHash: filterHash,
          totalCount: 2,
        );

        final retrieved = cacheService.getPage(
          pageNumber: 1,
          filterHash: filterHash,
        );

        expect(retrieved, isNotNull);
        expect(retrieved!.length, 2);
        expect(retrieved[0].cardName, 'Lightning Bolt');
        expect(retrieved[0].quantity, 4);
        expect(retrieved[1].cardName, 'Counterspell');
        expect(retrieved[1].isFoil, isTrue);
      });

      test('returns null for non-existent page', () {
        final retrieved = cacheService.getPage(
          pageNumber: 99,
          filterHash: 'non-existent',
        );

        expect(retrieved, isNull);
      });

      test('stores total count on first item of page 1', () async {
        final items = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Test Card',
            quantity: 1,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];
        const filterHash = 'total-count-test';

        await cacheService.storePage(
          items: items,
          pageNumber: 1,
          filterHash: filterHash,
          totalCount: 100,
        );

        final totalCount = cacheService.getTotalCount(filterHash);
        expect(totalCount, 100);
      });

      test('separates pages by filter hash', () async {
        final items1 = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Card A',
            quantity: 1,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];
        final items2 = [
          const LibraryItem(
            id: 'item-2',
            catalogCardId: 'card-2',
            cardName: 'Card B',
            quantity: 1,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];

        await cacheService.storePage(
          items: items1,
          pageNumber: 1,
          filterHash: 'filter-a',
          totalCount: 1,
        );
        await cacheService.storePage(
          items: items2,
          pageNumber: 1,
          filterHash: 'filter-b',
          totalCount: 1,
        );

        final retrievedA = cacheService.getPage(pageNumber: 1, filterHash: 'filter-a');
        final retrievedB = cacheService.getPage(pageNumber: 1, filterHash: 'filter-b');

        expect(retrievedA![0].cardName, 'Card A');
        expect(retrievedB![0].cardName, 'Card B');
      });
    });

    group('updateItem', () {
      test('updates existing item in cache', () async {
        final items = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Lightning Bolt',
            quantity: 4,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];
        const filterHash = 'update-test';

        await cacheService.storePage(
          items: items,
          pageNumber: 1,
          filterHash: filterHash,
          totalCount: 1,
        );

        const updatedItem = LibraryItem(
          id: 'item-1',
          catalogCardId: 'card-1',
          cardName: 'Lightning Bolt',
          quantity: 8,
          isFoil: true,
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-02T00:00:00Z',
        );

        await cacheService.updateItem(updatedItem);

        final retrieved = cacheService.getPage(pageNumber: 1, filterHash: filterHash);
        expect(retrieved![0].quantity, 8);
        expect(retrieved[0].isFoil, isTrue);
      });

      test('does nothing if item not in cache', () async {
        final items = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Lightning Bolt',
            quantity: 4,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];
        const filterHash = 'update-missing-test';

        await cacheService.storePage(
          items: items,
          pageNumber: 1,
          filterHash: filterHash,
          totalCount: 1,
        );

        const nonExistentItem = LibraryItem(
          id: 'item-999',
          catalogCardId: 'card-999',
          cardName: 'Unknown Card',
          quantity: 1,
          isFoil: false,
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-01T00:00:00Z',
        );

        // Should not throw
        await cacheService.updateItem(nonExistentItem);

        // Original item unchanged
        final retrieved = cacheService.getPage(pageNumber: 1, filterHash: filterHash);
        expect(retrieved!.length, 1);
        expect(retrieved[0].id, 'item-1');
      });
    });

    group('invalidateItem', () {
      test('removes item from cache', () async {
        final items = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Lightning Bolt',
            quantity: 4,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
          const LibraryItem(
            id: 'item-2',
            catalogCardId: 'card-2',
            cardName: 'Counterspell',
            quantity: 2,
            isFoil: true,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];
        const filterHash = 'invalidate-test';

        await cacheService.storePage(
          items: items,
          pageNumber: 1,
          filterHash: filterHash,
          totalCount: 2,
        );

        await cacheService.invalidateItem('item-1');

        // After invalidating one item, the page should be incomplete
        // getPage checks for items and returns null if list is empty
        // but since we only removed one item, let's verify the count
        expect(cacheService.cachedItemCount, 1);
      });
    });

    group('clearForFilter', () {
      test('clears only items for specific filter', () async {
        final items1 = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Card A',
            quantity: 1,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];
        final items2 = [
          const LibraryItem(
            id: 'item-2',
            catalogCardId: 'card-2',
            cardName: 'Card B',
            quantity: 1,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];

        await cacheService.storePage(
          items: items1,
          pageNumber: 1,
          filterHash: 'filter-a',
          totalCount: 1,
        );
        await cacheService.storePage(
          items: items2,
          pageNumber: 1,
          filterHash: 'filter-b',
          totalCount: 1,
        );

        await cacheService.clearForFilter('filter-a');

        expect(
          cacheService.getPage(pageNumber: 1, filterHash: 'filter-a'),
          isNull,
        );
        expect(
          cacheService.getPage(pageNumber: 1, filterHash: 'filter-b'),
          isNotNull,
        );
      });
    });

    group('clearAll', () {
      test('clears all cached items', () async {
        final items = [
          const LibraryItem(
            id: 'item-1',
            catalogCardId: 'card-1',
            cardName: 'Test Card',
            quantity: 1,
            isFoil: false,
            createdAt: '2026-01-01T00:00:00Z',
            updatedAt: '2026-01-01T00:00:00Z',
          ),
        ];

        await cacheService.storePage(
          items: items,
          pageNumber: 1,
          filterHash: 'filter-1',
          totalCount: 1,
        );
        await cacheService.storePage(
          items: items,
          pageNumber: 1,
          filterHash: 'filter-2',
          totalCount: 1,
        );

        await cacheService.clearAll();

        expect(cacheService.cachedItemCount, 0);
        expect(
          cacheService.getPage(pageNumber: 1, filterHash: 'filter-1'),
          isNull,
        );
        expect(
          cacheService.getPage(pageNumber: 1, filterHash: 'filter-2'),
          isNull,
        );
      });
    });

    group('CachedLibraryItem', () {
      test('generates consistent filter hash', () {
        final hash1 = CachedLibraryItem.generateFilterHash(
          searchQuery: 'bolt',
          condition: 'near_mint',
          foil: true,
          locationId: 'loc-1',
        );
        final hash2 = CachedLibraryItem.generateFilterHash(
          searchQuery: 'bolt',
          condition: 'near_mint',
          foil: true,
          locationId: 'loc-1',
        );

        expect(hash1, hash2);
      });

      test('generates different hash for different filters', () {
        final hash1 = CachedLibraryItem.generateFilterHash(
          searchQuery: 'bolt',
          condition: null,
          foil: null,
          locationId: null,
        );
        final hash2 = CachedLibraryItem.generateFilterHash(
          searchQuery: 'counter',
          condition: null,
          foil: null,
          locationId: null,
        );

        expect(hash1, isNot(hash2));
      });

      test('generates cache key correctly', () {
        final item = CachedLibraryItem(
          id: 'test-id',
          catalogCardId: 'card-1',
          cardName: 'Test',
          quantity: 1,
          isFoil: false,
          createdAt: '2026-01-01',
          updatedAt: '2026-01-01',
          pageNumber: 2,
          positionInPage: 5,
          filterHash: 'my-hash',
        );

        expect(item.cacheKey, 'my-hash_2_5');
      });

      test('generates page key prefix correctly', () {
        final prefix = CachedLibraryItem.pageKeyPrefix('my-hash', 3);
        expect(prefix, 'my-hash_3_');
      });
    });
  });
}
