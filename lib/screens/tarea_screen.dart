import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:local_storage/models/tarea_model.dart';

class TareaScreen extends StatefulWidget {
  const TareaScreen({super.key});

  @override
  State<TareaScreen> createState() => _TareaScreenState();
}
//PASO 4
class _TareaScreenState extends State<TareaScreen> {
  late Box box;
  final tituloController = TextEditingController();
  final descripcionController = TextEditingController();

  @override
  void initState(){
    super.initState();
    inicio();
    setState(() {});
  }

  void inicio() async{
    box = await Hive.openBox<TareaModel>("basededatostareas");
    setState(() {});
  }
  
  void agregarTarea () async{
    final tarea = TareaModel(
      nombre: tituloController.text, 
      descripcion: descripcionController.text);
      await box.put(tarea.nombre,tarea);
      tituloController.clear();
      descripcionController.clear();
      setState(() {});
  }

  void borrar(String key) async{
    await box.delete(key);
    setState(() {});
  }
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //campo para el titulo
          TextField(
            controller: tituloController,
          ),
          //campo para la descripción
          TextField(
            controller: descripcionController,
          ),
          //botón para agregar la tarea
          ElevatedButton(
            onPressed: agregarTarea, 
            child: Icon(Icons.add)),
          //listView.Builder
          box.isEmpty
          ?Text("Aún no hay tareas asignadas")
          :Expanded(
            child: ListView.builder(
              itemCount: box.length,
              itemBuilder: (context,index){
                final datos = box.getAt(index);
                return ListTile(
                  title: Text(datos.nombre),
                  subtitle: Text(datos.descripcion),
                  trailing: IconButton(
                    onPressed: (){
                      borrar(datos.nombre);
                      }, 
                    icon: Icon(Icons.delete,color: Colors.red,)),
                );
              }
              
              ),
          )
        ],
      ),
    );
  }
}