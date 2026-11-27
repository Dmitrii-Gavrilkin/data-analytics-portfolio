-- Проверка уникальности идентификаторов пользователей
-- Результат: дубликаты не обнаружены

select 
      id_user
     ,count(*) as cnt
from skygame.users
group by
     1
having count(*) > 1;


-- Проверка отрицательной длительности игровых сессий
-- Результат: 0 некорректных записей

select 
    count(*) as invalid_duration
from skygame.game_sessions
where end_session < start_session;