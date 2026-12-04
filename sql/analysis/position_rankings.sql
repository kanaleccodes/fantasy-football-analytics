-- Calculate the positional rankings based on total points
-- for each player during the 2025 regular season.
--Order by DESC

Select 
  player_display_name,
  position,
  total_ppr_points,
  total_std_points,
  RANK() OVER (
          PARTITION BY position
          ORDER BY total_ppr_points DESC
      ) AS position_rank_ppr,
    RANK() OVER (
          PARTITION BY position
          ORDER BY total_std_points DESC
      ) AS position_rank_std
FROM `fantasy-football-514515.nfl_analytics.player_summary`
ORDER BY total_ppr_points DESC