-- Batch 02 — questions for current_date + 7 through current_date + 30
-- Run: supabase db seed  (or apply via Studio)

insert into public.questions (question_text, options, correct_option, category, difficulty, scheduled_date)
values
  (
    '¿En qué ciudad se celebró la final del Mundial 2014?',
    array['São Paulo', 'Río de Janeiro', 'Brasilia', 'Belo Horizonte'],
    'Río de Janeiro',
    'Historia',
    'Medium',
    current_date + 7
  ),
  (
    '¿Cuántos goles marcó Ronaldo (el fenómeno) en el Mundial 2002?',
    array['6', '7', '8', '9'],
    '8',
    'Records',
    'Hard',
    current_date + 8
  ),
  (
    '¿Qué país organizó el primer Mundial de fútbol en 1930?',
    array['Brasil', 'Argentina', 'Uruguay', 'Italia'],
    'Uruguay',
    'Historia',
    'Medium',
    current_date + 9
  ),
  (
    '¿Quién ganó el trofeo de Bota de Oro en el Mundial 2018?',
    array['Cristiano Ronaldo', 'Harry Kane', 'Kylian Mbappé', 'Romelu Lukaku'],
    'Harry Kane',
    'Records',
    'Medium',
    current_date + 10
  ),
  (
    '¿Cuántos jugadores forman un equipo de fútbol en el campo?',
    array['9', '10', '11', '12'],
    '11',
    'General',
    'Easy',
    current_date + 11
  ),
  (
    '¿Qué selección ganó la Eurocopa 2020 (jugada en 2021)?',
    array['Francia', 'España', 'Italia', 'Inglaterra'],
    'Italia',
    'Historia',
    'Medium',
    current_date + 12
  ),
  (
    '¿En qué año debutó Lionel Messi con la selección argentina?',
    array['2003', '2004', '2005', '2006'],
    '2005',
    'Leyendas',
    'Hard',
    current_date + 13
  ),
  (
    '¿Cuántos goles marcó Pelé a lo largo de su carrera profesional?',
    array['1000', '1081', '1283', '1500'],
    '1281',
    'Leyendas',
    'Hard',
    current_date + 14
  ),
  (
    '¿Qué país ganó la Copa del Mundo de 2006?',
    array['Francia', 'Brasil', 'Italia', 'Alemania'],
    'Italia',
    'Historia',
    'Easy',
    current_date + 15
  ),
  (
    '¿Cuántos Mundiales ganó Alemania en total?',
    array['3', '4', '5', '6'],
    '4',
    'Historia',
    'Medium',
    current_date + 16
  ),
  (
    '¿Quién fue el máximo goleador del Mundial de Francia 1998?',
    array['Ronaldo', 'Davor Šuker', 'Zinedine Zidane', 'Gabriel Batistuta'],
    'Davor Šuker',
    'Records',
    'Hard',
    current_date + 17
  ),
  (
    '¿En qué posición juega típicamente un portero?',
    array['Defensa', 'Centrocampista', 'Delantero', 'Portero'],
    'Portero',
    'General',
    'Easy',
    current_date + 18
  ),
  (
    '¿Qué selección ha ganado más Copas del Mundo?',
    array['Alemania', 'Italia', 'Argentina', 'Brasil'],
    'Brasil',
    'Historia',
    'Easy',
    current_date + 19
  ),
  (
    '¿En qué año se celebró el primer Mundial en suelo africano?',
    array['2006', '2010', '2014', '2018'],
    '2010',
    'Historia',
    'Easy',
    current_date + 20
  ),
  (
    '¿Cuántos minutos dura un partido de fútbol reglamentario?',
    array['80', '85', '90', '95'],
    '90',
    'General',
    'Easy',
    current_date + 21
  ),
  (
    '¿Quién marcó el gol de la "Mano de Dios" en 1986?',
    array['Pelé', 'Zidane', 'Maradona', 'Ronaldo'],
    'Maradona',
    'Leyendas',
    'Easy',
    current_date + 22
  ),
  (
    '¿Qué equipo ganó la Liga de Campeones más veces en la historia?',
    array['FC Barcelona', 'Bayern de Múnich', 'Real Madrid', 'AC Milan'],
    'Real Madrid',
    'Clubes',
    'Medium',
    current_date + 23
  ),
  (
    '¿Cuántos Balones de Oro ha ganado Lionel Messi?',
    array['6', '7', '8', '9'],
    '8',
    'Leyendas',
    'Medium',
    current_date + 24
  ),
  (
    '¿En qué año Argentina ganó su segundo Mundial?',
    array['1982', '1986', '1990', '1994'],
    '1986',
    'Historia',
    'Easy',
    current_date + 25
  ),
  (
    '¿Qué árbitro debe usar para señalar una falta grave dentro del área?',
    array['Tarjeta amarilla', 'Tarjeta roja', 'Penalti', 'Falta directa'],
    'Penalti',
    'General',
    'Medium',
    current_date + 26
  ),
  (
    '¿Cuál es el torneo de fútbol de clubes más importante de Europa?',
    array['Copa de la UEFA', 'Liga Europa', 'Liga de Campeones', 'Supercopa de Europa'],
    'Liga de Campeones',
    'Clubes',
    'Easy',
    current_date + 27
  ),
  (
    '¿Qué jugador es conocido como "CR7"?',
    array['Carlos Roa', 'Cristiano Ronaldo', 'Carlos Ruiz', 'César Rodríguez'],
    'Cristiano Ronaldo',
    'Leyendas',
    'Easy',
    current_date + 28
  ),
  (
    '¿Cuántos equipos participan en la fase de grupos del Mundial?',
    array['24', '28', '32', '36'],
    '32',
    'General',
    'Medium',
    current_date + 29
  ),
  (
    '¿En qué país nació Diego Maradona?',
    array['Uruguay', 'Brasil', 'Argentina', 'Paraguay'],
    'Argentina',
    'Leyendas',
    'Easy',
    current_date + 30
  );
