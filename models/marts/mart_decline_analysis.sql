SELECT
    d.decline_id,
    d.quote_id,
    d.reason_code,
    q.insurer_name,
    q.proposal_id,
    p.brand,
    p.car_make,
    p.user_age_band,
    p.postcode,
    DATE_TRUNC(CAST(q.quoted_at AS DATE), MONTH) AS quote_month
FROM {{ ref('stg_decline_reasons') }} d
INNER JOIN {{ ref('stg_quotes') }} q USING (quote_id)
INNER JOIN {{ ref('stg_proposals') }} p USING (proposal_id)