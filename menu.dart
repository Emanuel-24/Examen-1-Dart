import 'dart:io';
import 'producto_service.dart';

/// Muestra el menú principal y mantiene el programa activo
/// usando un ciclo while hasta que el usuario elija "Salir".
void mostrarMenu() {
  // La lista de productos se declara aquí y se pasa a cada función CRUD.
  // Cada producto es un Map<String, dynamic> con las claves:
  //   'nombre' (String), 'precio' (double), 'cantidad' (int)
  List<Map<String, dynamic>> productos = [];

  // Ciclo infinito que mantiene el menú activo
  while (true) {
    print('\n========================================');
    print('   CATÁLOGO DE PRODUCTOS - MENÚ');
    print('========================================');
    print('  1. Agregar producto');
    print('  2. Listar productos');
    print('  3. Actualizar producto');
    print('  4. Eliminar producto');
    print('  5. Salir');
    print('========================================');
    stdout.write('  Selecciona una opción: ');

    String? entrada = stdin.readLineSync();

    // Usamos switch-case para controlar las opciones del menú


    switch (entrada) {
      case '1':
        agregarProducto(productos);
        break;
      case '2':
        listarProductos(productos);
        break;
      case '3':
        actualizarProducto(productos);
        break;
      case '4':
        eliminarProducto(productos);
        break;
      case '5':
        print('\n  👋 ¡Hasta luego! Programa finalizado.');
        return; // Sale del ciclo while y termina la función
      default:
        print('  ⚠ Opción no válida. Por favor selecciona del 1 al 5.');
    }
  }
}
