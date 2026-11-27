-- Анализ качества данных по платформам
-- Доля проблемных сессий внутри каждой платформы
-- Распределение всех проблемных сессий по платформам

with device_stats as (
    select 
          coalesce(u.dev_type, 'unknown') as device_type
         ,count(*) as total_sessions
         ,count(*) filter (where gs.end_session is null) as invalid_sessions
    from skygame.game_sessions as gs
         left join skygame.users as u
             on gs.id_user = u.id_user
    group by
         1
)

select 
      device_type
     ,total_sessions
     ,invalid_sessions
     ,round(invalid_sessions * 100.0
         / nullif(total_sessions, 0), 2) as invalid_pct
     ,round(invalid_sessions * 100.0
         / nullif(sum(invalid_sessions) over (), 0), 2) as invalid_share
from device_stats
order by
     invalid_pct desc;