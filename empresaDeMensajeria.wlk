import mensajeros.*
import destinos.*

object empresaDeMensajeria {
    const mensajeros = []
    method mensajeros() = mensajeros


    method contratar_DeMensajero(unMensajero){
        mensajeros.add(unMensajero)
    }

    method despedir_DeMensajero(unMensajero){
        mensajeros.remove(unMensajero)
    }

    method despedirATodosLosMensajeros(){
        mensajeros.clear()
    }

    method esGrandeLaMensajeria(){
        return mensajeros.size() > 2
    }

    method pesoDelUltimoMensajero(){
        return mensajeros.last().pesoPropio()
    }

    method buscarMensajero(unMensajero) {
        return mensajeros.contains(unMensajero)
    }

    method puedeEntregarUnPaquete(unPaquete){
        return mensajeros.any { mensajero => mensajero.puedeLlevarPaquete(unPaquete) }
    }

    method obtenerMensajerosQuePuedenLlevarPaquete(unPaquete){
        return mensajeros.filter { mensajero => mensajero.puedeLlevarPaquete(unPaquete) }
    }

    method promedioDelPesoDeLosMensajeros(){
        
    }

}

object paqueteSinImportancia {
    var pagoDelPaquete = true

    method peso() = 10
    method pagoDelPaquetePorDestino() = 50

    method pagoDelPaquete() = pagoDelPaquete
    //Cambia el estado del pago del paquete a verdadero"
    method pagarElPaquete(){
        pagoDelPaquete = true
    } 

    //cambia el estado del pago del paquete a falso"
    method noPagarElPaquete(){
        pagoDelPaquete = false
    }
}

object paquetito {
    method pagoDelPaquete() = true
    method peso() = 0
}

object paquetonViajero {
    const destinos = [puenteDeBrooklyn, laMatrix]
    method totalDelPago() = destinos.size() * self.pagoDelPaquetePorDestino()
    method destinos() = destinos
    method pagoDelPaquetePorDestino() = 100

    method pagoDelPaquete() = true
    method peso() = 1000
    
}


object nada{}