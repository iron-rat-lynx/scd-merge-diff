SELECT '-' AS op, c.entity_id, c.attr_hash
FROM dim_current c
JOIN stg_incoming s ON c.entity_id = s.entity_id
WHERE c.is_current = 1 AND c.attr_hash <> s.attr_hash
UNION ALL
SELECT '+' AS op, s.entity_id, s.attr_hash
FROM stg_incoming s
LEFT JOIN dim_current c ON c.entity_id = s.entity_id AND c.is_current = 1
WHERE c.entity_id IS NULL OR c.attr_hash <> s.attr_hash;