SELECT
    proposal_id,
    user_id,
    brand,
    CAST(landing_at AS TIMESTAMP)        AS landing_at,
    drop_out_status,
    CAST(form_completed_at AS TIMESTAMP) AS form_completed_at,
    car_make,
    car_model,
    CAST(user_age AS INT64)              AS user_age,
    CASE
        WHEN CAST(user_age AS INT64) BETWEEN 18 AND 25 THEN '18-25'
        WHEN CAST(user_age AS INT64) BETWEEN 26 AND 35 THEN '26-35'
        WHEN CAST(user_age AS INT64) BETWEEN 36 AND 50 THEN '36-50'
        ELSE '51+'
    END                                  AS user_age_band,
    postcode,
    CASE WHEN drop_out_status = 'completed_form' THEN TRUE ELSE FALSE END AS is_form_completed
FROM `wriskdb.wriskdbrawproposals.proposals`