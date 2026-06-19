import criaturas.*
import mascotasmitologicas.*

object guardian {
    method poderExtra() = 100
    method esExtraordinario(unaCriatura) = unaCriatura.poderMagico() > 50
    method ritualDeCambioDeRol(unaCriatura, nuevaMascota){
        unaCriatura.cambiarADomador()
        unaCriatura.entrenarMascotaMitologica(nuevaMascota)
    }
}

object hechicero {
    method poderExtra() = 0
    method esExtraordinario(unaCriatura) = true
    method ritualDeCambioDeRol(unaCriatura, nuevaMascota){
        unaCriatura.cambiarAGuardian()
    }
}

object domador{
    method poderExtra(unaCriatura) = unaCriatura.cantidadDeMascotasEntrenadasConCuernos() * 150
    method esExtraordinario(unaCriatura) = unaCriatura.poderMagico() >= 15 && unaCriatura.todasLasMascotasSonVeteranas()
    method ritualDeCambioDeRol(unaCriatura, nuevaMascota){
        if (unaCriatura.hayAlgunaMascotaConCuernos()){
            unaCriatura.cambiarAHechicero()
        } else {
            self.error("El ritual fue cancelado: no hay mascota con cuernos")
        }
    }
}
