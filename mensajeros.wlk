import metodoDeTransporte.*

object roberto{
    var vehiculoActual = nada
    method pesoPropio() = 0

    method puedeLlamar() = true
    method pesoDelVehiculo() = self.pesoPropio() * vehiculoActual.peso()

    method cambiarMetodoDeTransporte(){
        if (vehiculoActual == bicicleta.transporte){
            vehiculoActual = camion.transporte
        } else if (vehiculoActual == camion.transporte){
            vehiculoActual = bicicleta.transporte
        }
    }

    method pesoSegunMetodoDeTransporte(){
        return if (vehiculoActual == bicicleta.transporte){
            self.pesoPropio() + bicicleta.peso()
        } else if (vehiculoActual == camion.transporte){
            self.pesoPropio() + camion.peso()
        }
    }
}

object chuckNorris {
    method puedeLlamar() = true

}

object nada{}
