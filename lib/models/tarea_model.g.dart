// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tarea_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TareaModelAdapter extends TypeAdapter<TareaModel> {
  @override
  final typeId = 0;

  @override
  TareaModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TareaModel(
      nombre: fields[0] as String,
      descripcion: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TareaModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.nombre)
      ..writeByte(1)
      ..write(obj.descripcion);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TareaModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
