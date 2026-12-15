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
