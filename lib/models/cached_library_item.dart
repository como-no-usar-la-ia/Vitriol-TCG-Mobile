import 'package:hive/hive.dart';

part 'cached_library_item.g.dart';

/// Hive model for caching LibraryItem with pagination metadata.
/// Used by LibraryCacheService for offline storage and memory management.
@HiveType(typeId: 0)
class CachedLibraryItem extends HiveObject {
  // Core LibraryItem fields
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String catalogCardId;

  @HiveField(2)
  final String cardName;

  @HiveField(3)
  final String? imageUri;

  @HiveField(4)
  final int quantity;

  @HiveField(5)
  final String? condition;

  @HiveField(6)
  final String? language;

  @HiveField(7)
  final bool isFoil;

  @HiveField(8)
  final String? locationId;

  @HiveField(9)
  final String? locationName;

  @HiveField(10)
  final String? deckId;

  @HiveField(11)
  final String? deckName;

  @HiveField(12)
  final String? deckLocationName;

  @HiveField(13)
  final String createdAt;

  @HiveField(14)
  final String updatedAt;

  // Pagination metadata
  @HiveField(15)
  final int pageNumber;

  @HiveField(16)
  final int positionInPage;

  /// Hash of the filter state when this item was cached.
  /// Used to invalidate cache when filters change.
  @HiveField(17)
  final String filterHash;

  /// Total count at the time of caching (stored on first item of each page)
  @HiveField(18)
  final int? totalCount;

  CachedLibraryItem({
    required this.id,
    required this.catalogCardId,
    required this.cardName,
    this.imageUri,
    required this.quantity,
    this.condition,
    this.language,
    required this.isFoil,
    this.locationId,
    this.locationName,
    this.deckId,
    this.deckName,
    this.deckLocationName,
    required this.createdAt,
    required this.updatedAt,
    required this.pageNumber,
    required this.positionInPage,
    required this.filterHash,
    this.totalCount,
  });

  /// Creates a cache key for storing this item in Hive.
  /// Format: "{filterHash}_{pageNumber}_{positionInPage}"
  String get cacheKey => '${filterHash}_${pageNumber}_$positionInPage';

  /// Creates a cache key prefix for a page.
  /// Format: "{filterHash}_{pageNumber}_"
  static String pageKeyPrefix(String filterHash, int pageNumber) =>
      '${filterHash}_${pageNumber}_';

  /// Generates a hash from filter state.
  static String generateFilterHash({
    String? searchQuery,
    String? condition,
    bool? foil,
    String? locationId,
  }) {
    final parts = [
      searchQuery ?? '',
      condition ?? '',
      foil?.toString() ?? '',
      locationId ?? '',
    ];
    return parts.join('|').hashCode.toString();
  }
}
