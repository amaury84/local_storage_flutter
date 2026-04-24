/*PASO 1
flutter pub add hive_ce hive_ce_flutter path_provider
flutter pub add --dev hive_ce_generator build_runner
*/
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:local_storage/models/tarea_model.dart';
import 'package:local_storage/screens/tarea_screen.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TareaModelAdapter());//PASO 3 esto va despues de hacer el build_runner build
  runApp(App());
}
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TareaScreen()
    );
  }
}