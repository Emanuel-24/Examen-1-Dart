import 'dart:io';

/// Lee un texto desde consola. Repite hasta que el usuario ingrese algo no vacío.
/// [mensaje] es el texto que se muestra al usuario (ej: "Nombre del producto: ").
String leerTexto(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    String? entrada = stdin.readLineSync();

    // Si la entrada no es nula y no está vacía (sin espacios), la retornamos
    if (entrada != null && entrada.trim().isNotEmpty) {
      return entrada.trim();
    }

    print('  ⚠ Error: No puedes dejar este campo vacío. Intenta de nuevo.');
  }
}

/// Lee un número decimal (double) desde consola.
/// Repite hasta que el usuario ingrese un número válido mayor a 0.
double leerDouble(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    String? entrada = stdin.readLineSync();

    // Intentamos convertir el texto a double
    double? numero = double.tryParse(entrada ?? '');

    if (numero != null && numero > 0) {
      return numero;
    }

    print('  ⚠ Error: Ingresa un número válido mayor a 0.');
  }
}

/// Lee un número entero (int) desde consola.
/// Repite hasta que el usuario ingrese un número válido mayor o igual a 0.
int leerEntero(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    String? entrada = stdin.readLineSync();

    // Intentamos convertir el texto a int
    int? numero = int.tryParse(entrada ?? '');

    if (numero != null && numero >= 0) {
      return numero;
    }

    print('  ⚠ Error: Ingresa un número entero válido (0 o mayor).');
  }
}

/// Lee un texto opcional desde consola.
/// Si el usuario presiona Enter sin escribir nada, retorna null.
/// Útil para la actualización parcial de productos.
String? leerTextoOpcional(String mensaje) {
  stdout.write(mensaje);
  String? entrada = stdin.readLineSync();

  if (entrada == null || entrada.trim().isEmpty) {
    return null; // El usuario no quiso cambiar este campo
  }

  return entrada.trim();
}

/// Lee un double opcional desde consola.
/// Si el usuario presiona Enter sin escribir nada, retorna null.
/// Si escribe algo que no es número, pide de nuevo.
double? leerDoubleOpcional(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    String? entrada = stdin.readLineSync();

    // Si está vacío, el usuario no quiere cambiar este campo
    if (entrada == null || entrada.trim().isEmpty) {
      return null;
    }

    double? numero = double.tryParse(entrada);
    if (numero != null && numero > 0) {
      return numero;
    }

    print(
      '  ⚠ Error: Ingresa un número válido mayor a 0, o presiona Enter para omitir.',
    );
  }
}

/// Lee un entero opcional desde consola.
/// Si el usuario presiona Enter sin escribir nada, retorna null.
/// Si escribe algo que no es número, pide de nuevo.
int? leerEnteroOpcional(String mensaje) {
  while (true) {
    stdout.write(mensaje);
    String? entrada = stdin.readLineSync();

    // Si está vacío, el usuario no quiere cambiar este campo
    if (entrada == null || entrada.trim().isEmpty) {
      return null;
    }

    int? numero = int.tryParse(entrada);
    if (numero != null && numero >= 0) {
      return numero;
    }

    print(
      '  ⚠ Error: Ingresa un número entero válido (0 o mayor), o presiona Enter para omitir.',
    );
  }
}
