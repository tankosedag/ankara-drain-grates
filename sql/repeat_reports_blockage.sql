WITH repeat_reports AS (
    SELECT road_segment_id, COUNT(*) AS report_count
    FROM ankara_drain_grates.reports
    GROUP BY road_segment_id
    HAVING COUNT(DISTINCT incident_datetime::date) >= 2
),
blocked_grates AS (
    SELECT road_segment_id, COUNT(*) AS blocked_count
    FROM ankara_drain_grates.grates
    WHERE grate_condition = 'Blocked'
    GROUP BY road_segment_id
)
SELECT
    s.road_segment_id,
    s.study_area,
    s.name AS road_name,
    r.report_count,
    b.blocked_count
FROM repeat_reports AS r
JOIN blocked_grates AS b
    ON b.road_segment_id = r.road_segment_id
JOIN ankara_drain_grates.road_segment AS s
    ON s.road_segment_id = r.road_segment_id
ORDER BY r.report_count DESC, b.blocked_count DESC, s.road_segment_id;