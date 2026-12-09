-- Calculate weekly performance metrics,stats and rolling 3 game scoring averages
-- for each player during the 2025 regular season.
--Order by DESC

SELECT 
  p.player_id,
  p.player_display_name,
  p.position,
  ps.week,
  ps.team,
  ps.opponent_team,
  ROUND(ps.fantasy_points_ppr,2) as points_ppr,
  ROUND(ps.fantasy_points,2) as points_standard,
  ROUND(AVG(fantasy_points_ppr) OVER (
    PARTITION BY p.player_id
    ORDER BY ps.week
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
), 2) AS last_3week_avg_ppr,
ROUND(AVG(fantasy_points) OVER (
    PARTITION BY p.player_id
    ORDER BY ps.week
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
), 2) AS last_3week_avg
FROM
  `fantasy-football-514515.nfl_analytics.players` AS p
  INNER JOIN `fantasy-football-514515.nfl_analytics.player_game_stats`AS PS
  ON p.player_id=ps.player_id

WHERE 
  ps.season_type="REG" AND
  ps.season=2025 and
  p.player_display_name= "Aaron Rodgers"
ORDER BY p.player_id,ps.week 