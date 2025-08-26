import 'package:args/args.dart';
import 'package:flutter_module_cli/generator/module_generator.dart';

void main(List<String> arguments) {
  final parser = ArgParser()
    ..addOption('path', abbr: 'p', help: 'Custom path for module (default: lib/modules)')
    ..addFlag('help', abbr: 'h', negatable: false, help: 'Show usage');

  final args = parser.parse(arguments);

  if (args['help'] as bool) {
    print('Usage: make_module <module_name> [options]\n');
    print(parser.usage);
    return;
  }

  if (args.rest.isEmpty) {
    print('❌ Please provide a module name.');
    print('Example: make_module home -p lib/features');
    return;
  }

  final moduleName = args.rest.first;
  final basePath = args['path'] ?? 'lib/modules';

  ModuleGenerator.generate(moduleName, basePath);
}
