{{ config(severity='warn') }}

-- Business rule: an account cannot transfer to itself. A self-transfer is
-- usually a join or a generator bug rather than real activity, and it inflates
-- transfer volume on both sides of the ledger.

SELECT
    transaction_id,
    account_id,
    related_account_id
FROM {{ ref('fact_transactions') }}
WHERE related_account_id IS NOT NULL
  AND related_account_id = account_id
