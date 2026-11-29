//version 2
import Foundation

var saldo = 0.0
var continuar = true

func preguntarSiDeseaContinuar(_ pregunta: String) -> Bool {
    while true {
        print(pregunta)
        let respuesta = (readLine() ?? "").trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        if respuesta == "S" {
            return true
        } else if respuesta == "N" {
            return false
        } else {
            print("Respuesta no válida. Escribe S o N.")
        }
    }
}

func leerCantidad(mensaje: String) -> Double {
    while true {
        print(mensaje)
        let entrada = (readLine() ?? "").trimmingCharacters(in: .whitespacesAndNewlines)

        if let cantidad = Double(entrada), cantidad > 0 {
            return cantidad
        } else {
            print("Cantidad no válida. Ingresa un número mayor que cero.")
        }
    }
}

func preguntarOtraOperacion() -> Bool {
    return preguntarSiDeseaContinuar("¿Deseas realizar otra operación? (S/N)")
}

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

    switch opcion.trimmingCharacters(in: .whitespacesAndNewlines) {
    case "1":
        var otroDeposito = true

        while otroDeposito {
            let cantidad = leerCantidad(
                mensaje: "Escribe la cantidad que deseas depositar:"
            )

            saldo += cantidad
            print(String(format: "Depósito realizado. Saldo actual: $%.2f", saldo))

            otroDeposito = preguntarSiDeseaContinuar(
                "¿Deseas realizar otro depósito? (S/N)"
            )
        }

        continuar = preguntarOtraOperacion()

    case "2":
        if saldo <= 0 {
            print("No cuentas con saldo disponible para retirar.")
        } else {
            var otroRetiro = true

            while otroRetiro {
                print(String(format: "Saldo disponible: $%.2f", saldo))
                let cantidad = leerCantidad(
                    mensaje: "Escribe la cantidad que deseas retirar:"
                )

                if cantidad <= saldo {
                    saldo -= cantidad
                    print(String(format: "Retiro realizado. Saldo actual: $%.2f", saldo))
                } else {
                    print("No cuentas con saldo suficiente para retirar esa cantidad.")
                }

                otroRetiro = preguntarSiDeseaContinuar(
                    "¿Deseas realizar otro retiro? (S/N)"
                )
            }
        }

        continuar = preguntarOtraOperacion()

    case "3":
        print(String(format: "Tu saldo actual es: $%.2f", saldo))
        continuar = preguntarOtraOperacion()

    case "4":
        continuar = false
        print("Sesión cerrada. Gracias por usar Banco Mexicano.")

    default:
        print("Opción no válida. Selecciona un número del 1 al 4.")
    }

    if !continuar {
        print("Sesión cerrada. Gracias por usar Banco Mexicano.")
    }
}
/* Version 1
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
} */