-- Business rule: a transaction amount is a magnitude, never signed. Direction
-- is carried by transaction_type (DEPOSIT / WITHDRAWAL / TRANSFER), so a
-- negative or zero amount means the sign convention has drifted upstream -
-- which would flip the sense of every balance aggregation built on this fact.

SELECT
    transaction_id,
    amount
FROM {{ ref('fact_transactions') }}
WHERE amount <= 0
