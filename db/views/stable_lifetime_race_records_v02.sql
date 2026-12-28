SELECT
  stable_id,
  MIN(year)::int AS start_year,
  MAX(year)::int AS end_year,
  SUM(starts)::bigint AS starts,
  SUM(stakes_starts)::bigint AS stakes_starts,
  SUM(wins)::bigint AS wins,
  CASE WHEN SUM(starts)::bigint > 0 THEN
    SUM(wins) / SUM(starts)::float * 100
  ELSE 0.0
  END AS win_percent,
  SUM(stakes_wins)::bigint AS stakes_wins,
  CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
    SUM(stakes_wins) / SUM(stakes_starts)::float * 100
  ELSE 0.0
  END AS stakes_win_percent,
  SUM(seconds)::bigint AS seconds,
  CASE WHEN SUM(starts)::bigint > 0 THEN
    SUM(seconds) / SUM(starts)::float * 100
  ELSE 0.0
  END AS second_percent,
  SUM(stakes_seconds)::int AS stakes_seconds,
  CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
    SUM(stakes_seconds) / SUM(stakes_starts)::float * 100
  ELSE 0.0
  END AS stakes_second_percent,
  SUM(thirds)::int AS thirds,
  CASE WHEN SUM(starts)::bigint > 0 THEN
    SUM(thirds) / SUM(starts)::float * 100
  ELSE 0.0
  END AS third_percent,
  SUM(stakes_thirds)::int AS stakes_thirds,
  CASE WHEN SUM(stakes_starts)::bigint > 0 THEN
    SUM(stakes_thirds) / SUM(stakes_starts)::float * 100
  ELSE 0.0
  END AS stakes_third_percent,
  SUM(fourths)::int AS fourths,
  CASE WHEN SUM(starts)::bigint > 0 THEN
    SUM(fourths) / SUM(starts)::float * 100
  ELSE 0.0
  END AS fourth_percent,
  SUM(stakes_fourths)::int AS stakes_fourths,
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
  SUM(points)::bigint AS points,
  SUM(earnings)::bigint AS earnings
FROM
  stable_race_records
GROUP BY
  stable_id
WITH DATA;
