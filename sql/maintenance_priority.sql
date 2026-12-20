WITH report_summary AS (
    SELECT road_segment_id, COUNT(*) AS report_count
    FROM ankara_drain_grates.reports
    GROUP BY road_segment_id
),
grate_summary AS (
    SELECT road_segment_id, COUNT(*) AS blocked_count
    FROM ankara_drain_grates.grates
    WHERE grate_condition = 'Blocked'
    GROUP BY road_segment_id
),
factors AS (
    SELECT
        s.road_segment_id,
        s.study_area,
        s.name AS road_name,
        s.highway,
        s.length_m,
        s.slope_pct,
        r.report_count,
        COALESCE(g.blocked_count, 0) AS blocked_count,
        3 * LEAST(r.report_count, 5) AS report_points,
        2 * LEAST(COALESCE(g.blocked_count, 0), 3) AS blockage_points,
        CASE
            WHEN s.length_m < 30 OR s.slope_pct IS NULL THEN 0
            WHEN s.slope_pct <= 2 THEN 2
            WHEN s.slope_pct <= 5 THEN 1
            ELSE 0
        END AS slope_points,
        CASE
            WHEN s.highway IN ('motorway', 'trunk', 'primary', 'secondary') THEN 2
            WHEN s.highway IN ('tertiary', 'unclassified', 'residential', 'living_street') THEN 1
            ELSE 0
        END AS road_type_points,
        CASE
            WHEN s.length_m < 30 OR s.slope_pct IS NULL THEN 0
            ELSE 1
        END AS slope_used
    FROM ankara_drain_grates.road_segment AS s
    JOIN report_summary AS r ON r.road_segment_id = s.road_segment_id
    LEFT JOIN grate_summary AS g ON g.road_segment_id = s.road_segment_id
),
scores AS (
    SELECT
        factors.*,
        report_points + blockage_points + slope_points + road_type_points AS priority_score
    FROM factors
)
SELECT
    scores.*,
    CASE
        WHEN priority_score >= 12 THEN 'High'
        WHEN priority_score >= 7 THEN 'Medium'
        ELSE 'Low'
    END AS priority_class
FROM scores
ORDER BY priority_score DESC, road_segment_id;