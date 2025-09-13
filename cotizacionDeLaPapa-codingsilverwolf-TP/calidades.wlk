object calidadBuena{
  method costo(unaCantidad) {
    return unaCantidad*3
  }
}

object calidadRegular {
  
  method costo(unaCantidad){
    return unaCantidad*pepe.cotizacion()
  }
}

object calidadPremium {
  method costo(unaCantidad){
    return unaCantidad*4.5
  }
}

object pepe{
  method cotizacion () {
    return 1
  }
}