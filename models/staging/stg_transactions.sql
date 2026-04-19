SELECT
    transaction_id,
    quote_id,
    CAST(amount AS FLOAT64)    AS amount,
    CAST(payment_date AS DATE) AS payment_date,
    status,
    status = 'Success'         AS is_success
FROM `wriskdb.wriskdbrawproposals.transactions`