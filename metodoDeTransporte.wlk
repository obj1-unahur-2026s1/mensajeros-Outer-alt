
object bicicleta {
    method transporte() = "bicicleta"
    method peso() = 5
}

object camion {
    var acoplados = 2
    method transporte() = "camion"
    method pesoDeAcoplado() = 500 

    method cambiarAcoplados(nuevosAcoplados){
        acoplados = nuevosAcoplados
    } 
    method acoplados() = acoplados
    method peso() = self.pesoDeAcoplado() * acoplados
}