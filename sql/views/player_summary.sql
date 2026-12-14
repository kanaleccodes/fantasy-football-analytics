-- Player Summary
-- Purpose: Create a season-level summary containing one row per player
-- for the 2025 regular season.
-- Includes total and average PPR and standard fantasy points,
-- games played, and population standard deviations for both scoring formats.
-- Calculates overall and positional rankings for PPR and standard scoring.
-- Uses player_id to uniquely identify players.
-- Intended as the primary data source for season rankings,
-- player consistency, and boom-or-bust analysis in Tableau.

CREATE OR REPLACE VIEW
`fantasy-football-514515.nfl_analytics.player_summary` AS

WITH player_summary AS (
    SELECT
      p.player_id,
      p.player_display_name,
      p.position,
      ROUND(SUM(ps.fantasy_points_ppr), 2) AS total_ppr_points,
      ROUND(SUM(ps.fantasy_points), 2) AS total_std_points,
      ROUND(AVG(ps.fantasy_points_ppr), 2) AS avg_ppr_points,
      ROUND(AVG(ps.fantasy_points), 2) AS avg_standard_points,
      COUNT(DISTINCT ps.game_id) AS games_played,
      ROUND(STDDEV_POP(ps.fantasy_points_ppr), 2) AS ppr_std_dev,
      ROUND(STDDEV_POP(ps.fantasy_points), 2) AS standard_std_dev

    FROM
      `fantasy-football-514515.nfl_analytics.players` AS p

    INNER JOIN
      `fantasy-football-514515.nfl_analytics.player_game_stats` AS ps
      ON p.player_id = ps.player_id

    WHERE
      ps.season_type = "REG"
      AND ps.season = 2025

    GROUP BY
      p.player_id,
      p.player_display_name,
      p.position
),

ranked_players AS (
    SELECT
      *,

      RANK() OVER (
        ORDER BY total_ppr_points DESC
      ) AS overall_rank_ppr,

      RANK() OVER (
        ORDER BY total_std_points DESC
      ) AS overall_rank_standard,

      RANK() OVER (
        PARTITION BY position
        ORDER BY total_ppr_points DESC
      ) AS position_rank_ppr,

      RANK() OVER (
        PARTITION BY position
        ORDER BY total_std_points DESC
      ) AS position_rank_standard

    FROM player_summary
)

SELECT *
FROM ranked_players
ORDER BY total_ppr_points DESC;