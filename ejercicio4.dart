class _Egreso {
  final String concepto;
  final int valor;

  _Egreso(this.concepto, this.valor);
}

class Caja {
  bool _abierta = false;
  int _base = 0;
  final Map<String, int> _ventasPorMedio = {
    'efectivo': 0,
    'debito': 0,
    'credito': 0,
  };
  final List<_Egreso> _egresos = [];
  int _cantidadVentas = 0;

  bool get abierta => _abierta;

  int get totalVendido =>
      _ventasPorMedio.values.fold(0, (total, venta) => total + venta);

  int get totalEgresos =>
      _egresos.fold(0, (total, egreso) => total + egreso.valor);

  int get efectivoEsperado =>
      _base + _ventasPorMedio['efectivo']! - totalEgresos;

  bool abrir(int base) {
    if (_abierta) {
      print('Error: la caja ya está abierta');
      return false;
    }
    if (base < 0 || base > 10000000) {
      print('Error: base no válida');
      return false;
    }

    _base = base;
    _abierta = true;
    _ventasPorMedio.updateAll((_, __) => 0);
    _egresos.clear();
    _cantidadVentas = 0;
    print('Caja abierta con base $base');
    return true;
  }

  bool registrarVenta(int total, String medio) {
    if (!_abierta) {
      print('Error: la caja está cerrada');
      return false;
    }
    if (!_ventasPorMedio.containsKey(medio)) {
      print('Error: medio de pago $medio no válido');
      return false;
    }
    if (total <= 0) {
      print('Error: el total de la venta debe ser mayor que 0');
      return false;
    }

    _ventasPorMedio[medio] = _ventasPorMedio[medio]! + total;
    _cantidadVentas++;
    return true;
  }

  bool registrarEgreso(String concepto, int valor) {
    if (!_abierta) {
      print('Error: la caja está cerrada');
      return false;
    }
    if (valor <= 0) {
      print('Error: el valor del egreso debe ser mayor que 0');
      return false;
    }

    _egresos.add(_Egreso(concepto, valor));
    print('Egreso registrado: $concepto ($valor)');
    return true;
  }

  String cerrar(int efectivoContado) {
    if (!_abierta) {
      print('Error: la caja está cerrada');
      return 'Error: la caja está cerrada';
    }

    print('===== CIERRE DE CAJA =====');
    print('Ventas: $_cantidadVentas por $totalVendido');
    print('Por medio de pago: $_ventasPorMedio');
    print('Egresos: $totalEgresos');
    print('Efectivo esperado: $efectivoEsperado');
    print('Efectivo contado: $efectivoContado');

    final diferencia = efectivoContado - efectivoEsperado;
    final resultado = diferencia == 0
        ? 'Arqueo cuadrado'
        : diferencia < 0
        ? 'Faltante de ${-diferencia}'
        : 'Sobrante de $diferencia';
    _abierta = false;
    return resultado;
  }
}

void main() {
  var caja = Caja();
  caja.registrarVenta(45000, 'efectivo');
  caja.abrir(200000);

  List<int> totales = [45000, 120000, 38000, 76000, 54000, 91000];
  List<String> medios = [
    'efectivo',
    'debito',
    'efectivo',
    'credito',
    'efectivo',
    'debito',
  ];
  for (var i = 0; i < totales.length; i++) {
    caja.registrarVenta(totales[i], medios[i]);
  }
  caja.registrarVenta(50000, 'bitcoin');

  caja.registrarEgreso('Compra de hielo', 15000);
  caja.registrarEgreso('Recarga de gas', 20000);

  print(caja.cerrar(300000));
  caja.registrarVenta(10000, 'efectivo');
}
