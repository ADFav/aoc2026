import 'package:day_01/read_file.dart';

final isSample = false;

void main(List<String> arguments) {
  print("Part 1: ${part1()}");
  print("Part 2: ${part2()}");
}

String part1() {
  List<String> lines = readFile(1, isSample);

  Iterable<int> ids = lines.map(int.parse);
  Map<int, int> idCounts = {};

  for (var id in ids) {
    var count = idCounts[id] ??= 0;
    count += 1;
    idCounts[id] = count;
  }

  int result = 1;

  for (var i = 0; i < 3; i++) {
    var max = -1;
    var maxId = -1;

    void checkForMax(int id, int count) {
      if (count > max) {
        max = count;
        maxId = id;
      }
    }

    idCounts.forEach(checkForMax);
    result *= maxId;
    idCounts.remove(maxId);
  }

  return result.toString();
}

String part2() {
  Iterable<int> ids = readFile(1, isSample).map(int.parse);
  Map<int, int> idCounts = {};

  for (var id in ids) {
    var count = idCounts[id] ??= 0;
    count += 1;
    idCounts[id] = count;
  }

  int result = 1;

  for (var i = 0; i < 3; i++) {
    var min = -1;
    var minId = -1;

    void checkForMax(int id, int count) {
      if (count < min || min < 0) {
        min = count;
        minId = id;
      }
    }

    idCounts.forEach(checkForMax);
    result *= minId;
    idCounts.remove(minId);
  }

  return result.toString();
}
