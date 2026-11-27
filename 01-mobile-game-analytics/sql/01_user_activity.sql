-- Анализ активности пользователей
-- Расчёт DAU, WAU, MAU и Stickiness

with dau as (
    select 
          date_trunc('day', start_session) as day_session
         ,count(distinct id_user) as dau
    from skygame.game_sessions
    group by
         1
),

wau as (
    select 
          date_trunc('week', start_session) as week_session
         ,count(distinct id_user) as wau
    from skygame.game_sessions
    group by
         1
),

mau as (
    select 
          date_trunc('month', start_session) as month_session
         ,count(distinct id_user) as mau
    from skygame.game_sessions
    group by
         1
)

select 
      d.day_session::date as report_date
     ,d.dau
     ,w.wau
     ,m.mau
     ,round(d.dau * 100.0 / nullif(w.wau, 0), 2) as sfw
     ,round(d.dau * 100.0 / nullif(m.mau, 0), 2) as sfm
from dau as d
     left join wau as w
         on date_trunc('week', d.day_session) = w.week_session
     left join mau as m
         on date_trunc('month', d.day_session) = m.month_session
order by
     1;