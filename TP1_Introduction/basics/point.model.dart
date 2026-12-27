// Champs nommés avec required, et constructeur nommé
class Point {
  double a;
  final double? b; // ? : cet attribut peut valoir null

  Point({required this.a, this.b});

  // Constructeur nommé : crée un point à partir d'une liste
  Point.fromArray(List<double> data) : a = data[0], b = data[1];

  @override
  String toString() => 'Point($a, $b)';
}
