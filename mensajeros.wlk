import metodoDeTransporte.*


object roberto {
    var property vehiculoActual = camion
    var property pesoPropio = 90
    
    // El peso total de roberto es la suma de su peso propio y el peso del vehículo actual
    method peso() = pesoPropio + vehiculoActual.peso()

    //No puede llamar a nadie
    method puedeLlamar() = false 

}


object chuckNorris {
    method peso() = 80

    // Chuck Norris puede llamar a cualquiera, incluso a sí mismo
    method puedeLlamar() = true
    
}

object neo {
    var property creditoDeNeo = 20

    // Neo puede volar asi que no lleva nada de peso
    method peso() = 0

    // tiene credito si su crédito es mayor a 0, y puede llamar si tiene crédito
    method tieneCredito() = creditoDeNeo > 0
    method puedeLlamar() = self.tieneCredito()
}


