import calidades.*
import impuestos.*
import retenciones.*
object papa {
  
  var cantidad = 50
  var calidad = calidadBuena
  var impuesto = impuestoSimple
  var retencion = retencionNula

  // preciso el getter de cantidad para la retención privatizador
  method cantidad(){
    return cantidad
  }

  // setters. Los necesito porque estas cosas las quiero cambiar.
  method cantidad(unaCantidad){
    cantidad = unaCantidad
  }
  method calidad(unaCalidad){
    calidad = unaCalidad
  }
  method impuesto(unImpuesto){
    impuesto = unImpuesto
  }

  method retencion(unaRetencion){
    retencion = unaRetencion
  }
  
  // Calcular consto de producción
  method costoDeProduccion(){
    return calidad.costo(cantidad)    
  }


  method importeTotal(){
    return self.costoDeProduccion() + impuesto.aplicarA(self) + retencion.aplicarA(self)

  }
  
}




object batata {
  // sólo aplica impuesto simple, el de garantía y el compuesto
  var impuesto = impuestoSimple
  method impuesto(unImpuesto){
    impuesto = unImpuesto
  }

  method costoDeProduccion(){
    return 500
  }

  method importeTotal(){
    return self.costoDeProduccion() + impuesto.aplicarA(self)
  }
  

}

object zapallo {
  var cantidad = 50
  var retencion = retencionEstatista

  // preciso el getter de cantidad para la retención privatizador
  method cantidad(){
    return cantidad
  }

  method cantidad(unaCantidad){
    cantidad = unaCantidad
  }
  method retencion(unaRetencion){
    retencion = unaRetencion
  }
  
  method costoDeProduccion(){
    return cantidad*pepe.cotizacion()
  }

  method importeTotal(){
    return self.costoDeProduccion() + retencion.aplicarA(self)/2
  }

  
}