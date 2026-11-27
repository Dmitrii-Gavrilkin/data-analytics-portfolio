-- Оценка полноты данных игровых сессий
-- Количество и доля сессий без времени окончания

select 
      count(*) as total_sessions
     ,count(*) filter (where end_session is null) as invalid_sessions
     ,round(count(*) filter (where end_session is null) * 100.0
         / nullif(count(*), 0), 2) as invalid_pct
from skygame.game_sessions;