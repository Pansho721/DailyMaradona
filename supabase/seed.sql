-- Seed data for local development
-- Run: supabase db seed  (or apply via Studio)

insert into public.questions (question_text, options, correct_option, category, difficulty, scheduled_date)
values
  (
    '¿En qué año ganó Argentina su primer Copa del Mundo?',
    array['1970', '1978', '1982', '1986'],
    '1978',
    'Historia',
    'Easy',
    current_date
  ),
  (
    '¿Cuántos goles marcó Miroslav Klose en Copas del Mundo?',
    array['14', '15', '16', '17'],
    '16',
    'Records',
    'Medium',
    current_date + 1
  ),
  (
    '¿Qué selección ganó la Copa del Mundo de 2010?',
    array['Brasil', 'Alemania', 'España', 'Países Bajos'],
    'España',
    'Historia',
    'Easy',
    current_date + 2
  ),
  (
    '¿Quién anotó el "Gol del Siglo" en el Mundial de 1986?',
    array['Pelé', 'Zidane', 'Maradona', 'Ronaldo'],
    'Maradona',
    'Leyendas',
    'Easy',
    current_date + 3
  ),
  (
    '¿En qué estadio se jugó la final del Mundial 2022?',
    array['Al Bayt Stadium', 'Khalifa Stadium', 'Education City Stadium', 'Lusail Stadium'],
    'Lusail Stadium',
    'Mundial 2022',
    'Medium',
    current_date + 4
  ),
  (
    '¿Cuántos Mundiales ganó Brasil en total?',
    array['3', '4', '5', '6'],
    '5',
    'Historia',
    'Easy',
    current_date + 5
  ),
  (
    '¿Qué jugador fue nombrado Balón de Oro en el Mundial 2022?',
    array['Kylian Mbappé', 'Luka Modric', 'Lionel Messi', 'Antoine Griezmann'],
    'Lionel Messi',
    'Mundial 2022',
    'Easy',
    current_date + 6
  );
