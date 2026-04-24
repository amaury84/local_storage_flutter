//PASO 2 despúes de crear el código de este archivo hace el siguiente código
/*
flutter pub run build_runner build -d
 */
import 'package:hive_ce/hive.dart';
part 'tarea_model.g.dart';

@HiveType(typeId: 0)
class TareaModel {

  @HiveField(0)
  String nombre;

  @HiveField(1)
  String descripcion;

  TareaModel({
    required this.nombre,
    required this.descripcion
  });
}