import metodoDeTransporte.*

object roberto {
    var vehiculoActual = camion.transporte()
    var pesoDeRoberto = 0

    method vehiculoActual() = vehiculoActual
    method pesoPropio() = pesoDeRoberto
    method puedeLlamar() = true
    method pesoDelVehiculo() = self.pesoPropio() * vehiculoActual.peso()


    method cambiarPesoDeRoberto(nuevoPeso){
        pesoDeRoberto = nuevoPeso
    }


    method puedeLlevarPaquete(unPaquete){
        return self.puedeLlamar() && (unPaquete.peso() + self.pesoDelVehiculo() <= 1000) && unPaquete.estaPagoElPaquete()
    }

    method puedeLlevarConCamion(unPaquete, unAcoplado){
        return self.puedeLlamar() && (unPaquete.peso() + unAcoplado * camion.pesoDeAcoplado() <= 1000)
    }

    method cambiarMetodoDeTransporte(){
        if (vehiculoActual == bicicleta.transporte()){
            vehiculoActual = camion.transporte()
        } else if (vehiculoActual == camion.transporte()){
            vehiculoActual = bicicleta.transporte()
        }
    }

//Retorna el peso del paquete actual segun metodo de transporte utilizado por Roberto.
    method pesoSegunMetodoDeTransporte(){
        return if (vehiculoActual == bicicleta.transporte()){
            self.pesoPropio() + bicicleta.peso()
        } else if (vehiculoActual == camion.transporte()){
            self.pesoPropio() + camion.peso()
        }
    }
}

object chuckNorris {
    var pesoDeChuckNorris = 80

    method pesoPropio() = pesoDeChuckNorris
    method puedeLlamar() = true
    method puedeLlevarPaquete(unPaquete){
        return self.puedeLlamar() && unPaquete.peso() <= 1000
    }
}

object neo {
    method pesoPropio() = 0
    var creditoDeNeo = 0

    //-Creditos-//
    
    //Comprueba si neo tiene credito
    method tieneCredito() = creditoDeNeo > 0

    //Cambia el credito de neo segun el parametro a colocar
    method cambiarCreditoDeNeo(nuevoCredito){
        creditoDeNeo = nuevoCredito
    }

    /*Comprueba si neo tiene credito con una combinación de funciones "tieneCredito y puede llevar el paquete" 
    que devuelve un booleano.
    */
    method tieneCreditoYPuedeLlevarPaquete(unPaquete){
        return self.tieneCredito() && self.puedeLlevarPaquete(unPaquete)
    }
    //-----------------------------------------------------------//



    //Comprueba si el peso de neo es 0 para determinar si vuela"
    method puedeLlevarPaquete(unPaquete){
        return self.pesoPropio() == 0
    }
    //-----------------------------------------------------------//

}

object paqueteSinImportancia {
    var pagoDelPaquete = true
    method peso() = 10

    
    //Cambia el estado del pago del paquete a verdadero"
    method pagarElPaquete(){
        pagoDelPaquete = true
    } 

    //cambia el estado del pago del paquete a falso"
    method noPagarElPaquete(){
        pagoDelPaquete = false
    }
}


object nada{}
