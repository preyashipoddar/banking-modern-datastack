-- SCD Type 2 invariant for the account dimension. See the customer version of
-- this test for the reasoning.

SELECT
    account_id,
    COUNT(*) AS current_versions
FROM {{ ref('dim_accounts') }}
WHERE is_current
GROUP BY account_id
HAVING COUNT(*) <> 1
