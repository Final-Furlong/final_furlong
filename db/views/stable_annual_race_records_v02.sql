SELECT stable_id, year,
       SUM(starts)::bigint         AS starts,
       SUM(stakes_starts)::bigint  AS stakes_starts,
       SUM(wins)::bigint           AS wins,
       CASE WHEN SUM(starts)::bigint > 0 THEN
         SUM(wins) / SUM(starts)::float * 100
       ELSE 0.0
       END AS win_percent,
       SUM(stakes_wins)::bigint    AS stakes_wins,
       CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
         SUM(stakes_wins) / SUM(stakes_starts)::float * 100
       ELSE 0.0
       END AS stakes_win_percent,
       SUM(seconds)::bigint        AS seconds,
       CASE WHEN SUM(starts)::bigint > 0 THEN
         SUM(seconds) / SUM(starts)::float * 100
       ELSE 0.0
       END AS second_percent,
       SUM(stakes_seconds)::bigint AS stakes_seconds,
       CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
         SUM(stakes_seconds) / SUM(stakes_starts)::float * 100
       ELSE 0.0
       END AS stakes_second_percent,
       SUM(thirds)::bigint         AS thirds,
       CASE WHEN SUM(starts)::bigint > 0 THEN
         SUM(thirds) / SUM(starts)::float * 100
       ELSE 0.0
       END AS third_percent,
       SUM(stakes_thirds)::bigint  AS stakes_thirds,
       CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
         SUM(stakes_thirds) / SUM(stakes_starts)::float * 100
       ELSE 0.0
       END AS stakes_third_percent,
       SUM(fourths)::bigint        AS fourths,
       CASE WHEN SUM(starts)::bigint > 0 THEN
         SUM(fourths) / SUM(starts)::float * 100
       ELSE 0.0
       END AS fourth_percent,
       SUM(stakes_fourths)::bigint AS stakes_fourths,
       CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
         SUM(stakes_fourths) / SUM(stakes_starts)::float * 100
       ELSE 0.0
       END AS stakes_fourth_percent,
       CASE WHEN SUM(starts)::bigint > 0 THEN
         (SUM(wins) + SUM(seconds) + SUM(thirds)) / SUM(starts)::float * 100
       ELSE 0.0
       END AS otb_percent,
       CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
         (SUM(stakes_wins) + SUM(stakes_seconds) + SUM(stakes_thirds)) / SUM(stakes_starts)::float * 100
       ELSE 0.0
       END AS stakes_otb_percent,
       SUM(points)::bigint         AS points,
       SUM(earnings)::bigint       AS earnings
FROM stable_race_records
GROUP BY stable_id, year
WITH DATA;
