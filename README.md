# banco_de_fisica - PARTE 1

### Qué cambié
- **Bounce de la caja (CajaRampa)**: probé con 0 y con 0,7 en el Physics Material Override.
- **Can Sleep (CajaReposo)**: lo probé activado y desactivado.
- **Punto de giro del péndulo**: subí Articulacion y Soporte.

### Prueba 1 - Caja con Bounce 0 y 0,7
- **Bounce 0:** la caja baja hasta la mitad de la rampa y se queda completamente quieta.
- **Bounce 0,7:** la caja rebota y sale disparada, choca con el bordillo de su zona y vuelve a rebotar hacia la rampa, quedándose a nada de caer. En total rebota 3 veces.
- **Conclusión:** Bounce indica cuánta energía conserva la caja al chocar. Con 0 no rebota nada; con 0,7 sigue rebotando

### Prueba 2 - Caja en reposo, Can Sleep e impulso
- **Con Can Sleep activado:** al quedarse quieta, el texto pone "Caja dormida", al pulsar Dar impulso, la caja se despierta y el texto cambia a "Caja activa". Cuando vuelve a quedarse quieta, pasa otra vez a "Caja dormida"
- **Con Can Sleep desactivado:** el texto se mantiene siempre en "Caja activa", aunque la caja esté quieta.
- **Conclusión:** Godot "duerme" los cuerpos que llevan un rato quietos para no calcularlos, y apply_central_impulse() los despierta. Sin Can Sleep nunca se duermen.

### Prueba 3 - Péndulo antes y después de mover el punto de giro
- **Antes:** el balanceo es lento y cuesta lograr que dé la vuelta completa, se siente pesado.
- **Después (articulación y soporte más arriba):** el balanceo es mucho más rápido y se siente más ligero.
- **Conclusión:** el PinJoint2D hace girar el péndulo alrededor del punto de unión, así que cambiar de sitio ese punto cambia el recorrido y la sensación del balanceo.

### Uso de IA en esta parte:
- Diseño del README y explicación de Can Sleep y utilidad en el programa.


# PARTE 2

**Archivo a abrir:** juego.tscn. Abre el proyecto en Godot, abre esa escena y pulsa **F6**.

**Cómo se juega:** controlas una caja y hay que llevarla hasta la zona verde del otro lado de la rampa. En el camino hay un péndulo que la lanza hacia atrás y dos pelotas rojas que caen del cielo y rebotan sin parar si te tocan, pierdes.
- A / D o flechas: mover la caja
- Espacio: saltar 
- R: reiniciar

**Ajustes de física que usé:**
- **Fricción:** suelo 0,8 y caja 0,6, para que la caja avance con control y pueda subir la rampa.
- **Rebote:** caja 0,3 y péndulo 0,5. Las pelotas que matan tienen Bounce 1,0 y fricción 0 para que reboten una y otra vez sin perder altura.
- **Punto de giro:** el péndulo cuelga con un PinJoint2D de un soporte fijo, lo bastante largo para rozar el suelo y obligar a esquivarlo.
- **Can Sleep desactivado** en la caja, el péndulo y las pelotas, para que nunca se queden dormidos mientras se juega.

### ¿Dónde usaría uno de estos ajustes en mi juego?
En mi juego añadiría, en un nivel, una zona donde van cayendo piedras que rebotan en el suelo y vuelven a subir. Usaría un Bounce alto en las piedras para que no se paren nunca. La luciérnaga en este nivel tendrá que derrotar a los enemigos a la vez que esquiva dicho obstaculo.

### Uso de IA en esta parte:
- Diseño del README, corrección ortográfica y diseño para el programa del juego.
