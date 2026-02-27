// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_library_item.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CachedLibraryItemAdapter extends TypeAdapter<CachedLibraryItem> {
  @override
  final int typeId = 0;

  @override
  CachedLibraryItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CachedLibraryItem(
      id: fields[0] as String,
      catalogCardId: fields[1] as String,
      cardName: fields[2] as String,
      imageUri: fields[3] as String?,
      quantity: fields[4] as int,
      condition: fields[5] as String?,
      language: fields[6] as String?,
      isFoil: fields[7] as bool,
      locationId: fields[8] as String?,
      locationName: fields[9] as String?,
      deckId: fields[10] as String?,
      deckName: fields[11] as String?,
      deckLocationName: fields[12] as String?,
      createdAt: fields[13] as String,
      updatedAt: fields[14] as String,
      pageNumber: fields[15] as int,
      positionInPage: fields[16] as int,
      filterHash: fields[17] as String,
      totalCount: fields[18] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, CachedLibraryItem obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.catalogCardId)
      ..writeByte(2)
      ..write(obj.cardName)
      ..writeByte(3)
      ..write(obj.imageUri)
      ..writeByte(4)
      ..write(obj.quantity)
      ..writeByte(5)
      ..write(obj.condition)
      ..writeByte(6)
      ..write(obj.language)
      ..writeByte(7)
      ..write(obj.isFoil)
      ..writeByte(8)
      ..write(obj.locationId)
      ..writeByte(9)
      ..write(obj.locationName)
      ..writeByte(10)
      ..write(obj.deckId)
      ..writeByte(11)
      ..write(obj.deckName)
      ..writeByte(12)
      ..write(obj.deckLocationName)
      ..writeByte(13)
      ..write(obj.createdAt)
      ..writeByte(14)
      ..write(obj.updatedAt)
      ..writeByte(15)
      ..write(obj.pageNumber)
      ..writeByte(16)
      ..write(obj.positionInPage)
      ..writeByte(17)
      ..write(obj.filterHash)
      ..writeByte(18)
      ..write(obj.totalCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachedLibraryItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
