-- Анализ чувствительности средней длительности сессий
-- Проверка влияния сессий длительностью более 24 часов

with sessions as (
    select case
               when u.reg_date >= '2022-11-01'
                    and u.reg_date < '2023-01-01'
               then 'Ноябрь - декабрь 2022'
               else 'Остальные когорты'
           end as cohort
         ,extract(epoch from
             (gs.end_session - gs.start_session)) / 60 as duration_minutes
    from skygame.users as u
         join skygame.game_sessions as gs
             on u.id_user = gs.id_user
    where gs.end_session - gs.start_session > interval '5 minutes'
)

select 
      cohort
     ,count(*) as cnt_sessions
     ,count(*) filter (where duration_minutes > 1440) as long_sessions
     ,round(count(*) filter (where duration_minutes > 1440)
         * 100.0 / count(*), 2) as long_sessions_pct
     ,round(avg(duration_minutes), 2) as avg_minutes
     ,round(avg(duration_minutes) filter
         (where duration_minutes <= 1440), 2) as filtered_avg_minutes
     ,round(percentile_cont(0.5) within group
         (order by duration_minutes)::numeric, 2) as median_minutes
from sessions
group by
     1
order by
     1;