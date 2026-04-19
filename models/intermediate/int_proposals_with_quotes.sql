WITH quote_summary AS (
    SELECT
        proposal_id,
        COUNT(*)                                                    AS total_quotes_returned,
        COUNTIF(status = 'Quoted')                                  AS total_quoted,
        COUNTIF(status = 'Declined')                                AS total_declined,
        MIN(CASE WHEN status = 'Quoted' THEN monthly_premium END)   AS best_monthly_premium,
        LOGICAL_OR(status = 'Quoted')                               AS is_any_quoted,
        LOGICAL_OR(is_purchased = TRUE)                             AS is_purchased,
        MAX(CASE WHEN is_purchased THEN quote_id END)               AS purchased_quote_id,
        MAX(CASE WHEN is_purchased THEN insurer_name END)           AS purchased_insurer,
        MAX(CASE WHEN is_purchased THEN monthly_premium END)        AS purchased_premium,
        MAX(CASE WHEN is_purchased THEN quoted_at END)              AS purchased_at
    FROM `wriskdb.wriskdbrawproposals.quotes`
    GROUP BY proposal_id
)
SELECT
    p.*,
    COALESCE(q.total_quotes_returned, 0) AS total_quotes_returned,
    COALESCE(q.total_quoted, 0)          AS total_quoted,
    COALESCE(q.total_declined, 0)        AS total_declined,
    q.best_monthly_premium,
    COALESCE(q.is_any_quoted, FALSE)     AS is_any_quoted,
    COALESCE(q.is_purchased, FALSE)      AS is_purchased,
    q.purchased_quote_id,
    q.purchased_insurer,
    q.purchased_premium,
    q.purchased_at
FROM `wriskdb.wriskdbrawproposals.proposals` p
LEFT JOIN quote_summary q USING (proposal_id)