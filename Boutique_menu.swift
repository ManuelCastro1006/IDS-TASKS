import Foundation

struct Producto {
    let nombre: String
    let precio: Int
    var stock: Int
}

var productos = [
    Producto(nombre: "Zapatos", precio: 250, stock: 10),
    Producto(nombre: "Playeras", precio: 1000, stock: 5),
    Producto(nombre: "Pantalones", precio: 200, stock: 8),
    Producto(nombre: "Sombrero", precio: 300, stock: 12)
]

print("***** Bienvenido a la Boutique de Ropa X *****")

var continuar = true

while continuar {
    print("\n----- Artículos -----")

    for indice in productos.indices {
        let producto = productos[indice]
        print("Opción \(indice + 1)")
        print("Nombre: \(producto.nombre)")
        print("Precio: $\(producto.precio)")
        print("Stock: \(producto.stock)")
        print("--------------------")
    }

    print("1. Comprar artículo")
    print("2. Salir")
    print("Selecciona una opción: ", terminator: "")

    guard let entradaMenu = readLine(),
          let opcionMenu = Int(entradaMenu) else {
        print("Opción inválida. Intenta de nuevo.")
        continue
    }

    if opcionMenu == 2 {
        continuar = false
        print("\nGracias por visitar la Boutique de Ropa X. ¡Hasta luego!")
        continue
    }

    guard opcionMenu == 1 else {
        print("Opción inválida. Intenta de nuevo.")
        continue
    }

    print("Selecciona el número del artículo que deseas comprar (1-\(productos.count)): ", terminator: "")

    guard let entradaProducto = readLine(),
          let numeroProducto = Int(entradaProducto),
          productos.indices.contains(numeroProducto - 1) else {
        print("Número de artículo no válido.")
        continue
    }

    let indiceProducto = numeroProducto - 1

    print("Ingresa la cantidad que deseas comprar: ", terminator: "")

    guard let entradaCantidad = readLine(),
          let cantidad = Int(entradaCantidad),
          cantidad > 0 else {
        print("Cantidad no válida. Ingresa un número mayor que cero.")
        continue
    }

    if cantidad > productos[indiceProducto].stock {
        print("No hay suficiente stock disponible. Stock actual: \(productos[indiceProducto].stock)")
        continue
    }

    let nombre = productos[indiceProducto].nombre
    let total = productos[indiceProducto].precio * cantidad
    productos[indiceProducto].stock -= cantidad

    print("\nUsted ha comprado \(cantidad) \(nombre).")
    print("Total a pagar: $\(total)")
    print("Gracias por su compra. ¡Vuelva pronto!")
}

//swiftc "C:\Users\Akame\Documents\VSC\IDS\Boutique_menu.swift" -o "C:\Users\Akame\Documents\VSC\IDS\Boutique_menu.exe"
//& "C:\Users\Akame\Documents\VSC\IDS\Boutique_menu.exe"