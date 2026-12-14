-- Player Game Log
-- Purpose: Generate a weekly game log for every player who appeared
-- during the 2025 regular season.
-- Includes weeks 1-18, player name, position, team, opponent,
-- PPR and standard fantasy points, and weekly positional rankings
-- for both scoring formats.
-- Players are retained for every week, including weeks without
-- a recorded game, where game statistics and rankings remain NULL.
-- Intended for weekly player analysis and game log visualizations
-- in the Tableau dashboard.

WITH weeks AS (
  SELECT week
  FROM UNNEST(GENERATE_ARRAY(1, 18)) AS week
),

season_players AS (
  SELECT DISTINCT
    p.player_id,
    p.player_display_name,
    p.position
  FROM
    `fantasy-football-514515.nfl_analytics.players` AS p
  INNER JOIN
    `fantasy-football-514515.nfl_analytics.player_game_stats` AS ps
    ON p.player_id = ps.player_id
  WHERE
    ps.season_type = "REG"
    AND ps.season = 2025
),

player_weeks AS (
  SELECT
    p.player_id,
    p.player_display_name,
    p.position,
    w.week
  FROM season_players AS p
  CROSS JOIN weeks AS w
),

game_log_base AS (
  SELECT
    pw.player_id,
    pw.player_display_name,
    pw.position,
    pw.week,
    ps.team,
    ps.opponent_team,
    ROUND(ps.fantasy_points_ppr, 2) AS points_ppr,
    ROUND(ps.fantasy_points, 2) AS points_standard,
    ps.player_id AS game_player_id
  FROM player_weeks AS pw
  LEFT JOIN
    `fantasy-football-514515.nfl_analytics.player_game_stats` AS ps
    ON pw.player_id = ps.player_id
    AND pw.week = ps.week
    AND ps.season_type = "REG"
    AND ps.season = 2025
)

SELECT
  player_id,
  player_display_name,
  position,
  week,
  team,
  opponent_team,
  points_ppr,
  points_standard,

  CASE
    WHEN game_player_id IS NOT NULL THEN
      RANK() OVER (
        PARTITION BY position, week
        ORDER BY points_ppr DESC
      )
  END AS weekly_position_rank_ppr,

  CASE
    WHEN game_player_id IS NOT NULL THEN
      RANK() OVER (
        PARTITION BY position, week
        ORDER BY points_standard DESC
      )
  END AS weekly_position_rank_standard

FROM game_log_base

ORDER BY week, position, weekly_position_rank_ppr;