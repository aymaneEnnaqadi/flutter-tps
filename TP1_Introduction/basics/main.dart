import 'point.model.dart';
import 'point_prive.model.dart';

// Lancer : dart run main.dart
void main() {
  print('Hello, World!');

  final p1 = Point(a: 10);
  final p2 = Point.fromArray([3, 4]);
  print(p1);
  print(p2);

  final point = PointPrive(1.0, 2.0, 3.0, 4.0);
  print('Valeurs initiales : ${point.a}, ${point.b}, ${point.c}, ${point.d}');
  point.a = 10.0;
  point.b = 20.0;
  print('Valeurs modifiées : ${point.a}, ${point.b}, ${point.c}, ${point.d}');
}
