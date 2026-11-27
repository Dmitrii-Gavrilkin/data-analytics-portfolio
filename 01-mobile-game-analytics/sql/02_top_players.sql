-- Топ-25 игроков по суммарному времени в игре
-- Пользователи, зарегистрированные в 2022 году

select 
      gs.id_user
     ,round(sum(extract(epoch from
         (gs.end_session - gs.start_session)) / 60), 2) as total_minutes
from skygame.game_sessions as gs
     join skygame.users as su
         on gs.id_user = su.id_user
where gs.end_session is not null
     and su.reg_date >= '2022-01-01'
     and su.reg_date < '2023-01-01'
group by
     gs.id_user
order by
     total_minutes desc
limit 25;