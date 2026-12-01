import 'dart:io';

List<String> readFile(int day, bool sample) {
  final filename =
      './${sample ? "sample-input" : "input"}/day-${day.toString().padLeft(2, '0')}.txt';

  return File(filename).readAsLinesSync();
}
