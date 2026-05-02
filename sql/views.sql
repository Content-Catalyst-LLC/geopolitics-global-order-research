CREATE VIEW IF NOT EXISTS v_article_roadmap AS
SELECT
    priority,
    status,
    domain_key,
    title,
    slug,
    article_type,
    source_focus,
    notes
FROM planned_articles
ORDER BY priority ASC, domain_key ASC, title ASC;

CREATE VIEW IF NOT EXISTS v_region_map AS
SELECT
    r.region_key,
    r.region_name,
    r.region_type,
    r.parent_region,
    COUNT(DISTINCT a.actor_key) AS actor_count,
    COUNT(DISTINCT i.institution_key) AS institution_count,
    COUNT(DISTINCT al.alliance_key) AS alliance_count,
    COUNT(DISTINCT c.conflict_key) AS conflict_count
FROM regions r
LEFT JOIN actors a ON r.region_key = a.primary_region
LEFT JOIN institutions i ON r.region_key = i.region_key
LEFT JOIN alliances al ON r.region_key = al.region_key
LEFT JOIN conflicts c ON r.region_key = c.region_key
GROUP BY r.region_key, r.region_name, r.region_type, r.parent_region
ORDER BY r.priority ASC, r.region_name ASC;

CREATE VIEW IF NOT EXISTS v_actor_region_map AS
SELECT
    r.region_name,
    a.actor_name,
    a.actor_type,
    a.description,
    a.priority
FROM actors a
LEFT JOIN regions r ON a.primary_region = r.region_key
ORDER BY a.priority ASC, r.region_name ASC, a.actor_name ASC;

CREATE VIEW IF NOT EXISTS v_institution_map AS
SELECT
    r.region_name,
    i.name,
    i.type,
    i.official_url,
    i.notes
FROM institutions i
LEFT JOIN regions r ON i.region_key = r.region_key
ORDER BY r.priority ASC, i.name ASC;

CREATE VIEW IF NOT EXISTS v_alliance_map AS
SELECT
    r.region_name,
    al.name,
    al.alliance_type,
    al.formation_year,
    al.official_url,
    al.notes
FROM alliances al
LEFT JOIN regions r ON al.region_key = r.region_key
ORDER BY al.formation_year ASC, al.name ASC;

CREATE VIEW IF NOT EXISTS v_conflict_timeline AS
SELECT
    c.start_year,
    c.end_year,
    c.status,
    r.region_name,
    c.title,
    c.primary_actors,
    c.source_focus,
    c.notes
FROM conflicts c
LEFT JOIN regions r ON c.region_key = r.region_key
ORDER BY c.start_year ASC, c.title ASC;

CREATE VIEW IF NOT EXISTS v_strategic_concept_map AS
SELECT
    concept_family,
    concept_name,
    description,
    priority
FROM strategic_concepts
ORDER BY priority ASC, concept_family ASC, concept_name ASC;

CREATE VIEW IF NOT EXISTS v_missing_source_urls AS
SELECT
    'institution' AS record_group,
    institution_key AS record_key,
    name AS title,
    type AS source_type,
    official_url
FROM institutions
WHERE official_url IS NULL OR TRIM(official_url) = ''
UNION ALL
SELECT
    'alliance' AS record_group,
    alliance_key AS record_key,
    name AS title,
    alliance_type AS source_type,
    official_url
FROM alliances
WHERE official_url IS NULL OR TRIM(official_url) = ''
UNION ALL
SELECT
    'source_register' AS record_group,
    source_key AS record_key,
    title,
    source_type,
    official_url
FROM source_register
WHERE official_url IS NULL OR TRIM(official_url) = '';
