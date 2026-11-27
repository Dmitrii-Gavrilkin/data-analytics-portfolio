-- Оценка альтернативной стратегии привлечения пользователей
-- Учитываем только сессии длительностью более 5 минут

select case
           when u.reg_date >= '2022-11-01'
                and u.reg_date < '2023-01-01'
           then 'Ноябрь - декабрь 2022'
           else 'Остальные когорты'
       end as cohort
     ,count(distinct u.id_user) as total_users
     ,count(distinct gs.id_user) as active_users
     ,count(gs.id_user) as cnt_sessions
     ,round(avg(extract(epoch from
         (gs.end_session - gs.start_session)) / 60)::numeric, 2) as avg_minutes
from skygame.users as u
     left join skygame.game_sessions as gs
         on u.id_user = gs.id_user
         and gs.end_session - gs.start_session > interval '5 minutes'
group by
     1
order by
     1;