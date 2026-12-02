import 'package:aoc/read_file.dart';

const isSample = false;
const day = 2;

const colors = 'roygbv';

void main(List<String> arguments) {
  print('Part 1: ${part1()}');
  print('Part 2: ${part2()}');
}

/// Steps needed to go forward from [from] to [to] around the color wheel.
/// Moving to the same color takes a full lap.
int move(String from, String to) {
  final steps = (colors.indexOf(to) - colors.indexOf(from)) % colors.length;
  return steps == 0 ? colors.length : steps;
}

int part1() {
  final line = readFile(day, isSample).first;

  var position = 'r';
  var result = 0;
  for (final color in line.split('')) {
    result += move(position, color);
    position = color;
  }
  return result;
}

int part2() {
  final line = readFile(day, isSample).first;

  final counts = <String, int>{};
  for (final color in line.split('')) {
    counts.update(color, (n) => n + 1, ifAbsent: () => 1);
  }

  var position = 'r';
  // Each occurrence of the current color costs a full lap.
  var result = (counts.remove(position) ?? 0) * colors.length;

  while (counts.isNotEmpty) {
    // Go to the farthest remaining color (the first one wins a tie).
    final next = counts.keys.reduce(
      (best, color) =>
          move(position, color) > move(position, best) ? color : best,
    );
    // One step lands on the first occurrence, and each other occurrence is a full lap.
    result += move(position, next) + (counts.remove(next)! - 1) * colors.length;
    position = next;
  }
  return result;
}
