import 'dart:ffi';
import 'dart:developer';

import 'package:aoc/read_file.dart';

final isSample = false;
final day = 2;

void main(List<String> arguments) {
  print("Part 1: ${part1()}");
  print("Part 2: ${part2()}");
}

final colors = "roygbv";

Map<String, Map<String, int>> moveCache = {};

int move(String from, String to) {
  if (from == to) {
    return colors.length;
  }
  if (moveCache[from]?.containsKey(to) == true) {
    return moveCache[from]![to] ?? -1;
  }
  if (!moveCache.containsKey(from)) {
    moveCache[from] = {};
  }
  moveCache[from]![to] =
      (colors.indexOf(to) - colors.indexOf(from)) % colors.length;
  return moveCache[from]![to] ?? -1;
}

String part1() {
  List<String> lines = readFile(day, isSample);
  String line = lines[0];

  var position = "r";
  var result = 0;
  for (var idx = 0; idx < line.length; idx++) {
    result += move(position, line[idx]);
    position = line[idx];
  }

  return result.toString();
}

String part2() {
  String line = readFile(day, isSample)[0];

  Map<String, int> colorCount = {};
  line
      .split("")
      .forEach((color) => colorCount[color] = (colorCount[color] ?? 0) + 1);

  print(colorCount);

  var position = "r";
  var result = 0;
  // for (var i = 0; i < 5; i++) {
  while (colorCount.keys.length > 0) {
    print(colorCount);
    print(colorCount.keys.length);
    print("still not empty");
    result += (colorCount[position] ?? 0) * colors.length;
    print(result);
    colorCount.remove(position);
    var maxDistance = -1;
    var destinationColor = "";

    void setMaxDistance(String color) {
      var distance = move(position, color);
      if (distance > maxDistance) {
        maxDistance = distance;
        destinationColor = color;
      }
    }

    colorCount.keys.forEach(setMaxDistance);
    result += move(position, destinationColor);
    colorCount[destinationColor] = (colorCount[destinationColor] ?? 1) - 1;
    position = destinationColor;
  }
  result += (colorCount[position] ?? 0) * colors.length;

  return result.toString();
}
