# MLS Soccer League Database

A SQLite database project for CISS 3330. The Google Colab notebook creates and populates the database, draws the entity relationship diagram, runs the required queries, and shows each data change before and after it.

## Project files

- MLS_Database_Final.ipynb is the runnable notebook for Google Colab.
- MLS_Database_Results.pptx presents the project sections and result tables.
- erd/MLS_Database_ERD.png is the entity relationship diagram.
- schema_and_data.sql creates and populates all five tables.
- mls_soccer.db is a populated SQLite database after the two notebook updates.

## Database

| Table | Primary key | Rows |
| --- | --- | ---: |
| STADIUM | stadium_id | 5 |
| TEAM | team_id | 5 |
| PLAYER | player_id | 12 |
| MATCH | match_id | 6 |
| PLAYER_MATCH_STATS | stat_id | 15 |

The schema uses foreign keys to connect clubs with stadiums and players, matches with home and away teams, and box-score records with players and matches. TEAM.stadium_id has a UNIQUE constraint to enforce the one-to-one stadium relationship. A team can have many players, and a match or player can have many player-match statistics records.

The sample includes six 2025 matches between Austin FC, FC Dallas, and Houston Dynamo FC. Seattle Sounders FC and LAFC complete the five-team design and have no player roster rows in this sample.

## Run in Colab

1. Open Google Colab and upload MLS_Database_Final.ipynb.
2. Choose Runtime → Run all.
3. The notebook uses Python's built-in sqlite3 module and pandas. It recreates the database when run from the start.

The notebook keeps the database in memory during its run. mls_soccer.db is a separate saved copy with the two example updates applied.

## Queries and updates

The notebook demonstrates joins, a grouped player count, a LIKE search, a capacity increase scenario, and an update to one player's nationality. The stadium capacity increase is an illustrative what-if operation. It is not an announcement about planned stadium expansions.

All source notes included with the data are in the notebook's final section.
