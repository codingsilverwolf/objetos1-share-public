// Derechos de exportación / retenciones

object retencionEstatista {

  method aplicarA(unProducto) {
    if (unProducto.costoDeProduccion() > 1000) {
      return 200
    }
    else {
      return 300
    }
    
  }
  
}

object retencionPrivatizadora {
  method aplicarA(unProducto) {
    return 50 + (unProducto.cantidad()/10).floor()
  }
  
}

object retencionDemagogica {
  var valorActual = 100
  method cambiarValorActual(unValor) {
    valorActual = unValor    
  }
  method aplicarA(unProducto) {
    return valorActual   
  }
  
}

object retencionNula {
  method aplicarA(unProducto) {
    return 0
  }
  
}