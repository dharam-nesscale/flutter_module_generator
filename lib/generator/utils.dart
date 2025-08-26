
String capitalize(String text) {
  if (text.isEmpty) return text;
  return text[0].toUpperCase() + text.substring(1);
}

/// Convert snake_case or kebab-case to PascalCase
String pascalCase(String text) {
  return text
      .split(RegExp(r'[_\- ]+')) // split by _, -, or space
      .map((word) => word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1))
      .join();
}
