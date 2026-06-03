import mensajeros.*
import destinos.*

object empresaDeMensajeria {
    const property mensajeros = []
    const property paquetesPendientes = []
    const property paquetesEntregados = []

    // Contrata a un mensajero
    method contratar_DeMensajero(unMensajero) { mensajeros.add(unMensajero) }

    // Despide a un mensajero
    method despedir_DeMensajero(unMensajero) { mensajeros.remove(unMensajero) }

    // Despide a todos los mensajeros
    method despedirATodosLosMensajeros() { mensajeros.clear() }

    // Devuelve true si hay más de 2 mensajeros contratados
    method esGrandeLaMensajeria() = mensajeros.size() > 2

    // Devuelve el peso del último mensajero contratado
    method pesoDelUltimoMensajero() = mensajeros.last().peso()

    // Devuelve true si el mensajero está contratado
    method buscarMensajero(unMensajero) = mensajeros.contains(unMensajero)

    // Devuelve true si al menos un mensajero puede entregar el paquete
method puedeEntregarUnPaquete(unPaquete){
        return mensajeros.any({ m => unPaquete.puedeSerEntregadoPor(m) })
    }

    // Devuelve una lista con los mensajeros que pueden llevar un paquete
    method obtenerMensajerosQuePuedenLlevarPaquete(unPaquete){
        return mensajeros.filter({ m => unPaquete.puedeSerEntregadoPor(m) })
    }

    // Un mensajero tiene sobrepeso si el peso promedio de los mensajeros es mayor a 500
    method tieneSobrepeso() {
        if (mensajeros.isEmpty()){
            return false
        }
        const pesoTotal = mensajeros.sum({ m => m.peso() })
        return (pesoTotal / mensajeros.size()) > 500
    }

    // Envia un paquete. Si el paquete no puede ser entregado por ningún mensajero, lo agrega a pendientes
    method enviarPaquete(unPaquete) {
        if (self.puedeEntregarUnPaquete(unPaquete)) {
            paquetesEntregados.add(unPaquete)
        } else {
            paquetesPendientes.add(unPaquete)
        }
    }

    // Calcula la facturación total sumando el pago de cada paquete entregado
    method facturacionTotalDeLosPaquetesEntregados() {
        return paquetesEntregados.sum({ paquete => paquete.pagoDelPaquetePorDestino() })
    }

    // Revisa todos los paquetes pendientes y los intenta enviar nuevamente
    method enviarTodosLosPaquetesPendientes() {
        const copiaPendientes = paquetesPendientes.copy()
        paquetesPendientes.clear()
        copiaPendientes.forEach({ paquete => self.enviarPaquete(paquete) })
    }

    // Revisa todos los paquetes pendientes, encuentra el más caro y lo envía
    method buscarPaqueteMasCaroYEnviarlo() {
        if (not paquetesPendientes.isEmpty()) {
            const masCaro = paquetesPendientes.max({ p => p.pagoDelPaquetePorDestino() })
            paquetesPendientes.remove(masCaro)
            self.enviarPaquete(masCaro)
        }
    } 
}

object paqueteSinImportancia {
    var property pagoDelPaquete = true
    var property destino = puenteDeBrooklyn 
    
    method peso() = 10

    // Monto del pago del paquete por destino.
    method pagoDelPaquetePorDestino() = 50

    //Redefine la variable de pagoDelPaquete solamente en booleanos si se ""paga"" o ""no se paga"". como true o false respectivamente
    method pagarElPaquete() { pagoDelPaquete = true } 
    method noPagarElPaquete() { pagoDelPaquete = false }

    // El paquete puede ser entregado por un mensajero si el paquete está pago y el destino deja pasar al mensajero
    method puedeSerEntregadoPor(unMensajero) {
        return self.pagoDelPaquete() && destino.dejaPasar(unMensajero)
    }
}

object paquetito {
    method pagoDelPaquetePorDestino() = 0
    method pagarElPaquete() {}
    method puedeSerEntregadoPor(unMensajero) = true 
}

object paquetonViajero {
    const property destinos = [puenteDeBrooklyn, laMatrix]
    var property montoPagado = 0
    
    // El precio total del paquete es la cantidad de destinos multiplicada por 100
    method precioTotal() = destinos.size() * 100

    // El pago del paquete es verdadero si el monto pagado es mayor o igual al precio total del paquete
    method pagoDelPaquete() = montoPagado >= self.precioTotal()

    // Monto del pago del paquete por destino.
    method pagoDelPaquetePorDestino() = 100

    // redefine la variable montoPagado sumando el nuevo pago al monto ya pagado
    method pagar(monto) { montoPagado = montoPagado + monto }

    // El paquete puede ser entregado por un mensajero si el paquete está pago y el mensajero puede pasar por todos los destinos
    method puedeSerEntregadoPor(unMensajero) {
        return self.pagoDelPaquete() && destinos.all({ dest => dest.dejaPasar(unMensajero) })
    }
}

object paqueteGigante {
    var property pagoDelPaquete = true
    var property destino = laMatrix
    
    method peso() = 2000

    // Monto del pago del paquete por destino.
    method pagoDelPaquetePorDestino() = 1000

    //Redefine la variable de pagoDelPaquete solamente en booleanos si se ""paga"" o ""no se paga"". como true o false respectivamente
    method pagarElPaquete() { pagoDelPaquete = true } 
    method noPagarElPaquete() { pagoDelPaquete = false }

    // El paquete puede ser entregado por un mensajero si el paquete está pago y el destino deja pasar al mensajero
    method puedeSerEntregadoPor(unMensajero) {
        return self.pagoDelPaquete() && destino.dejaPasar(unMensajero)
    }
}


object nada{}