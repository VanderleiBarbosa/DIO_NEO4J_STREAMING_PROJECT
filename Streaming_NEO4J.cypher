CREATE CONSTRAINT person_id_unique
FOR (p:Person)
REQUIRE p.id IS UNIQUE;

CREATE CONSTRAINT movie_id_unique
FOR (m:Movie)
REQUIRE m.id IS UNIQUE;

CREATE CONSTRAINT serie_id_unique
FOR (s:Serie)
REQUIRE s.id IS UNIQUE;

CREATE CONSTRAINT genre_name_unique
FOR (g:Genre)
REQUIRE g.name IS UNIQUE;

MERGE (p:Person:User {id: 1})
SET 
	p.name = "Gustavo Oliver",
	p.birthYear = 1998;

MERGE (p:Person:User {id: 2})
SET
	p.name = "Beatriz Santos",
	p.birthYear = 2000;

MERGE (p:Person:User {id: 3})
SET 
	p.name = "Marcos André",
	p.birthYear = 2005;

MERGE (p:Person:User {id: 4})
SET 
	p.name = "Rubens Brach",
	p.birthYear = 1988;

MERGE (p:Person:User {id: 5})
SET 
	p.name = "Amanda Brach",
	p.birthYear = 1999;

MERGE (p:Person:User {id: 6})
SET 
	p.name = "Melissa Takui",
	p.birthYear = 2008;

MERGE (p:Person:User {id: 7})
SET 
	p.name = "André Luiz",
	p.birthYear = 1990;

MERGE (p:Person:User {id: 8})
SET 
	p.name = "Andressa Lopes",
	p.birthYear = 1993;

MERGE (p:Person:User {id: 9})
SET 
	p.name = "Matheus Frota",
 	p.birthYear = 2001;

MERGE (p:Person:User {id: 10})
SET 
	p.name = "Yara Lopes",
 	p.birthYear = 1997;

MERGE (p:Person:Actor {id: 11})
SET 
	p.name = "Keanu Reeves",
 	p.birthYear = 1964;

MERGE (p:Person:Actor {id: 12})
SET 
	p.name = "Scarlett Johansson",
 	p.birthYear = 1984;

MERGE (p:Person:Actor {id: 13})
SET 
	p.name = "Morgan Freeman",
 	p.birthYear = 1937;

MERGE (p:Person:Actor {id: 14})
SET 
	p.name = "Natalie Portman",
 	p.birthYear = 1981 ;

MERGE (p:Person:Actor {id: 15})
SET 
	p.name = "Tom Hanks",
 	p.birthYear = 1956 ;

MERGE (p:Person:Actor {id: 16})
SET 
	p.name = "Robert Downey Jr.",
 	p.birthYear = 1965 ;

MERGE (p:Person:Actor {id: 17})
SET 
	p.name = "Meryl Streep",
 	p.birthYear = 1949 ;

MERGE (p:Person:Actor {id: 18})
SET 
	p.name = "Denzel Washington",
 	p.birthYear = 1954 ;

MERGE (p:Person:Actor {id: 19})
SET 
	p.name = "Christian Bale",
 	p.birthYear = 1974 ;

MERGE (p:Person:Actor {id: 20})
SET 
	p.name = "Leonardo DiCaprio",
 	p.birthYear = 1974;

MERGE (g:Genre {name: "Ação"});

MERGE (g:Genre {name: "Drama"});

MERGE (g:Genre {name: "Comédia"});

MERGE (g:Genre {name: "Ficção Científica"});

MERGE (g:Genre {name: "Crime"});

MERGE(m:Movie {id:1})
SET 
	m.name = "Matrix",
 	m.year = 1999;

MERGE(m:Movie {id:2})
SET 
	m.name = "John Wick",
 	m.year = 2014;

MERGE(m:Movie {id:3})
SET 
	m.name = "O Lobo de Wall Street",
 	m.year = 2013;

MERGE(m:Movie {id:4})
SET 
	m.name = "Vingadores",
 	m.year = 2012;

MERGE(m:Movie {id:5})
SET 
	m.name = "Homem de Ferro",
 	m.year = 2008;

MERGE(m:Movie {id:6})
SET 
	m.name = "Forrest Gump",
 	m.year = 1994 ;

MERGE(m:Movie {id:7})
SET 
	m.name = "O Cavaleiro das Trevas",
 	m.year = 2008;

MERGE(m:Movie {id:8})
SET 
	m.name = "Cisne Negro",
 	m.year = 2010;

MERGE(m:Movie {id:9})
SET 
	m.name = "Um Sonho de Liberdade",
 	m.year = 1994;

MERGE(m:Movie {id:10})
SET 
	m.name = "Dia de Treinamento",
 	m.year = 2001 ;

MERGE(s:Serie {id:1})
SET
	s.name = "Band of Brothers",
	s.year = 2001 ;

MERGE(s:Serie {id:2})
SET
	s.name = "Big Little Lies",
	s.year = 2017 ;

MERGE(p:Person:Director {id:21})
SET
	p.name = "Lana Wachowski",
	p.birthYear = 1965 ;

MERGE(p:Person:Director {id:22})
SET
	p.name = "Chad Stahelski",
	p.birthYear = 1968 ;

MERGE(p:Person:Director {id:23})
SET
	p.name = "Christopher Nolan",
	p.birthYear = 1970 ;


MERGE(p:Person:Director {id:24})
SET
	p.name = "Joss Whedon",
	p.birthYear = 1964 ;


MERGE(p:Person:Director {id:25})
SET
	p.name = "Jon Favreaun",
	p.birthYear = 1966 ;


MERGE(p:Person:Director {id:26})
SET
	p.name = "Robert Zemeckis",
	p.birthYear = 1952 ;


MERGE(p:Person:Director {id:27})
SET
	p.name = "Darren Aronofsky",
	p.birthYear = 1969 ;


MERGE(p:Person:Director {id:28})
SET
	p.name = "Frank Darabont",
	p.birthYear = 1959 ;


MERGE(p:Person:Director {id:29})
SET
	p.name = "Martin Scorsese",
	p.birthYear = 1942 ;


MERGE(p:Person:Director {id:30})
SET
	p.name = "Antoine Fuqua",
	p.birthYear = 1966 ;

MERGE(p:Person:Director {id:31})
SET
	p.name = 'Jean-Marc Vallée',
 	p.birthYear = 1963;

MERGE(p:Person:Director {id:32})
SET
	p.name = 'Andrea Arnold',
 	p.birthYear = 1961;


MATCH (m:Movie {id: 1}), (p:Person {id: 21})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 2}), (p:Person {id: 22})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 3}), (p:Person {id: 29})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 4}), (p:Person {id: 24})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 5}), (p:Person {id: 25})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 6}), (p:Person {id: 26})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 7}), (p:Person {id: 23})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 8}), (p:Person {id: 27})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 9}), (p:Person {id: 28})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 10}), (p:Person {id: 30})
MERGE (p)-[:DIRECTED]->(m);

MATCH (m:Movie {id: 1}), (p:Person {id: 11})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 2}), (p:Person {id: 11})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 3}), (p:Person {id: 20})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 4}), (p:Person {id: 12})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 4}), (p:Person {id: 16})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 5}), (p:Person {id: 16})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 6}), (p:Person {id: 15})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 7}), (p:Person {id: 19})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 8}), (p:Person {id: 14})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 9}), (p:Person {id: 13})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (m:Movie {id: 10}), (p:Person {id: 18})
MERGE (p)-[:ACTED_IN]->(m);

MATCH (s:Serie {id: 1}), (p:Person {id: 15})
MERGE (p)-[:ACTED_IN]->(s);

MATCH (s:Serie {id: 2}), (p:Person {id: 17})
MERGE (p)-[:ACTED_IN]->(s);

MATCH (s:Serie {id: 1}), (p:Person {id: 15})
MERGE (p)-[:DIRECTED]->(s);

MATCH (s:Serie {id: 2}), (p:Person {id: 31})
MERGE (p)-[:DIRECTED]->(s);

MATCH (s:Serie {id: 2}), (p:Person {id: 32})
MERGE (p)-[:DIRECTED]->(s);

MATCH (m:Movie {id: 1}), (g:Genre)
WHERE g.name IN ['Ação', 'Ficção Científica']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 2}), (g:Genre)
WHERE g.name IN ['Ação', 'Crime']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 3}), (g:Genre)
WHERE g.name IN ['Drama', 'Crime', 'Comédia']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 4}), (g:Genre)
WHERE g.name IN ['Ação']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 5}), (g:Genre)
WHERE g.name IN ['Ação']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 6}), (g:Genre)
WHERE g.name IN ['Drama', 'Comédia']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 7}), (g:Genre)
WHERE g.name IN ['Ação', 'Crime']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 8}), (g:Genre)
WHERE g.name IN ['Drama']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 9}), (g:Genre)
WHERE g.name IN ['Drama', 'Crime']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (m:Movie {id: 10}), (g:Genre)
WHERE g.name IN ['Crime', 'Drama']
MERGE (m)-[:IN_GENRE]->(g);

MATCH (s:Serie {id: 1}), (g:Genre)
WHERE g.name IN ['Ação', 'Drama']
MERGE (s)-[:IN_GENRE]->(g);

MATCH (s:Serie {id: 2}), (g:Genre)
WHERE g.name IN ['Drama']
MERGE (s)-[:IN_GENRE]->(g);


MATCH (u:Person:User {id: 1}), (m:Movie {id: 1})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 1}), (s:Serie {id: 1})
MERGE (u)-[:WATCHED {rating: 4}]->(s);
MATCH (u:Person:User {id: 1}), (m:Movie {id: 2})
MERGE (u)-[:WATCHED {rating: 1}]->(m);
MATCH (u:Person:User {id: 1}), (s:Serie {id: 2})
MERGE (u)-[:WATCHED {rating: 3}]->(s);


MATCH (u:Person:User {id: 2}), (m:Movie {id: 2})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 2}), (m:Movie {id: 6})
MERGE (u)-[:WATCHED {rating: 4}]->(m);
MATCH (u:Person:User {id: 2}), (m:Movie {id: 3})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 2}), (m:Movie {id: 1})
MERGE (u)-[:WATCHED {rating: 1}]->(m);


MATCH (u:Person:User {id: 3}), (m:Movie {id: 3})
MERGE (u)-[:WATCHED {rating: 4}]->(m);
MATCH (u:Person:User {id: 3}), (s:Serie {id: 2})
MERGE (u)-[:WATCHED {rating: 5}]->(s);
MATCH (u:Person:User {id: 3}), (m:Movie {id: 9})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 3}), (s:Serie {id: 1})
MERGE (u)-[:WATCHED {rating: 5}]->(s);


MATCH (u:Person:User {id: 4}), (m:Movie {id: 4})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 4}), (m:Movie {id: 5})
MERGE (u)-[:WATCHED {rating: 4}]->(m);


MATCH (u:Person:User {id: 5}), (m:Movie {id: 7})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 5}), (m:Movie {id: 9})
MERGE (u)-[:WATCHED {rating: 5}]->(m);


MATCH (u:Person:User {id: 6}), (m:Movie {id: 8})
MERGE (u)-[:WATCHED {rating: 4}]->(m);
MATCH (u:Person:User {id: 6}), (s:Serie {id: 1})
MERGE (u)-[:WATCHED {rating: 5}]->(s);


MATCH (u:Person:User {id: 7}), (m:Movie {id: 10})
MERGE (u)-[:WATCHED {rating: 4}]->(m);
MATCH (u:Person:User {id: 7}), (m:Movie {id: 1})
MERGE (u)-[:WATCHED {rating: 5}]->(m);


MATCH (u:Person:User {id: 8}), (m:Movie {id: 6})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 8}), (m:Movie {id: 3})
MERGE (u)-[:WATCHED {rating: 4}]->(m);


MATCH (u:Person:User {id: 9}), (m:Movie {id: 2})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 9}), (s:Serie {id: 2})
MERGE (u)-[:WATCHED {rating: 4}]->(s);


MATCH (u:Person:User {id: 10}), (m:Movie {id: 4})
MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:Person:User {id: 10}), (m:Movie {id: 7})
MERGE (u)-[:WATCHED {rating: 4}]->(m);




















