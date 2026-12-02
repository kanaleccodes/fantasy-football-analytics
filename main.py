

# ==========================
# 1. IMPORTS
# ==========================
import pandas as pd
import nflreadpy as nfl

# ==========================
# 2. DATA RETRIEVAL
# ==========================
player_stats = nfl.load_player_stats([2025])
df=player_stats.to_pandas()
pd.set_option("display.max_columns", None)
#print(df.columns.to_list())

# ==========================
# 3. DATA CLEANING
# ==========================
fantasy_data=df[
    (df["position"] == "QB") | 
    (df["position"] == "RB") | 
    (df["position"] == "WR") | 
    (df["position"] == "TE")]

fantasy_data = fantasy_data[[
    "player_id",
    "player_display_name",
    "position",
    "game_id", 
    "season",
    "week",
    "season_type",
    "team",
    "opponent_team",
    "completions",
    "attempts",
    "passing_yards",
    "passing_tds",
    "passing_interceptions",
    "carries",
    "rushing_yards",
    "rushing_tds",
    "targets",
    "receptions",
    "receiving_yards",
    "receiving_tds",
    "fantasy_points",
    "fantasy_points_ppr"
]]

# ==========================
# 4. PLAYER METRICS
# ==========================

highest_scorer_single_game=fantasy_data.sort_values("fantasy_points",ascending=False)
print(highest_scorer_single_game[["player_display_name","position","fantasy_points"]].head(10))

#highest total point scorer
highest_total_points=fantasy_data.groupby(["player_id","player_display_name", "position"])["fantasy_points"].sum().reset_index().sort_values("fantasy_points",ascending=False).head(5)
print(highest_total_points)

#Highest rb scorer regular season
highest_point_rb=fantasy_data[(fantasy_data["position"]=="RB") & (fantasy_data["season_type"]=="REG")]
highest_point_rb = highest_point_rb.groupby(["player_id","player_display_name", "position"])["fantasy_points"].sum().reset_index().sort_values("fantasy_points",ascending=False).head(10)
print(highest_point_rb)

#Highest wr scorer regular season
highest_point_wr=fantasy_data[(fantasy_data["position"]=="WR") & (fantasy_data["season_type"]=="REG")]
highest_point_wr= highest_point_wr.groupby(["player_id","player_display_name", "position"])["fantasy_points"].sum().reset_index().sort_values("fantasy_points",ascending=False).head(10)
print(highest_point_wr)

#Highest te scorer regular season
highest_point_te=fantasy_data[(fantasy_data["position"]=="TE") & (fantasy_data["season_type"]=="REG")]
highest_point_te = highest_point_te.groupby(["player_id","player_display_name", "position"])["fantasy_points"].sum().reset_index().sort_values("fantasy_points",ascending=False).head(10)
print(highest_point_te)

#Highest QB scorer regular season
highest_point_qb=fantasy_data[(fantasy_data["position"]=="QB") & (fantasy_data["season_type"]=="REG")]
highest_point_qb = highest_point_qb.groupby(["player_id","player_display_name", "position"])["fantasy_points"].sum().reset_index().sort_values("fantasy_points",ascending=False).head(10)
print(highest_point_qb)

#top ten leaderboard regular season
highest_points_regularseason=fantasy_data[fantasy_data["season_type"]=="REG"].groupby(["player_id","player_display_name", "position"])["fantasy_points"].sum().reset_index().sort_values("fantasy_points",ascending=False).head(10)
print(highest_points_regularseason)


#calculate weekly averages for each player
weekly_avg_regularseason=fantasy_data[fantasy_data["season_type"]=="REG"].groupby(["player_id","player_display_name", "position"])["fantasy_points"].mean().reset_index(name="average_points")

#top 10 weekly average
weekly_avg_regularseason_sorted=fantasy_data[fantasy_data["season_type"]=="REG"].groupby(["player_id","player_display_name", "position"])["fantasy_points"].mean().reset_index(name="average_points").sort_values("average_points",ascending=False).head(10)
print(weekly_avg_regularseason_sorted)

#games played
games_played=fantasy_data[fantasy_data["season_type"]=="REG"].groupby(["player_id","player_display_name", "position"])["game_id"].nunique().reset_index(name="games_played")
print(games_played)

#total points table
total_points=fantasy_data[fantasy_data["season_type"]=="REG"].groupby(["player_id","player_display_name", "position"])["fantasy_points"].sum().reset_index(name="total_points")
print(total_points)

#weekly consistency. Calculated by the standard deviation in their points
weekly_consistency=fantasy_data[fantasy_data["season_type"]=="REG"].groupby(["player_id","player_display_name", "position"])["fantasy_points"].std().reset_index(name="fantasy_points_std")
print(weekly_consistency)



# ==========================
# 5. PLAYER SUMMARY
# ==========================
#create a player summary by merge weekly average, games played table, total points and std deviation
player_summary=games_played.merge(
    weekly_avg_regularseason,
    on=["player_id","player_display_name","position"]
)

player_summary=player_summary.merge(
    total_points,
    on=["player_id","player_display_name","position"]
)

player_summary=player_summary.merge(
    weekly_consistency,
    on=["player_id","player_display_name","position"]
)

print(player_summary)


# ==========================
# 6. VALIDATION
# ==========================

#test calulated total is equal to total points and it was validated to be accurate
calculated_total=player_summary["average_points"]*player_summary["games_played"]

if (calculated_total==player_summary["total_points"]).all():
    print("success")
else:
    print("Error")

difference=abs(calculated_total-player_summary["total_points"])
if (difference==0).all():
    print("perfect")
else:
    if (difference<=0.00000001).all():
        print("still good")
    else:
        if(difference<=0.01).all():
            print("ok")
        else:
            print("error")

# Validate games played using Joe Burrow
test = fantasy_data[
    (fantasy_data["player_display_name"] == "Joe Burrow") &
    (fantasy_data["season_type"] == "REG")
]

print("Total records:", test.shape[0])
print("Unique games:", test["game_id"].nunique())


# ==========================
# 7. EXPORT
# ==========================
