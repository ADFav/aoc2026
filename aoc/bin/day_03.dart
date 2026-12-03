import 'dart:developer';

import 'package:aoc/read_file.dart';

const isSample = false;
const day = 3;

void main(List<String> arguments) {
  print('Part 1: ${part1()}');
  print('Part 2: ${part2()}');
}

class Vertex {
  int x = -1;
  int y = -1;

  Vertex(this.x, this.y);
}

int part1() {
  final lines = readFile(day, isSample);
  final height = lines.length;
  final width = lines.first.length;

  final vertices = <Vertex>[];

  for (int y = 0; y < height; y++) {
    final spaces = lines[y].split("");
    for (int x = 0; x < width; x++) {
      if (spaces[x] == "#") {
        vertices.add(Vertex(x, y));
      }
    }
  }

  final positionMap = <Record, Vertex>{};
  vertices.forEach((vertex) => positionMap[(vertex.x, vertex.y)] = vertex);

  var result = 0;
  for (var idx = 0; idx < vertices.length; idx++) {
    var v1 = vertices[idx];
    for (var jdx = idx + 1; jdx < vertices.length; jdx++) {
      var v2 = vertices[jdx];
      if (v1.y != v2.y) {
        break;
      }
      final width = v2.x - v1.x;
      if (positionMap[(v1.x, v1.y + width)] != null &&
          positionMap[(v1.x + width, v1.y + width)] != null) {
        result += 1;
      }
    }
  }

  return result;
}

int part2() {
  final lines = readFile(day, isSample);
  final height = lines.length;
  final width = lines.first.length;

  final vertices = <Vertex>[];

  for (int y = 0; y < height; y++) {
    final spaces = lines[y].split("");
    for (int x = 0; x < width; x++) {
      if (spaces[x] == "#") {
        vertices.add(Vertex(x, y));
      }
    }
  }

  final positionMap = <Record, Vertex>{};
  vertices.forEach((vertex) => positionMap[(vertex.x, vertex.y)] = vertex);

  var result = 0;
  for (var idx = 0; idx < vertices.length; idx++) {
    var v1 = vertices[idx];
    for (var jdx = idx + 1; jdx < vertices.length; jdx++) {
      var v2 = vertices[jdx];
      final dx = v2.x - v1.x;
      final dy = v2.y - v1.y;

      final v3_pos = (v2.x - dy, v2.y + dx);
      final v4_pos = (v1.x - dy, v1.y + dx);

      if (positionMap[v3_pos] != null && positionMap[v4_pos] != null) {
        result += 1;
      }
    }
  }

  return result ~/ 2;
}
