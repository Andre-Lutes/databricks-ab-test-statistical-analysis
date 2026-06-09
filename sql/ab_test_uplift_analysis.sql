%sql
WITH metrics AS (
    SELECT
        test_group,
        total_users,
        conversions,
        conversion_rate,
        conversion_rate_percent
    FROM gold_ab_test_metrics
),

pivoted AS (
    SELECT
        MAX(CASE WHEN test_group = 'ad' THEN conversion_rate END) AS ad_conversion_rate,
        MAX(CASE WHEN test_group = 'psa' THEN conversion_rate END) AS psa_conversion_rate,
        MAX(CASE WHEN test_group = 'ad' THEN conversion_rate_percent END) AS ad_conversion_rate_percent,
        MAX(CASE WHEN test_group = 'psa' THEN conversion_rate_percent END) AS psa_conversion_rate_percent
    FROM metrics
)

SELECT
    ad_conversion_rate_percent,
    psa_conversion_rate_percent,
    ad_conversion_rate_percent - psa_conversion_rate_percent AS absolute_difference_pp,
    ((ad_conversion_rate - psa_conversion_rate) / psa_conversion_rate) * 100 AS uplift_percent
FROM pivoted;