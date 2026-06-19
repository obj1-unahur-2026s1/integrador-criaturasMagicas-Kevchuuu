import roles.*
class Criatura {
  var property poderMagico
  var rolActual
  var property astucia
  const property reino
  const mascotasMitologicasEntrenadas = []

  method rolActual() = rolActual
  method obtenerPoderOfensivoSegun() = poderMagico * 10 + rolActual.poderExtra(self)
  method esFormidable() = self.esAstuta() || self.esExtraordinaria()
  method esExtraordinaria() = rolActual.esExtraodinario(self)
  method esAstuta() // metodo abtracto no puedo inicializar
  method entrenarMascotaMitologica(unaMascota){
        mascotasMitologicasEntrenadas.add(unaMascota)
    }
  method cantidadDeMascotasEntrenadasConCuernos() = mascotasMitologicasEntrenadas.count({m => m.tieneCuernos()})
  method todasLasMascotasSonVeteranas() = mascotasMitologicasEntrenadas.all({m => m.esVeterana()})
  method hayAlgunaMascotaConCuernos() = mascotasMitologicasEntrenadas.any({m => m.tieneCuernos()})
  
  method cambiarRol(nuevaMascota){
    rolActual = rolActual.ritualDeCambioDeRol(self, nuevaMascota)
  }

  method cambiarADomador() {
    rolActual = domador
  }

  method cambiarAGuardian(){
    rolActual = guardian
  }

  method cambiarAHechicero(){
    rolActual = hechicero
  }

}


/* Subclases */

class Duende inherits Criatura{

  override method obtenerPoderOfensivoSegun() = super() * 1.1
  override method esAstuta() = false
}

class Hadas inherits Criatura{
  var kmAVolar = 2 /* Nacen con la capacidad de volar tan solo 2 km */

  method kmAVolar() = kmAVolar
  method hastaCuantosKmPuedeVolar() = 25
  method aumentarKmAVolar(cantidadKm){
    kmAVolar = (kmAVolar + cantidadKm).min(25)
  }
  override method esAstuta() = astucia > 50
  override method esExtraordinaria() = super() && self.puedeVolarMasDe10Km()
  method puedeVolarMasDe10Km() = kmAVolar > 10
}