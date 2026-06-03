
object bicicleta {
    method peso() = 5
}

object camion {
    var acoplados = 2
    var pesoDeAcoplado = 500
    method pesoDeAcoplado() = pesoDeAcoplado 
        method acoplados() = acoplados

    // redefine la variable de acoplados segun el nuevo valor *nuevosAcoplados*
    method cambiarAcoplados(nuevosAcoplados){
        acoplados = nuevosAcoplados
    } 


    // El peso total del camión es el peso de los acoplados multiplicado por la cantidad de acoplados
    method peso() = pesoDeAcoplado * acoplados
}