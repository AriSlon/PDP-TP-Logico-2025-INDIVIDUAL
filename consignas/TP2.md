# Consigna TP2: Lógica de primer orden. Polimorfismo.

## Objetivos

- Definir predicados en Prolog, trabajando con individuos simples y compuestos.
- Identificar correctamente cuándo corresponde trabajar con **existencia**, **no existencia** y **para todo**, asegurando que los predicados que lo requieran sean **inversibles**.
- Evitar repeticiones de lógica, abstrayendo y aprovechando el uso de predicados polimórficos.
- Desarrollar de forma **iterativa** usando **tests** automáticos :test_tube:

## Lecturas y lectores

Queremos armar un programa para analizar los hábitos de lectura de un grupo de personas, así como los diferentes materiales de lectura que leen.

Los distintos materiales de lectura que consideraremos para nuestro modelo son haikus, libros, papers y sagas de libros, pero a futuro debería ser fácil de incorporar nuevos tipos de materiales de lectura.

Considerar que los distintos materiales de lectura se representan con **functores** con esta forma:

- `haiku(Texto)`
- `libro(Nombre, Editorial, CantidadDePaginas)`
- `paper(Titulo, CantidadDePaginas, CantidadDeVisitas)`
- `saga(Nombre, CantidadDeLibros)`

Para analizar los hábitos de las personas, contamos con un predicado `leyo/2` que relaciona a una persona con cada material de lectura que leyó.

> :bulb: Podés ver ejemplos de lecturas concretas en el código inicial.
> 
> :warning: Atención: no es necesario que alguien haya leído un material de lectura para que podamos hacer afirmaciones sobre el mismo. 

### Lecturas intensas :books:

Definir un predicado `lecturaIntensa/1` para saber si un material de lectura es intenso:

- Un libro es intenso si tiene al menos 500 páginas o si es de editorial `paidos`.
- Un paper es intenso si la diferencia entre la cantidad de páginas y la cantidad de visitas es mayor que 100.
- Una saga es intensa si tiene más de tres libros.
- Los haikus son poemas muy cortos (tres versos de 5, 7 y 5 sílabas), por lo que no se consideran intensos.

A continuación se muestran algunos ejemplos de uso:

```Prolog
?- lecturaIntensa(saga(fundacion,7)).
true

?- lecturaIntensa(libro(elAleph,paidos,146)).
true

?- lecturaIntensa(paper("Las fronteras de cristal en la carrera laboral de las mujeres. Género, subjetividad y globalización", 12, 130)).
false

?- lecturaIntensa(haiku("Mil pequeños peces blancos/Como si hirviera/El color del agua")).
false
```

> :exclamation: **No se espera que este predicado sea inversible.**

> :test_tube: Al correr los tests con `run_tests.` vas a encontrar los resultados para esta parte bajo el título **% PL-Unit: tests_tp2_lecturaIntensa**

### Lecturas mainstream :globe_with_meridians:

Una lectura es mainstream cuando todas las personas la leyeron.

> :exclamation: Se espera que el predicado `esMainstream/1` sea inversible.

> :test_tube: Al correr los tests con `run_tests.` vas a encontrar los resultados para esta parte bajo el título **% PL-Unit: tests_tp2_esMainstream**

### Lectores casuales :eyeglasses:

Definir un predicado `lectorCasual/1` que se cumpla para una persona cuando todo lo que leyó es accesible, ya sea por **no ser intenso** o por ser **mainstream**. 

> :exclamation: Se espera que el predicado `lectorCasual/1` sea inversible.

> :test_tube: Al correr los tests con `run_tests.` vas a encontrar los resultados para esta parte bajo el título **% PL-Unit: tests_tp2_lectorCasual**

### Lectura más larga :clock10:

Por último queremos saber cuál es la **lectura más larga** de una persona mediante un predicado `lecturaMasLarga/2`, que relacione a la persona con un material de lectura que haya leído y sea más largo que todos los demás que leyó.

Sabemos que:
- Una saga es más larga que otra si tiene más libros.
- Las sagas son más largas que los libros y los papers.
- En general, un material de lectura para el cual conocemos la cantidad de páginas que tiene se considera más largo que otro cuando la cantidad de páginas es mayor.
- Cualquier material **que no sea un haiku** es más largo que un haiku.

A continuación se muestran algunos ejemplos de consulta y respuesta a modo de referencia, teniendo en cuenta la información que disponemos de las personas en nuestra base de conocimientos:

```Prolog
> lecturaMasLarga(javi, Lectura).
Lectura = libro(wicked, planeta, 420).
> lecturaMasLarga(nico, Lectura).
Lectura = saga(dune,14).
```

> :exclamation: Se espera que `lecturaMasLarga/2` sea completamente inversible.

> :test_tube: Al correr los tests con `run_tests.` vas a encontrar los resultados para esta parte bajo el título **% PL-Unit: tests_tp2_lecturaMasLarga**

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

- Repetición de lógica: si encontrás que estás repitiendo alguna idea, pensá si no hay alguna abstracción que se esté perdiendo que permita solucionarlo.

- Uso de `=` para chequear que dos variables diferentes se hayan unificado con el mismo individuo. Recordá que se puede **usar la misma variable** cuando la intención es que se trate del mismo individuo.

- **Singleton variables**: si tu solución funciona pero te aparece este warning, revisá si no usaste una variable nombrada donde podrías haber usado una **variable anónima**. El uso de variables anónimas sirve para explicitar la intención de consultar únicamente **si existe** algún individuo que cumpla con lo que querés, sin importar de qué individuo se trate, o que cierta información de un individuo compuesto no es relevante.

Otros aspectos importantes para revisar:
- **Expresividad:** ¿los nombres elegidos para predicados y variables son claros y representativos?

- **Definiciones por extensión vs. comprensión**: Asegurate de no haber definido mediante **hechos** aquella información que pudiera deducirse a partir de otra que ya tengas representada, y te permita **generalizar** esas definiciones usando **reglas**.

## Entrega de TP

Una vez que hayas subido tu solución para el trabajo práctico, recordá:
- crear un tag para que se corran las pruebas en el servidor de GitHub, como se explicaba en el TP0,
- crear un issue de entrega para avisar que ya está listo para revisar.

