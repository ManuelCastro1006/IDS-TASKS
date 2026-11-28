import Foundation

var saldo = 0.0
var continuar = true

while continuar {
    print("""
    
    ===== BANCO MEXICANO =====
    1. Depósito
    2. Retiro
    3. Saldo
    4. Salir
    Selecciona una opción:
    """)

    guard let opcion = readLine() else {
        print("No se pudo leer la opción.")
        continue
    }

    switch opcion {
    case "1":
        var otroDeposito = true

        while otroDeposito {
            print("Escribe la cantidad que deseas depositar:")
            let entrada = readLine() ?? ""
            let cantidad = Double(entrada)

            if let cantidad = cantidad, cantidad > 0 {
                saldo += cantidad
                print(String(format: "Depósito realizado. Saldo actual: $%.2f", saldo))
            } else {
                print("Cantidad no válida. Ingresa un número mayor que cero.")
            }

            print("¿Deseas realizar otro depósito? (S/N)")
            let respuesta = (readLine() ?? "").uppercased()

            if respuesta != "S" {
                otroDeposito = false
            }
        }

        print("¿Deseas realizar otra operación? (S/N)")
        let respuesta = (readLine() ?? "").uppercased()

        if respuesta != "S" {
            continuar = false
            print("Sesión cerrada.")
        }

    case "2":
        print("La opción de retiro se pencuentra en construccion.")

    case "3":
        print(String(format: "Tu saldo actual es: $%.2f", saldo))

    case "4":
        continuar = false
        print("Sesión cerrada.")

    default:
        print("Opción no válida. Selecciona un número del 1 al 4.")
    }
}