import 'utilidades.dart';

/// ──────────────────────────────────────────────
/// AGREGAR PRODUCTO
/// ──────────────────────────────────────────────
/// Solicita nombre, precio y cantidad al usuario,
/// crea un mapa con esos datos y lo agrega a la lista.
void agregarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Agregar Producto ---');

  // Leemos los 3 datos obligatorios usando las utilidades
  String nombre = leerTexto('  Nombre del producto: ');
  double precio = leerDouble('  Precio: ');
  int cantidad = leerEntero('  Cantidad disponible: ');

  // Creamos un mapa que representa al producto
  Map<String, dynamic> nuevoProducto = {
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  };

  // Lo agregamos a la lista
  productos.add(nuevoProducto);

  print('  ✅ Producto "$nombre" agregado exitosamente.');
}

/// ──────────────────────────────────────────────
/// LISTAR PRODUCTOS
/// ──────────────────────────────────────────────
/// Recorre la lista y muestra cada producto con su
/// número de índice, nombre, precio y cantidad.
void listarProductos(List<Map<String, dynamic>> productos) {
  print('\n--- Lista de Productos ---');

  // Si la lista está vacía, avisamos y salimos
  if (productos.isEmpty) {
    print('  📭 No hay productos registrados.');
    return;
  }

  // Recorremos la lista con un ciclo for
  for (int i = 0; i < productos.length; i++) {
    // Accedemos a cada mapa por su índice
    Map<String, dynamic> producto = productos[i];

    print(
      '  [${i + 1}] '
      'Nombre: ${producto['nombre']}  |  '
      'Precio: \$${producto['precio']}  |  '
      'Cantidad: ${producto['cantidad']}',
    );
  }
}

/// ──────────────────────────────────────────────
/// ACTUALIZAR PRODUCTO
/// ──────────────────────────────────────────────
/// Pide el número del producto a actualizar.
/// Luego permite modificar nombre, precio y cantidad.
/// Si el usuario deja un campo vacío, se conserva
/// el valor anterior.
void actualizarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Actualizar Producto ---');

  // Verificar que haya productos
  if (productos.isEmpty) {
    print('  📭 No hay productos para actualizar.');
    return;
  }

  // Mostramos la lista para que el usuario sepa qué número elegir
  listarProductos(productos);

  // Pedimos el número del producto
  int numero = leerEntero('\n  Número del producto a actualizar: ');

  // Validamos que el número esté en el rango válido
  if (numero < 1 || numero > productos.length) {
    print('  ⚠ Error: No existe un producto con el número $numero.');
    return;
  }

  // Convertimos a índice (el usuario ve 1, 2, 3... pero la lista usa 0, 1, 2...)
  int indice = numero - 1;
  Map<String, dynamic> producto = productos[indice];

  print(
    '\n  Producto actual: ${producto['nombre']} | '
    'Precio: \$${producto['precio']} | '
    'Cantidad: ${producto['cantidad']}',
  );
  print('  (Presiona Enter si no deseas cambiar un campo)\n');

  // Leemos valores opcionales
  String? nuevoNombre = leerTextoOpcional(
    '  Nuevo nombre [${producto['nombre']}]: ',
  );
  double? nuevoPrecio = leerDoubleOpcional(
    '  Nuevo precio [${producto['precio']}]: ',
  );
  int? nuevaCantidad = leerEnteroOpcional(
    '  Nueva cantidad [${producto['cantidad']}]: ',
  );

  // Solo actualizamos los campos que el usuario ingresó
  if (nuevoNombre != null) producto['nombre'] = nuevoNombre;
  if (nuevoPrecio != null) producto['precio'] = nuevoPrecio;
  if (nuevaCantidad != null) producto['cantidad'] = nuevaCantidad;

  print('  ✅ Producto actualizado exitosamente.');
}

/// ──────────────────────────────────────────────
/// ELIMINAR PRODUCTO
/// ──────────────────────────────────────────────
/// Pide el número del producto y lo elimina de la lista.
void eliminarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Eliminar Producto ---');

  // Verificar que haya productos
  if (productos.isEmpty) {
    print('  📭 No hay productos para eliminar.');
    return;
  }

  // Mostramos la lista
  listarProductos(productos);

  // Pedimos el número del producto
  int numero = leerEntero('\n  Número del producto a eliminar: ');

  // Validamos rango
  if (numero < 1 || numero > productos.length) {
    print('  ⚠ Error: No existe un producto con el número $numero.');
    return;
  }

  // Convertimos a índice y eliminamos
  int indice = numero - 1;
  String nombreEliminado = productos[indice]['nombre'];
  productos.removeAt(indice);

  print('  🗑️ Producto "$nombreEliminado" eliminado exitosamente.');
}