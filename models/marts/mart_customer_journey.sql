WITH payment_summary AS (
    SELECT
        q.proposal_id,
        COUNT(t.transaction_id)                              AS total_payments_attempted,
        COUNTIF(t.is_success = TRUE)                         AS total_payments_succeeded,
        COUNTIF(t.is_success = FALSE)                        AS total_payments_failed,
        SUM(CASE WHEN t.is_success THEN t.amount ELSE 0 END) AS total_revenue_collected
    FROM {{ ref('stg_transactions') }} t
    INNER JOIN {{ ref('stg_quotes') }} q USING (quote_id)
    GROUP BY q.proposal_id
)
SELECT
    p.*,
    COALESCE(ps.total_payments_attempted, 0)  AS total_payments_attempted,
    COALESCE(ps.total_payments_succeeded, 0)  AS total_payments_succeeded,
    COALESCE(ps.total_payments_failed, 0)     AS total_payments_failed,
    COALESCE(ps.total_revenue_collected, 0)   AS total_revenue_collected
FROM {{ ref('int_proposals_with_quotes') }} p
LEFT JOIN payment_summary ps USING (proposal_id)