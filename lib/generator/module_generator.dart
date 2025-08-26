import 'dart:io';
import 'utils.dart';

class ModuleGenerator {
  static void generate(String moduleName, String basePath) {
    final modulePath = '$basePath/$moduleName';

    final folders = [
      'controllers',
      'views',
      'bindings',
      'providers',
      'widgets',
    ];

    for (final folder in folders) {
      final dir = Directory('$modulePath/$folder');
      dir.createSync(recursive: true);

      final fileName = '${moduleName}_${folder.substring(0, folder.length - 1)}.dart';
      final file = File('${dir.path}/$fileName');

      if (!file.existsSync()) {
        file.writeAsStringSync('''
/// $fileName for $moduleName module

class ${capitalize(moduleName)}${capitalize(folder.substring(0, folder.length - 1))} {
  // TODO: implement logic
}
''');
      }
    }

    print('✅ Module "$moduleName" created at $modulePath');
  }
}
