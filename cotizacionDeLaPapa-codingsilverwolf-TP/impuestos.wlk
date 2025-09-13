import papa.*

object impuestoSimple {
  // El impuesto se puede aplicar a la papa, batata o zapallo. 
  method aplicarA(unProducto){
    return unProducto.costoDeProduccion()*0.1  }
}

object impuestoConGarantia {
  method aplicarA(unProducto){
    return (unProducto.costoDeProduccion()*0.05).max(100)  }
}

object impuestoCompuesto {
  method aplicarA(unProducto){
    return (impuestoSimple.aplicarA(unProducto) + impuestoConGarantia.aplicarA(unProducto))/2 }
}

