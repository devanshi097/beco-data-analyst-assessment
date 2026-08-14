CREATE VIEW analysis_ready AS

SELECT
    MONTH,
    CHANNEL,
    REGION,
    SKU_CODE,
    CATEGORY,
    SUB_CATEGORY,
    NET_REVENUE,
    CM2,
    ROAS
FROM sales_merged;