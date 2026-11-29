// Se definen los dos tipos de abono, con los mismos métodos

// Clase que define el comportamiento de abono vip
class AbonoVip{
    var descuento = 0

    method descuento() = descuento

    method bonificar(){
        descuento += 0.01
    }
}

// Objeto que define el comportamiento de abono común
object abonoComun {
    method descuento() = 0

    method bonificar(){}
}