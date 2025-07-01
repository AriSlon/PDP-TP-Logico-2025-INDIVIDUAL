# Consigna TP1: Existe, No Existe, Para Todo

## Objetivos

- Definir predicados en Prolog, identificando correctamente cuándo corresponde trabajar con **existencia**, **no existencia** y **para todo**.
- Asegurar que los predicados principales sean **inversibles**.

## Atrápalos a todos!

El Profesor Oak nos encomendó la tarea de registrar la información sobre diversas especies de pokemones para aprender más sobre estas simpáticas criaturas.

Sabemos que hay muchísimas especies y constantemente se descubren nuevas, por eso necesitamos armar un programa que nos permita analizar la información que fuimos recolectando.

Tenemos una base de conocimientos de este estilo:

``` prolog
% tipo(Especie, Tipo).
tipo(charmander, fuego).
tipo(charmeleon, fuego).
tipo(charizard, fuego).
tipo(charizard, volador).
% ... etc

% evolucion(Especie, Evolucion).
evolucion(charmander, charmeleon).
evolucion(charmeleon, charizard).
% ... etc

puedeEvolucionar(Especie, Evolucion):-
  evolucion(Especie, Evolucion).
puedeEvolucionar(Especie, Evolucion):-
  evolucion(Especie, OtraEspecie),
  puedeEvolucionar(OtraEspecie, Evolucion).
```

> :bulb: La relación `evolucion/2` es naturalmente **antisimétrica**, **irreflexiva** y **no transitiva**; indica que la segunda especie es una evolución directa de la primera.
>
> En cambio la relación `puedeEvolucionar/2` sí es **transitiva**, indicando que la primera eventualmente puede evolucionar en la segunda (directa o indirectamente).
>
> Asegurate de usar la relación más apropiada cuando corresponda en base al problema que se plantee.

### Análisis de tipos :fire: :leaves:

Necesitamos saber si dos tipos (ej. fuego, planta, volador...) son **incompatibles**. Decimos que dos tipos son incompatibles si no existe ninguna especie que tenga ambos tipos a la vez.

Por ejemplo, agua y planta deberían ser incompatibles de acuerdo a la base de conocimientos inicial, pero fuego y volador no (porque charizard, por ejemplo, tiene ambos tipos).

> :exclamation: Desarrollar un predicado `incompatibles/2` que cumpla con lo solicitado **asegurando que sea inversible**.

> :test_tube: Al correr los tests con `run_tests.` vas a encontrar los resultados para esta parte bajo el título **% PL-Unit: tests_tp1_tiposIncompatibles**

### Especies y evoluciones :bug: :butterfly:

En base a la información que tenemos de las distintas especies necesitamos desarrollar los siguientes predicados inversibles para:

- Saber si una especie es `ultimaEvolucion/1`, que se cumple para aquellas especies que son evolución de alguna especie, pero no evolucionan en otra.

  Ejemplos:

  ```prolog
  ?- ultimaEvolucion(charizard).
  true. % Porque es la evolución de charmeleon y no hay una siguiente evolución

  ?- ultimaEvolucion(charmeleon).
  false. % Porque si bien es evolución de charmander, a su vez evoluciona en charizard

  ?- ultimaEvolucion(farfetchd).
  false. % Porque no es evolución de otra especie
  ```

  > :exclamation: Asegurar que el predicado `ultimaEvolucion/1` sea inversible.

  > :test_tube: Al correr los tests con `run_tests.` vas a encontrar los resultados para esta parte bajo el título **% PL-Unit: tests_tp1_ultimaEvolucion**

- Saber si una especie es `predecible/1`, que se cumple para una especie de un determinado tipo si todas las especies a las que **puede evolucionar** (de haber alguna) también tienen ese tipo.

  Ejemplos:

  ```prolog
  ?- predecible(charmander).
  true. % Porque todas las posibles evoluciones son de fuego

  ?- predecible(porygon).
  false. % Porque tiene posibles evoluciones que no son de tipo normal

  ?- predecible(flareon).
  true. % No tiene evoluciones posibles
  ```

  > :exclamation: Asegurar que el predicado `predecible/1` sea inversible.

  > :test_tube: Al correr los tests con `run_tests.` vas a encontrar los resultados para esta parte bajo el título **% PL-Unit: tests_tp1_predecible**

## Checkpoint de autorevisión :mag::broom::repeat:

Si estás leyendo esto y todas las pruebas están pasando: :tada: **felicitaciones** :tada: tu solución está cumpliendo con la funcionalidad esperada.

> :exclamation: Si no lo hiciste todavía, asegurate de subir tus cambios de la misma forma que se explicó en el TP0, usando los comandos:
> - `git add .` seguido de `git commit -m "mensaje del commit"` (o alternativamente `git commit -am "mensaje del commit"` que combina ambas operaciones), para versionar tus cambios localmente,
> - y luego `git push` para que se suban al repo remoto.

Sin embargo, todavía hay algo más para hacer antes de dar por terminado el trabajo. No olvides que el desarrollo es un proceso iterativo, nadie pretende que quede todo impecable a la primera pasada :smile:

1. :mag: Revisá la solución en busca de cosas mejorables.
2. :broom: Si encontrás alguna mejora posible, realizala, volvé a correr las pruebas, y si todo está ok, volvé a subir la solución.
3. :repeat: Repetí los pasos anteriores hasta que estés conforme con el resultado.

Prestá especial atención a los siguientes *code smells* que puede que estén presentes en tu solución:

- Uso de `=` para chequear que dos variables diferentes se hayan unificado con el mismo individuo. Recordá que se puede **usar la misma variable** cuando la intención es que se trate del mismo individuo.
- **Singleton variables**: si tu solución funciona pero te aparece este warning, revisá si no usaste una variable nombrada donde podrías haber usado una **variable anónima**. El uso de variables anónimas sirve para explicitar la intención de consultar únicamente **si existe** algún individuo que cumpla con lo que querés, sin importar de qué individuo se trate.

Otros aspectos importantes para revisar:
- **Expresividad:** ¿los nombres elegidos son claros y representativos?

  Prestá especial atención a esto si en una regla hay más de una variable de un mismo "tipo" (como ser dos especies), pero la semántica que tienen es diferente. Elegir buenos nombres puede ayudar a desambiguar qué rol cumple cada individuo.

- **Definiciones por extensión vs. comprensión**: Asegurate de no haber definido mediante **hechos** aquella información que pudiera deducirse a partir de otra que ya tengas representada y te permita **generalizar** esas definiciones usando **reglas**.

- Potenciales simplificaciones:
  - **Equivalencia lógica entre para todo y no existencias**: recordá que `not((p(X), not(q(X))))` es equivalente a `forall(p(X), q(X))`.
  - Si estás usando **`forall`** para afirmar que **todos los individuos que existen** de un mismo "tipo" (como ser todas las especies existentes, o todos los tipos de pokemon) **no cumplen** con algo, analizá si no podría directamente **negarse la existencia de algún individuo** que cumpla con la condición en cuestión.

## Entrega de TP

Una vez que hayas subido tu solución para el trabajo práctico, recordá crear un tag para que se corran las pruebas en el servidor de GitHub, como se explicaba en el TP0 (usando un nuevo nombre de versión).
