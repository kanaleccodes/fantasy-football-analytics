-- Calculate the average points based on home vs away games
-- for each player during the 2025 regular season.
--Order by DESC
SELECT 
  p.player_display_name,
  p.position,
  ROUND(AVG(ps.fantasy_points_ppr),2) AS avg_ppr_points,
  ROUND(AVG(ps.fantasy_points),2 ) AS avg_standard_points,
  ROUND(AVG(CASE WHEN SPLIT(ps.game_id, '_')[SAFE_OFFSET(3)] = ps.team THEN ps.fantasy_points_ppr END), 2) AS home_ppr_points,
  ROUND(AVG(CASE WHEN SPLIT(ps.game_id, '_')[SAFE_OFFSET(3)] = ps.team THEN ps.fantasy_points END), 2) AS home_standard_points,

  -- Away Metrics (Where the split team does NOT match ps.team)
  ROUND(AVG(CASE WHEN SPLIT(ps.game_id, '_')[SAFE_OFFSET(3)] = ps.opponent_team THEN ps.fantasy_points_ppr END), 2) AS away_ppr_points,
  ROUND(AVG(CASE WHEN SPLIT(ps.game_id, '_')[SAFE_OFFSET(3)] = ps.opponent_team THEN ps.fantasy_points END), 2) AS away_standard_points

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
ORDER BY avg_ppr_points DESC