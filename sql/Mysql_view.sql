-- Active: 1768763864092@@mysql72.unoeuro.com@3306@netassist_dk_db_testDB
CREATE OR REPLACE VIEW analytics_customer_usage AS

/* -------------------------------------------------
   1) Base data
------------------------------------------------- */
WITH base AS (
    SELECT
        um.customer_id,
        um.month,
        um.logins,
        um.active_days
    FROM usage_monthly um
),

/* -------------------------------------------------
   2) Metrics pr. kunde over tid
------------------------------------------------- */
customer_metrics AS (
    SELECT
        b.customer_id,
        b.month,
        b.logins,
        b.active_days,

        -- Rolling 12 months average
        AVG(b.logins) OVER (
            PARTITION BY b.customer_id
            ORDER BY b.month
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW
        ) AS avg_logins_12m,

        -- Volatility (standard deviation)
        STD(b.logins) OVER (
            PARTITION BY b.customer_id
        ) AS std_logins

    FROM base b
),

/* -------------------------------------------------
   3) Add derived ratios
------------------------------------------------- */
derived_metrics AS (
    SELECT
        cm.*,
        cm.std_logins / NULLIF(cm.avg_logins_12m, 0) AS volatility_ratio
    FROM customer_metrics cm
)

/* -------------------------------------------------
   4) Final select: stability + churn risk
------------------------------------------------- */
SELECT
    dm.customer_id,
    dm.month,
    dm.logins,
    dm.active_days,
    dm.avg_logins_12m,
    dm.std_logins,

    -- Customer stability
    CASE
        WHEN dm.volatility_ratio < 0.5
            THEN 'Stable'
        ELSE 'Volatile'
    END AS customer_stability,

    -- Churn risk
    CASE
        WHEN dm.volatility_ratio >= 0.5
             AND dm.avg_logins_12m < 10
            THEN 'High Risk'

        WHEN dm.volatility_ratio >= 0.5
            THEN 'Medium Risk'

        WHEN dm.volatility_ratio < 0.5
             AND dm.avg_logins_12m < 10
            THEN 'Medium Risk'

        ELSE 'Low Risk'
    END AS churn_risk

FROM derived_metrics dm;
