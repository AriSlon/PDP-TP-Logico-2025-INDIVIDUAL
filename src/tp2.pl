% --------------------------------
% Predicados a desarrollar
% --------------------------------

%Un libro es intenso si tiene al menos 500 páginas o si es de editorial paidos.
%Un paper es intenso si la diferencia entre la cantidad de páginas y la cantidad de visitas es mayor que 100.
%%Una saga es intensa si tiene más de tres libros.
%Los haikus son poemas muy cortos (tres versos de 5, 7 y 5 sílabas), por lo que no se consideran intensos.

%paginas(CantidadDePaginas):- 
  %Leyo(_, libro(_,_,CantidadDePaginas)).

%editorial(Editorial):- 
  %Leyo(_, libro(_,Editorial,_)).

%paginas(CantidadDePaginas):- 
  %Leyo(_, paper(_,CantidadDePaginas,_)).

%visitas(Visitas):- 
 % Leyo(_, paper(_,_,Visitas)).

%libros(CantidadDeLibros):-
%Leyo(_, saga(_,CantidadDeLibros)).

lecturaIntensa(libro(Nombre, Editorial, CantidadDePaginas)):-
  CantidadDePaginas >= 500.

lecturaIntensa(libro(Nombre, Editorial, CantidadDePaginas)):-
  Editorial = paidos.

lecturaIntensa(paper(Titulo, CantidadDePaginas, CantidadDeVisitas)):-
  CantidadDePaginas - CantidadDeVisitas >= 100.

lecturaIntensa(saga(Nombre, CantidadDeLibros)):-
  CantidadDeLibros > 3.


esMainstream(???).

lectorCasual(???).

lecturaMasLarga(???, ???).

% --------------------------------
% Código inicial - NO TOCAR
% --------------------------------

leyo(nico, saga(dune,14)).
leyo(nico, saga(harryPotter,7)).
leyo(nico, libro(rebelionEnLaGranja,deBolsillo,144)).
leyo(nico, paper("No Silver Bullet: Essence and Accidents of Software Engineering", 230, 100)).
leyo(nico, paper("The relationship between design and verification", 250, 300)).
leyo(nico, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).
leyo(nico, libro(elPrincipito,paidos,96)).

leyo(daiu, libro(elAleph,paidos,146)).
leyo(daiu, paper("The relationship between design and verification", 250, 300)).
leyo(daiu, libro(elPrincipito,paidos,96)).
leyo(daiu, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).

leyo(clara, paper("Evidence for a Distant Giant Planet in the Solar System", 170, 130)).
leyo(clara, paper("No Silver Bullet: Essence and Accidents of Software Engineering", 230, 100)).
leyo(clara, libro(rayuela,alfaguara,600)).
leyo(clara, saga(harryPotter,7)).
leyo(clara, libro(elPrincipito,paidos,96)).
leyo(clara, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).

leyo(juli, saga(harryPotter,7)).
leyo(juli, saga(elSeniorDeLosAnillos,3)).
leyo(juli, libro(elPrincipito,paidos,96)).
leyo(juli, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).

leyo(juan, libro(cosmos,planeta,362)).
leyo(juan, saga(elSeniorDeLosAnillos,3)).
leyo(juan, libro(elPrincipito,paidos,96)).
leyo(juan, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).

leyo(flor, libro(rebelionEnLaGranja,deBolsillo,144)).
leyo(flor, paper("No Silver Bullet: Essence and Accidents of Software Engineering", 230, 100)).
leyo(flor, libro(elPrincipito,paidos,96)).
leyo(flor, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).

leyo(javi, haiku("Mil pequeños peces blancos/Como si hirviera/El color del agua")).
leyo(javi, libro(wicked, planeta, 420)).
leyo(javi, libro(rebelionEnLaGranja,deBolsillo,144)).
leyo(javi, paper("Evidence for a Distant Giant Planet in the Solar System", 170, 130)).
leyo(javi, libro(elPrincipito,paidos,96)).
leyo(javi, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).

leyo(leo, haiku("Mil pequeños peces blancos/Como si hirviera/El color del agua")).
leyo(leo, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).
leyo(leo, paper("No Silver Bullet: Essence and Accidents of Software Engineering", 230, 100)).
leyo(leo, libro(elPrincipito,paidos,96)).

leyo(andy, haiku("Mil pequeños peces blancos/Como si hirviera/El color del agua")).
leyo(andy, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).
leyo(andy, libro(elAleph,paidos,146)).
leyo(andy, libro(elPrincipito,paidos,96)).

leyo(luz, haiku("Mil pequeños peces blancos/Como si hirviera/El color del agua")).
leyo(luz, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).
leyo(luz, saga(elSeniorDeLosAnillos,3)).
leyo(luz, libro(elPrincipito,paidos,96)).

leyo(ivan, libro(elPrincipito,paidos,96)).
leyo(ivan, haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")).

% --------------------------------
% TESTS - NO TOCAR
% --------------------------------

:- begin_tests(tests_tp2_lecturaIntensa).

test('un libro con muchas páginas es intenso', nondet):-
	lecturaIntensa(libro(rayuela,alfaguara,600)).

test('un libro de editorial paidos es intenso', nondet):-
  lecturaIntensa(libro(elAleph,paidos,146)).

test('un libro corto de otra editorial no es intenso', fail):-
  lecturaIntensa(libro(rebelionEnLaGranja,deBolsillo,144)).

test('un paper es intenso si la diferencia entre la cantidad de hojas y la cantidad de visitas es mayor que 100', nondet):-
  lecturaIntensa(paper("No Silver Bullet: Essence and Accidents of Software Engineering", 230, 100)).

test('un paper no es intenso si la diferencia entre la cantidad de hojas y visitas no llega a 100', fail):-
  lecturaIntensa(paper("The relationship between design and verification", 250, 300)).

test('una saga es intensa si tiene más de tres libros', nondet):-
  lecturaIntensa(saga(dune,14)).

test('una saga de 3 libros no es intensa', fail):-
  lecturaIntensa(saga(elSeniorDeLosAnillos,3)).

test('un haiku no es intenso', fail):-
  lecturaIntensa(haiku("Mil pequeños peces blancos/Como si hirviera/El color del agua")).

test('una lectura puede ser intensa independientemente de si alguien la leyó', true):-
  lecturaIntensa(saga(mundoDisco, 40)).

:- end_tests(tests_tp2_lecturaIntensa).

:- begin_tests(tests_tp2_esMainstream).

test('una lectura que fue leída por todas las personas es mainstream', nondet):-
	esMainstream(libro(elPrincipito,paidos,96)).

test('una lectura que no fue leída por todas las personas no es mainstream', fail):-
	esMainstream(saga(elSeniorDeLosAnillos,3)).

test('se pueden conocer qué lecturas son mainstream', 
  set(Material = [libro(elPrincipito,paidos,96), haiku("Primavera en el hogar/No hay nada/y sin embargo hay de todo")])):-
  esMainstream(Material).

:- end_tests(tests_tp2_esMainstream).

:- begin_tests(tests_tp2_lectorCasual).
test('alguien que leyó más de una cosa, y ninguna no mainstream es intensa es lector casual', nondet):-
  lectorCasual(juan).

test('alguien que leyó de todo, incluyendo alguna lectura no mainstream intensa, no es lector casual', fail):-
  lectorCasual(nico).

test('alguien que no leyó algún tipo de material no es lector casual si alguna de sus lecturas es intensa', fail):-
  lectorCasual(daiu).

test('alguien que sólo leyó lecturas mainstream es lector casual', nondet):-
  lectorCasual(ivan).

test('alguien que no leyó nada no es lector casual', fail):-
  lectorCasual(tito).

test('se puede consultar quienes son lectores casuales', set(Persona = [juan, javi, luz, ivan])):-
  lectorCasual(Persona).
:- end_tests(tests_tp2_lectorCasual).

:- begin_tests(tests_tp2_lecturaMasLarga).
test('la lectura más larga, cuando se leyó más de una saga, es la saga con más libros', nondet):-
  lecturaMasLarga(nico, saga(dune,14)).

test('la lectura más larga de una persona que leyó papers y libros, pero no sagas, es la que tiene más páginas', nondet):-
  lecturaMasLarga(javi, libro(wicked, planeta, 420)).

test('la lectura más larga de una persona que sólo leyó haikus y una saga es la saga', nondet):-
  lecturaMasLarga(luz, saga(_,_)).

test('la lectura más larga de una persona que sólo leyó haikus y libros es el libro', nondet):-
  lecturaMasLarga(andy, libro(_,_,_)).

test('la lectura más larga de una persona que sólo leyó haikus y un paper es el paper', nondet):-
  lecturaMasLarga(leo, paper(_,_,_)).

test('se puede consultar cuál es la lectura más larga para una persona', set(Lectura = [paper("No Silver Bullet: Essence and Accidents of Software Engineering", 230, 100)])):-
  lecturaMasLarga(flor, Lectura).

test('se puede consultar para quiénes una lectura es la más larga', set(Persona = [clara, juli])):-
  lecturaMasLarga(Persona, saga(harryPotter,7)).
:- end_tests(tests_tp2_lecturaMasLarga).