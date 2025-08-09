// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deleted_item.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DeletedItemAdapter extends TypeAdapter<DeletedItem> {
  @override
  final int typeId = 17;

  @override
  DeletedItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeletedItem(
      entityType: fields[0] as String,
      entityId: fields[1] as String,
      deletedAt: fields[2] as DateTime?,
      ttlSeconds: fields[3] as int,
    );
  }

  @override
  void write(BinaryWriter writer, DeletedItem obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.entityType)
      ..writeByte(1)
      ..write(obj.entityId)
      ..writeByte(2)
      ..write(obj.deletedAt)
      ..writeByte(3)
      ..write(obj.ttlSeconds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeletedItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
