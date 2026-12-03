import 'package:aoc/read_file.dart';

const isSample = false;
const day = 3;

typedef Point = (int x, int y);

void main(List<String> arguments) {
  final points = parsePoints(readFile(day, isSample));
  print('Part 1: ${part1(points)}');
  print('Part 2: ${part2(points)}');
}

/// Coordinates of every `#`, in reading order (row by row, left to right).
List<Point> parsePoints(List<String> lines) => [
  for (final (y, line) in lines.indexed)
    for (final (x, char) in line.split('').indexed)
      if (char == '#') (x, y),
];

/// Counts axis-aligned squares with a `#` at every corner.
int part1(List<Point> points) {
  final occupied = points.toSet();
  var result = 0;

  for (final (i, (x1, y1)) in points.indexed) {
    // Every later point in the same row could be the top-right corner.
    for (final (x2, y2) in points.skip(i + 1)) {
      if (y2 != y1) break;
      final side = x2 - x1;
      if (occupied.contains((x1, y1 + side)) &&
          occupied.contains((x2, y1 + side))) {
        result++;
      }
    }
  }
  return result;
}

/// Counts squares at any angle with a `#` at every corner.
int part2(List<Point> points) {
  final occupied = points.toSet();
  var result = 0;

  for (final (i, (x1, y1)) in points.indexed) {
    for (final (x2, y2) in points.skip(i + 1)) {
      // Treat p1 -> p2 as one side and turn it 90° to get the other two corners.
      final dx = x2 - x1;
      final dy = y2 - y1;
      if (occupied.contains((x2 - dy, y2 + dx)) &&
          occupied.contains((x1 - dy, y1 + dx))) {
        result++;
      }
    }
  }
  // Each square is found from two of its sides.
  return result ~/ 2;
}
