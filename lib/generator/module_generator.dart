import 'dart:io';
import 'utils.dart';

class ModuleGenerator {
  static void generate(String moduleName, String basePath) {
    final modulePath = '$basePath/$moduleName';

    final folders = {
      'controllers': 'Controller',
      'views': 'View',
      'bindings': 'Binding',
      'providers': 'Provider',
      'widgets': 'Widget',
    };

    final pascalModuleName = pascalCase(moduleName);

    for (final entry in folders.entries) {
      final dir = Directory('$modulePath/${entry.key}');
      dir.createSync(recursive: true);

      final fileName =
          '${moduleName}_${entry.key.substring(0, entry.key.length - 1)}.dart';

      final file = File('${dir.path}/$fileName');

      final className = '$pascalModuleName${entry.value}'; 
      // e.g. LeaveListController

      if (!file.existsSync()) {
        file.writeAsStringSync('''
/// $fileName for $moduleName module

class $className {
  // TODO: implement $className
}
''');
      }
    }

    print('✅ Module "$pascalModuleName" created at $modulePath');
  }
}
