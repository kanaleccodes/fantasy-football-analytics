-- Calculate player Summary. This includes Total points, average points standard deviation os points and games played
--For both PPR and standard scoring formats
--creates table to view
-- for each player during the 2025 regular season.
--Order by DESC

CREATE OR REPLACE VIEW
`fantasy-football-514515.nfl_analytics.player_summary` AS

WITH player_summary AS (
    SELECT
      p.player_display_name,
      p.position,
      ROUND(SUM(ps.fantasy_points_ppr),2) as total_ppr_points,
      ROUND(SUM(ps.fantasy_points),2 ) AS total_std_points,
      ROUND(AVG(ps.fantasy_points_ppr),2) AS avg_ppr_points,
      ROUND(AVG(ps.fantasy_points),2 ) AS avg_standard_points,
      COUNT(DISTINCT ps.game_id) AS games_played,
      ROUND(STDDEV(ps.fantasy_points_ppr),2) AS ppr_std_dev,
      ROUND(STDDEV(ps.fantasy_points),2) AS standard_std_dev
    FROM `fantasy-football-514515.nfl_analytics.players` AS p
    INNER JOIN `fantasy-football-514515.nfl_analytics.player_game_stats`AS ps
    ON p.player_id=ps.player_id

    WHERE 
      ps.season_type="REG" AND
      ps.season=2025
    GROUP BY
      p.player_id,
      p.player_display_name,
      p.position
)

SELECT *
FROM player_summary
ORDER BY total_ppr_points DESC