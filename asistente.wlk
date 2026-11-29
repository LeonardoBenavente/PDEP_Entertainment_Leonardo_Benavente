import entrada.Entrada
import productora.productora

class Asistente{
    var abono
    const historialDeEntradas = []
    var dineroDisponible

    // Devuelve el descuento segun el abono que tenga el asistente
    method descuento() = abono.descuento()

    // Define la bonificación por el abono
    method bonificar() {
        abono.bonificar()
    }

    // Verifica si puede comprar una entrada y sus efectos
    method comprarEntrada(banda, fecha) {
        // Si no tiene los fondos suficientes, lanza una excepción
        if(dineroDisponible <= 0)
            throw new ExcepcionFondosInsuficientes(message = "No dispone de los fondos para comprar la entrada")

        const entrada = new Entrada(banda = banda, fechaConcierto = fecha)  // Genera la entrada para la banda. Punto corregido en clase
        self.abonarEntrada(entrada)                             // Realiza el abono de la entrada a la productora
        historialDeEntradas.add(entrada)                       // Añade la entrada al historial       
    }

    // Determina el abono final de la entrada
    method abonarEntrada(entrada) {
        const monto = entrada.precioAlPublico() * (1 - self.descuento())  // Calculo del monto final
        productora.cobrarEntrada(entrada)                        // La productora registra la venta
        dineroDisponible -= monto                               // Resta el valor del monto al dinero disponible
    }

    // Devuelve todas las entradas del año anterior
    method entradasAnioAnterior(){
        const fechaHoy = new Date()
        const anioPasado = fechaHoy.year() - 1  // Obtiene el año anterior

        // Filtra las entradas que sean del año anterior
        return historialDeEntradas.filter({entrada => entrada.esDelAnio(anioPasado)})

    } 

    // Devuelve todas las bandas que alguna vez visitó
    method bandasVisitadas() = historialDeEntradas.map({entrada => entrada.banda().nombre()}).asSet()

}

// Excepción para los fondos insuficientes
class ExcepcionFondosInsuficientes inherits Exception{}