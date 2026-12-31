import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/photora_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await PhotoraStorage.load();
  runApp(PhotoraApp(storage: storage));
}
