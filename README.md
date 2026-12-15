# Fantasy Football Analytics

An interactive fantasy football analytics project built with Python, Google BigQuery, SQL, and Tableau. The project collects NFL player statistics, processes and analyzes player performance, and presents the results through interactive dashboards.

## Live Dashboard

Explore the interactive dashboards on Tableau Public:

[View Fantasy Football Analytics](https://public.tableau.com/app/profile/jack.kanalec/viz/fantasyfootball_17969265101640/FantasyFootballAnalytics)

Use the button in bottom right corner to switch dashboards.

## Project Overview

This project analyzes NFL player performance throughout the regular season, focusing on fantasy football production, weekly performance, consistency, and volatility.

Python and nflreadpy retrieve NFL player statistics. Pandas processes the data, which is stored in Google BigQuery. SQL queries and views generate the metrics used in the Tableau dashboards.


## Technologies Used

- Python
- pandas
- nflreadpy
- Google BigQuery
- SQL
- Tableau Public
- Git and GitHub

## Dashboard Features

### 1. Fantasy Football

Provides a league-wide view of fantasy football performance.

- Seasonal player rankings
- Weekly player rankings
- Player volatility analysis
- PPR and Standard scoring selection
- Interactive filters for comparing player performance

The volatility analysis compares players using average fantasy points and coefficient of variation to identify consistent producers and boom-or-bust players.

### 2. Player Analysis

Provides a detailed look at individual player performance throughout the season.

- Individual player game logs
- Weekly fantasy point production# Fantasy Football Analytics

An interactive fantasy football analytics project built with Python, Google BigQuery, SQL, and Tableau. The project collects NFL player statistics, processes and analyzes player performance, and presents the results through interactive dashboards.

## Project Overview

This project analyzes NFL player performance throughout the regular season, focusing on fantasy football production, weekly performance, consistency, and volatility.

Python and nflreadpy retrieve NFL player statistics. Pandas processes the data, which is stored in Google BigQuery. SQL queries and views generate the metrics used in the Tableau dashboards.

## Technologies Used

- Python
- pandas
- nflreadpy
- Google BigQuery
- SQL
- Tableau Public
- Git and GitHub

## Dashboard Features

### 1. League Overview

Provides a league-wide view of fantasy football performance.

- Seasonal player rankings
- Weekly player rankings
- Player volatility analysis
- PPR and Standard scoring selection
- Interactive filters for comparing player performance

The volatility analysis compares players using average fantasy points and coefficient of variation to identify consistent producers and boom-or-bust players.

### 2. Player Analysis

Provides a detailed look at individual player performance throughout the season.

- Individual player game logs
- Weekly fantasy point production
- Weekly positional rankings
- Player consistency analysis
- PPR and Standard scoring selection
- Interactive player selection

This dashboard helps evaluate how consistently a player produces fantasy points throughout the season.

## Data Pipeline

1. Python retrieves NFL player statistics using nflreadpy.
2. Pandas processes the raw statistics.
3. Processed data is uploaded to Google BigQuery.
4. SQL views and queries calculate player summaries, rankings, weekly performance, and game logs.
5. Query results are exported for use in Tableau Public.

## Project Structure

```text
fantasty_football_analytics/
├── data/
├── sql/
│   ├── views/
│   │   └── player_summary.sql
│   └── analysis/
│       ├── game_log.sql
│       ├── home_away_performance.sql
│       └── weekly_performance.sql
├── tableau/
│   └── fantasy_football_dashboards.twbx
├── main.py
├── .gitignore
└── README.md
```

## Current Project Status

- NFL player statistics retrieval through Python
- Data processing with pandas
- BigQuery data storage
- SQL views and analysis queries
- Season-level player summaries and rankings
- Weekly player performance and game logs
- Two interactive Tableau dashboards

## Future Improvements

- Automate incremental data updates to BigQuery.
- Connect BigQuery outputs to Google Sheets as a data bridge for Tableau Public.
- Reduce manual CSV exports and improve dashboard refresh automation.
- Expand player performance analysis and visualization features.

## Repository

[GitHub – Fantasy Football Analytics](https://github.com/kanaleccodes/fantasy-foo
- Weekly positional rankings
- Player consistency analysis
- PPR and Standard scoring selection
- Interactive player selection

This dashboard helps evaluate how consistently a player produces fantasy points throughout the season.

## Data Pipeline

1. Python retrieves NFL player statistics using nflreadpy.
2. Pandas processes the raw statistics.
3. Processed data is uploaded to Google BigQuery.
4. SQL views and queries calculate player summaries, rankings, weekly performance, and game logs.
5. Query results are exported for use in Tableau Public.

## Project Structure

```text
fantasty_football_analytics/
├── data/
├── sql/
│   ├── views/
│   │   └── player_summary.sql
│   └── analysis/
│       ├── game_log.sql
│       ├── home_away_performance.sql
│       └── weekly_performance.sql
├── tableau/
│   └── fantasy_football_dashboards.twbx
├── main.py
├── .gitignore
└── README.md
```

## Current Project Status

- NFL player statistics retrieval through Python
- Data processing with pandas
- BigQuery data storage
- SQL views and analysis queries
- Season-level player summaries and rankings
- Weekly player performance and game logs
- Two interactive Tableau dashboards

## Future Improvements

- Automate incremental data updates to BigQuery.
- Connect BigQuery outputs to Google Sheets as a data bridge for Tableau Public.
- Reduce manual CSV exports and improve dashboard refresh automation.
- Expand player performance analysis and visualization features.

## Repository

[GitHub – Fantasy Football Analytics](https://github.com/kanaleccodes/fantasy-foo