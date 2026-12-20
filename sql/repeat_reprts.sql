SELECT
    s.road_segment_id,
    s.study_area,
    s.name AS road_name,
    COUNT(*) AS report_count,
    COUNT(DISTINCT r.incident_datetime::date) AS reported_days
FROM ankara_drain_grates.road_segment AS s
JOIN ankara_drain_grates.reports AS r
    ON r.road_segment_id = s.road_segment_id
GROUP BY s.road_segment_id, s.study_area, s.name
HAVING COUNT(DISTINCT r.incident_datetime::date) >= 2
ORDER BY report_count DESC, s.road_segment_id;