class Producto {
  final String nombre;
  final int precio;

  Producto(this.nombre, this.precio);
}

class ItemPedido {
  final Producto producto;
  int cantidad;
  String? observacion;

  ItemPedido(this.producto, this.cantidad, {this.observacion});

  int get subtotal => producto.precio * cantidad;
}

class Pedido {
  final int mesa;
  final String mesero;
  final List<ItemPedido> items = [];

  Pedido(this.mesa, this.mesero);

  void agregarProducto(Producto producto, int cantidad, {String? observacion}) {
    if (cantidad <= 0) return;

    for (final item in items) {
      if (item.producto.nombre == producto.nombre) {
        item.cantidad += cantidad;
        return;
      }
    }

    items.add(ItemPedido(producto, cantidad, observacion: observacion));
  }

  bool quitarProducto(String nombre, int cantidad) {
    final indice = items.indexWhere((item) => item.producto.nombre == nombre);
    if (indice == -1) {
      print('$nombre no está en el pedido');
      return false;
    }
    if (cantidad <= 0) return false;

    final item = items[indice];
    if (cantidad >= item.cantidad) {
      items.removeAt(indice);
    } else {
      item.cantidad -= cantidad;
    }
    return true;
  }

  int get total => items.fold(0, (suma, item) => suma + item.subtotal);

  int get cantidadArticulos =>
      items.fold(0, (suma, item) => suma + item.cantidad);

  void imprimirComanda() {
    print('Mesa $mesa - Mesero: $mesero');
    for (final item in items) {
      final observacion = item.observacion == null
          ? ''
          : ' (${item.observacion})';
      print(
        '${item.cantidad} x ${item.producto.nombre}$observacion = ${item.subtotal}',
      );
    }
    print('Total: $total ($cantidadArticulos artículos)');
  }
}

void main() {
  var bandeja = Producto('Bandeja paisa', 32000);
  var limonada = Producto('Limonada', 6000);
  var postre = Producto('Postre del día', 9000);

  var pedido = Pedido(4, 'Carlos');
  pedido.agregarProducto(bandeja, 2, observacion: 'Una sin chicharrón');
  pedido.agregarProducto(limonada, 2);
  pedido.agregarProducto(postre, 1);
  pedido.agregarProducto(limonada, 1);
  pedido.quitarProducto('Postre del día', 1);
  pedido.quitarProducto('Ajiaco', 1);
  pedido.imprimirComanda();
}
