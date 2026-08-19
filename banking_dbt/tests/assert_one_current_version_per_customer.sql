-- SCD Type 2 invariant: a customer must have exactly one current version.
--
-- This is the test that actually matters for a Type 2 dimension. The usual
-- unique/not_null checks cannot express it, because customer_id is SUPPOSED to
-- repeat - once per historical version. What must never happen is two rows
-- claiming to be current at the same time, which is what a mis-closed
-- dbt_valid_to produces and what silently double-counts every downstream join.
--
-- Returns offending customer_ids; dbt fails the test if any rows come back.

SELECT
    customer_id,
    COUNT(*) AS current_versions
FROM {{ ref('dim_customers') }}
WHERE is_current
GROUP BY customer_id
HAVING COUNT(*) <> 1
