import 'dart:io';

class Usuario {
  String cedula;
  String nombre;
  String login;
  String clave;
  String ciudad;

  Usuario(this.cedula, this.nombre, this.login, this.clave, this.ciudad);
}

void main() {
  Usuario? usuario;
  int opcionPreferida = 1; // por defecto la primera opción es la preferida

  while (true) {
    print("\n========= MENÚ PRINCIPAL =========");
    // Mostramos primero la opción preferida
    mostrarMenu(opcionPreferida);

    stdout.write("Seleccione una opción: ");
    String? entrada = stdin.readLineSync();
    if (entrada == null) continue;

    int opcion;
    try {
      opcion = int.parse(entrada);
    } catch (e) {
      print(" Ingrese un número válido.");
      continue;
    }

    switch (opcion) {
      case 1:
        // Capturar datos del usuario
        stdout.write("Ingrese la cédula: ");
        String cedula = stdin.readLineSync() ?? "";
        stdout.write("Ingrese el nombre: ");
        String nombre = stdin.readLineSync() ?? "";
        stdout.write("Ingrese el login: ");
        String login = stdin.readLineSync() ?? "";
        stdout.write("Ingrese la clave: ");
        String clave = stdin.readLineSync() ?? "";
        stdout.write("Ingrese la ciudad: ");
        String ciudad = stdin.readLineSync() ?? "";

        usuario = Usuario(cedula, nombre, login, clave, ciudad);
        print(" Usuario registrado con éxito.");
        break;

      case 2:
        // Cambiar clave
        if (usuario == null) {
          print(" Primero registre un usuario (opción 1).");
        } else {
          stdout.write("Ingrese el login: ");
          String login = stdin.readLineSync() ?? "";
          stdout.write("Ingrese la clave actual: ");
          String clave = stdin.readLineSync() ?? "";
          if (login == usuario.login && clave == usuario.clave) {
            stdout.write("Ingrese la nueva clave: ");
            String nuevaClave = stdin.readLineSync() ?? "";
            usuario.clave = nuevaClave;
            print(" Clave cambiada con éxito.");
          } else {
            print(" Login o clave incorrectos.");
          }
        }
        break;

      case 3:
        // Tablas de multiplicar
        stdout.write("Ingrese el número mínimo: ");
        int min = int.parse(stdin.readLineSync() ?? "1");
        stdout.write("Ingrese el número máximo: ");
        int max = int.parse(stdin.readLineSync() ?? "1");

        for (int i = min; i <= max; i++) {
          print("\nTabla del $i:");
          for (int j = 1; j <= 10; j++) {
            print("$i x $j = ${i * j}");
          }
        }
        break;

      case 4:
        // Número primo
        stdout.write("Ingrese un número entero: ");
        int num = int.parse(stdin.readLineSync() ?? "0");
        if (num <= 1) {
          print(" El número debe ser mayor a 1.");
        } else {
          bool esPrimo = true;
          for (int i = 2; i <= num ~/ 2; i++) {
            if (num % i == 0) {
              esPrimo = false;
              break;
            }
          }
          if (esPrimo) {
            print(" El número $num es primo.");
          } else {
            print(" El número $num no es primo.");
          }
        }
        break;

      case 5:
        // Cambiar preferencia de menú
        print("Seleccione su opción preferida (1, 2 o 3): ");
        int preferida = int.parse(stdin.readLineSync() ?? "1");
        if (preferida >= 1 && preferida <= 3) {
          opcionPreferida = preferida;
          print(" Menú reorganizado. La opción $preferida ahora aparece primero.");
        } else {
          print(" Opción no válida.");
        }
        break;

      case 6:
        // Salir mostrando los datos personales
        print("\n========= DATOS PERSONALES =========");
        print("Código: 123456");
        print("Nombre completo: Yeison G.");
        print("Correo: ejemplo@correo.com");
        print("Fecha de nacimiento: 01/01/2006");
        print("Lugar de nacimiento: Medellín, Colombia");
        print("Autoevaluación: Me considero responsable, dedicado y con ganas de aprender.");
        print("====================================\n");
        exit(0);

      default:
        print(" Opción inválida.");
    }
  }
}

void mostrarMenu(int preferida) {
  List<String> opciones = [
    "1. Capturar los datos del usuario",
    "2. Cambiar la clave del usuario",
    "3. Mostrar tablas de multiplicar",
    "4. Verificar si un número es primo",
    "5. Cambiar opción preferida",
    "6. Salir"
  ];

  // reorganizar para que la preferida esté al inicio
  if (preferida >= 1 && preferida <= 3) {
    String opcion = opciones[preferida - 1];
    opciones.removeAt(preferida - 1);
    opciones.insert(0, opcion);
  }

  for (var op in opciones) {
    print(op);
  }
}
