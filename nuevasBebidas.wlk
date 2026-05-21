import bebidas.*

object licuadoDeFrutas {
    const ingredientes = []
    method agregaringrediente(algo){ ingredientes.add(algo) }
    method nutrientes() {
    return ingredientes.map({ing => ing.nutrientes()})
  }
    method litros(dosisConsumida) {
      return (dosisConsumida -(dosisConsumida % 1000)) / 1000
    }
    //precondición: la dosis consumida tiene que ser de al menos 1 litro
    method rendimientoQueOtorga(dosisConsumida){
        return ingredientes.sum({ing => ing.nutrientes()}) * self.litros(dosisConsumida)
    }
}
object aguaSaborizada {
    var sabor = whisky
    method asignarSabor(bebida) {
      sabor = bebida
    }
    method rendimientoQueOtorga(dosisConsumida) = 1 + sabor.rendimientoQueOtorga(dosisConsumida / 4)
}
object coctel{
    const bebidas = []
    method agregarBebida(bebida) {
        bebidas.add(bebida)
    }

    method rendimientoQueOtorga(dosisConsumida){
        var resultado = 1
        bebidas.forEach({bebida => resultado = resultado * bebida.rendimientoQueOtorga(dosisConsumida)})
        return resultado
    }
}