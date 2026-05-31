
object puenteDeBrooklyn {
    method  dejarPasarSiPesaMasDe1000Kg(unMensajero){
        if (unMensajero.pesoSegunMetodoDeTransporte() > 1000){
            unMensajero.puedeLlevarPaquete(unMensajero)
        }
    }

}

object laMatrix {
    method dejarPasarSiHacenUnaLlamada(unMensajero){
        if (unMensajero.puedeLlamar()){
            unMensajero.puedeLlevarPaquete(unMensajero)
        }
    }
}

