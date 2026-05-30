import mensajeros.*

object empresaDeMensajeria {
    const mensajeros = []

    method agregar_DeMensajero(unMensajero){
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

    method elPrimerMensajeroPuedeEntregarPaquete(unPaquete){
        return mensajeros.first().puedeLlevarUnPaquete(unPaquete)
    }

    method pesoDelUltimoMensajero(){
        return mensajeros.last().pesoPropio()
    }


}