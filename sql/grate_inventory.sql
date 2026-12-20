SELECT
    study_area,
    COUNT(*) AS grate_count,
    COUNT(*) FILTER (WHERE grate_condition = 'Clear') AS clear_count,
    COUNT(*) FILTER (WHERE grate_condition = 'Partially Blocked') AS partial_count,
    COUNT(*) FILTER (WHERE grate_condition = 'Blocked') AS blocked_count,
    COUNT(*) FILTER (WHERE grate_condition = 'Damaged') AS damaged_count
FROM ankara_drain_grates.grates
GROUP BY study_area
ORDER BY study_area;