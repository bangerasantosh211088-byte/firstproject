SELECT
    quote_id,
    proposal_id,
    insurer_name,
    status,
    CAST(monthly_premium AS FLOAT64)    AS monthly_premium,
    CAST(monthly_commission AS FLOAT64) AS monthly_commission,
    CAST(quoted_at AS TIMESTAMP)        AS quoted_at,
    CAST(is_purchased AS BOOL)          AS is_purchased
FROM `wriskdb.wriskdbrawproposals.quotes`