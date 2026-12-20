SELECT
    r.report_id,
    r.study_area,
    r.road_segment_id,
    r.incident_type,
    i.site_inspection,
    i.status
FROM ankara_drain_grates.reports AS r
JOIN ankara_drain_grates.reports_investigation AS i
    ON r.report_id = i.report_id
WHERE i.status = 'Pending Intervention'
ORDER BY r.report_id;