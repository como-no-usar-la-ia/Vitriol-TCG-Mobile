import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

import 'package:mtcg_mobile/services/deck_service.dart';
import 'package:mtcg_mobile/models/deck.dart';
import 'package:mtcg_mobile/models/deck_card.dart';
import 'package:mtcg_mobile/models/library.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late DeckService deckService;

  final sampleDeckJson = {
    'id': 'd1',
    'name': 'Burn Deck',
    'game_id': 'g1',
    'card_count': 60,
    'is_archived': false,
    'created_at': '2026-01-01T00:00:00Z',
    'updated_at': '2026-01-02T00:00:00Z',
    'format_id': 'f1',
    'description': 'Mono red burn',
    'location_id': 'loc1',
    'commander_id': null,
  };

  final sampleLibraryItemJson = {
    'id': 'li1',
    'catalog_card_id': 'cc1',
    'card_name': 'Lightning Bolt',
    'image_uri': 'https://img.example.com/bolt.jpg',
    'quantity': 4,
    'condition': 'near_mint',
    'language': 'en',
    'is_foil': false,
    'location_id': null,
    'location_name': null,
    'deck_id': 'd1',
    'deck_name': 'Burn Deck',
    'deck_location_name': null,
    'created_at': '2026-01-01T00:00:00Z',
    'updated_at': '2026-01-02T00:00:00Z',
  };

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://test.api'));
    dioAdapter = DioAdapter(dio: dio);
    deckService = DeckService(dio);
  });

  group('DeckService', () {
    group('getDecks', () {
      test('returns list of decks with default includeArchived=false', () async {
        dioAdapter.onGet(
          '/decks',
          (server) => server.reply(200, {
            'items': [sampleDeckJson],
            'total': 1,
          }),
          queryParameters: {'include_archived': false},
        );

        final result = await deckService.getDecks();

        expect(result, isA<List<Deck>>());
        expect(result.length, 1);
        expect(result.first.id, 'd1');
        expect(result.first.name, 'Burn Deck');
        expect(result.first.gameId, 'g1');
        expect(result.first.cardCount, 60);
        expect(result.first.isArchived, false);
        expect(result.first.formatId, 'f1');
        expect(result.first.description, 'Mono red burn');
      });

      test('sends include_archived=true when requested', () async {
        dioAdapter.onGet(
          '/decks',
          (server) => server.reply(200, {
            'items': [
              sampleDeckJson,
              {...sampleDeckJson, 'id': 'd2', 'is_archived': true, 'name': 'Old Deck'},
            ],
            'total': 2,
          }),
          queryParameters: {'include_archived': true},
        );

        final result = await deckService.getDecks(includeArchived: true);

        expect(result.length, 2);
      });
    });

    group('createDeck', () {
      test('returns created Deck', () async {
        dioAdapter.onPost(
          '/decks',
          (server) => server.reply(201, sampleDeckJson),
          data: Matchers.any,
        );

        final request = CreateDeckRequest(
          name: 'Burn Deck',
          gameId: 'g1',
          formatId: 'f1',
          description: 'Mono red burn',
          locationId: 'loc1',
        );

        final result = await deckService.createDeck(request);

        expect(result, isA<Deck>());
        expect(result.id, 'd1');
        expect(result.name, 'Burn Deck');
      });
    });

    group('updateDeck', () {
      test('returns updated Deck', () async {
        final updatedJson = {
          ...sampleDeckJson,
          'name': 'Updated Burn',
          'description': 'Updated description',
        };

        dioAdapter.onPatch(
          '/decks/d1',
          (server) => server.reply(200, updatedJson),
          data: Matchers.any,
        );

        final request = UpdateDeckRequest(
          name: 'Updated Burn',
          description: 'Updated description',
        );

        final result = await deckService.updateDeck('d1', request);

        expect(result.name, 'Updated Burn');
      });
    });

    group('deleteDeck', () {
      test('completes successfully on 204', () async {
        dioAdapter.onDelete(
          '/decks/d1',
          (server) => server.reply(204, null),
        );

        await deckService.deleteDeck('d1');
      });
    });

    group('getDeck', () {
      test('returns single Deck by id', () async {
        dioAdapter.onGet(
          '/decks/d1',
          (server) => server.reply(200, sampleDeckJson),
        );

        final result = await deckService.getDeck('d1');

        expect(result, isA<Deck>());
        expect(result.id, 'd1');
        expect(result.name, 'Burn Deck');
        expect(result.locationId, 'loc1');
      });
    });

    group('getDeckItems', () {
      test('returns paginated items for a deck', () async {
        dioAdapter.onGet(
          '/decks/d1/items',
          (server) => server.reply(200, {
            'items': [sampleLibraryItemJson],
            'total': 1,
            'page': 1,
            'limit': 20,
          }),
          queryParameters: {'page': 1, 'limit': 20},
        );

        final result = await deckService.getDeckItems('d1');

        expect(result, isA<LibraryItemListResponse>());
        expect(result.items.length, 1);
        expect(result.items.first.deckId, 'd1');
      });

      test('supports custom page and limit', () async {
        dioAdapter.onGet(
          '/decks/d1/items',
          (server) => server.reply(200, {
            'items': [],
            'total': 100,
            'page': 5,
            'limit': 10,
          }),
          queryParameters: {'page': 5, 'limit': 10},
        );

        final result = await deckService.getDeckItems('d1', page: 5, limit: 10);

        expect(result.page, 5);
        expect(result.limit, 10);
        expect(result.total, 100);
      });
    });

    group('getDeckCards', () {
      final sampleDeckCardJson = {
        'id': 'dc1',
        'deck_id': 'd1',
        'catalog_item_id': 'ci1',
        'preferred_print_id': null,
        'quantity': 4,
        'is_sideboard': false,
        'card_name': 'Lightning Bolt',
        'owned_count': 4,
        'proxy_count': 0,
        'image_uri': 'https://img.example.com/bolt.jpg',
        'proxy_image_uri': null,
      };

      test('retorna lista de DeckCards', () async {
        dioAdapter.onGet(
          '/decks/d1/cards',
          (server) => server.reply(200, {
            'items': [sampleDeckCardJson],
            'total': 1,
            'page': 1,
            'limit': 200,
          }),
          queryParameters: {'page': 1, 'limit': 200},
        );

        final result = await deckService.getDeckCards('d1');

        expect(result, isA<DeckCardListResponse>());
        expect(result.items.length, 1);
        expect(result.items.first.cardName, 'Lightning Bolt');
        expect(result.items.first.quantity, 4);
        expect(result.items.first.ownedCount, 4);
        expect(result.items.first.proxyCount, 0);
        expect(result.items.first.isSideboard, false);
      });

      test('filtra por is_sideboard cuando se especifica', () async {
        dioAdapter.onGet(
          '/decks/d1/cards',
          (server) => server.reply(200, {
            'items': [],
            'total': 0,
            'page': 1,
            'limit': 200,
          }),
          queryParameters: {'page': 1, 'limit': 200, 'is_sideboard': true},
        );

        final result =
            await deckService.getDeckCards('d1', isSideboard: true);

        expect(result.items, isEmpty);
      });
    });

    group('addDeckCard', () {
      test('retorna DeckCard creada', () async {
        final deckCardJson = {
          'id': 'dc1',
          'deck_id': 'd1',
          'catalog_item_id': 'ci1',
          'preferred_print_id': null,
          'quantity': 2,
          'is_sideboard': false,
          'card_name': 'Counterspell',
          'owned_count': 2,
          'proxy_count': 0,
          'image_uri': null,
          'proxy_image_uri': null,
        };

        dioAdapter.onPost(
          '/decks/d1/cards',
          (server) => server.reply(201, deckCardJson),
          data: Matchers.any,
        );

        final req = const DeckCardCreateRequest(
          catalogItemId: 'ci1',
          quantity: 2,
        );
        final result = await deckService.addDeckCard('d1', req);

        expect(result, isA<DeckCard>());
        expect(result.cardName, 'Counterspell');
        expect(result.quantity, 2);
      });
    });

    group('updateDeckCard', () {
      test('actualiza cantidad y retorna DeckCard', () async {
        final updatedJson = {
          'id': 'dc1',
          'deck_id': 'd1',
          'catalog_item_id': 'ci1',
          'preferred_print_id': null,
          'quantity': 3,
          'is_sideboard': false,
          'card_name': 'Counterspell',
          'owned_count': 2,
          'proxy_count': 1,
          'image_uri': null,
          'proxy_image_uri': null,
        };

        dioAdapter.onPatch(
          '/decks/d1/cards/dc1',
          (server) => server.reply(200, updatedJson),
          data: Matchers.any,
        );

        final req = const DeckCardUpdateRequest(quantity: 3);
        final result = await deckService.updateDeckCard('d1', 'dc1', req);

        expect(result.quantity, 3);
        expect(result.proxyCount, 1);
      });
    });

    group('deleteDeckCard', () {
      test('completa exitosamente con 204', () async {
        dioAdapter.onDelete(
          '/decks/d1/cards/dc1',
          (server) => server.reply(204, null),
        );

        await deckService.deleteDeckCard('d1', 'dc1');
      });
    });

    group('downloadProxyPdf', () {
      test('retorna List<int> al recibir 200', () async {
        // http_mock_adapter serializa el body como JSON, así que los bytes
        // recibidos son la representación JSON del string "ok" — solo
        // verificamos el tipo de retorno, no el contenido exacto.
        dioAdapter.onGet(
          '/decks/d1/proxy-pdf',
          (server) => server.reply(200, 'ok'),
          queryParameters: {},
        );

        final result = await deckService.downloadProxyPdf('d1');

        expect(result, isA<List<int>>());
      });

      test('pasa include_sideboard=true cuando se solicita', () async {
        dioAdapter.onGet(
          '/decks/d1/proxy-pdf',
          (server) => server.reply(200, 'ok'),
          queryParameters: {'include_sideboard': true},
        );

        final result = await deckService.downloadProxyPdf(
          'd1',
          includeSideboard: true,
        );

        expect(result, isA<List<int>>());
      });

      test('lanza excepción cuando el servidor responde 404', () async {
        dioAdapter.onGet(
          '/decks/d1/proxy-pdf',
          (server) => server.reply(404, {'detail': 'Not found'}),
          queryParameters: {},
        );

        expect(
          () => deckService.downloadProxyPdf('d1'),
          throwsException,
        );
      });
    });

    group('getDeckStats', () {
      test('returns DeckStats', () async {
        dioAdapter.onGet(
          '/decks/d1/stats',
          (server) => server.reply(200, {
            'deck_id': 'd1',
            'name': 'Burn Deck',
            'card_count': 60,
            'item_count': 15,
            'actual_card_count': 60,
            'is_archived': false,
            'location_id': 'loc1',
          }),
        );

        final result = await deckService.getDeckStats('d1');

        expect(result, isA<DeckStats>());
        expect(result.deckId, 'd1');
        expect(result.name, 'Burn Deck');
        expect(result.cardCount, 60);
        expect(result.itemCount, 15);
        expect(result.actualCardCount, 60);
        expect(result.isArchived, false);
        expect(result.locationId, 'loc1');
      });
    });
  });
}
