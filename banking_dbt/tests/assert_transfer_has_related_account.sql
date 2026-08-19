{{ config(severity='warn') }}

-- Business rule: a TRANSFER moves money between two accounts, so it must name
-- a counterparty. Warn rather than error: the generator legitimately omits the
-- related account when only one account exists, so this can fire on a
-- cold-start dataset without the pipeline being broken.

SELECT
    transaction_id,
    transaction_type,
    related_account_id
FROM {{ ref('fact_transactions') }}
WHERE transaction_type = 'TRANSFER'
  AND related_account_id IS NULL
