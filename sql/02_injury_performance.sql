-- The New York Metropolitans
-- Research Question 07: Injury and Player Performance
-- Database: PostgreSQL
-- Analysis period: 1962-2026
-- Unmatched injury records do not establish an absence of injury.

WITH injury_performance AS (
    SELECT
        season,
        player_id,
        player_name,
        match_status,
        recorded_injury_transactions,
        il_placements,
        il_activations,
        il_transfers,
        games_played,
        plate_appearances,
        ops,
        games_pitched,
        innings_pitched,
        era,
        CASE
            WHEN match_status = 'Matched'
                AND il_placements > 0
                THEN 'Recorded IL/DL Placement'
            WHEN match_status = 'Matched'
                THEN 'Other Matched Injury Record'
            ELSE match_status
        END AS injury_status
    FROM public.mets_injury_performance
    WHERE season BETWEEN 1962 AND 2026
)
SELECT *
FROM injury_performance
ORDER BY season, player_name, player_id;
