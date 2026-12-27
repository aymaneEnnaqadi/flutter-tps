// Attributs privés (_), accessibles par des getters et des setters
class PointPrive {
  double _a;
  double _b;
  final double _c;
  final double _d;

  PointPrive(this._a, this._b, this._c, this._d);

  double get a => _a;
  double get b => _b;
  double get c => _c;
  double get d => _d;

  set a(double value) {
    _a = value;
  }

  set b(double value) => _b = value;
}
