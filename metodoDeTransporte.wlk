
object bicicleta {
    method transporte() = "bicicleta"
    method peso() = 5
}

object camion {
    var acoplados = 2
    var pesoDeAcoplado = 500
    method transporte() = "camion"
    method pesoDeAcoplado() = pesoDeAcoplado 

    method cambiarAcoplados(nuevosAcoplados){
        acoplados = nuevosAcoplados
    } 
    method acoplados() = acoplados
    method peso() = pesoDeAcoplado * acoplados
}