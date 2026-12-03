-- Calculate total standard and PPR fantasy points
-- for each player during the 2025 regular season.
--Order by DESC

SELECT 
  p.player_display_name,
  p.position,
  ROUND(SUM(ps.fantasy_points_ppr),2) AS total_ppr_points,
  ROUND(SUM(ps.fantasy_points),2 ) AS total_std_points
FROM
  `fantasy-football-514515.nfl_analytics.players` AS p
  INNER JOIN `fantasy-football-514515.nfl_analytics.player_game_stats`AS PS
  ON p.player_id=ps.player_id

WHERE 
  ps.season_type="REG" AND
  ps.season=2025
GROUP BY
  p.player_id,
  p.player_display_name,
  p.position
ORDER BY total_ppr_points DESC