object puenteDeBrooklyn {
    // El puente de Brooklyn deja pasar a un mensajero si su peso es menor o igual a 1000
    method dejaPasar(unMensajero) = unMensajero.peso() <= 1000
}

object laMatrix {
    // La Matrix deja pasar a un mensajero si puede llamar
    method dejaPasar(unMensajero) = unMensajero.puedeLlamar()
}
