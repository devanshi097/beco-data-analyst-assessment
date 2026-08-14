/*=========================================
Task 2(a)
Total Net Revenue and CM2 by Channel
=========================================*/

SELECT
    CHANNEL,
    ROUND(SUM(NET_REVENUE),2) AS Total_Net_Revenue,
    ROUND(SUM(CM2),2) AS Total_CM2
FROM sales_merged
GROUP BY CHANNEL
ORDER BY Total_Net_Revenue DESC;


/*=========================================
Task 2(b)
Month-over-Month Net Revenue Growth
using Window Function
=========================================*/

WITH monthly_sales AS (

    SELECT
        MONTH,
        CHANNEL,
        SUM(NET_REVENUE) AS Monthly_Net_Revenue

    FROM sales_merged

    GROUP BY
        MONTH,
        CHANNEL
)

SELECT

    MONTH,
    CHANNEL,
    Monthly_Net_Revenue,

    ROUND(

        (

            Monthly_Net_Revenue

            -

            LAG(Monthly_Net_Revenue)

            OVER(

                PARTITION BY CHANNEL

                ORDER BY MONTH

            )

        )

        /

        LAG(Monthly_Net_Revenue)

        OVER(

            PARTITION BY CHANNEL

            ORDER BY MONTH

        )

        *100

    ,2)

AS MoM_Growth_Percent

FROM monthly_sales;


/*=========================================
Task 2(c)
Worst 5 Category × Channel
Combinations by CM2
=========================================*/

SELECT

    CATEGORY,

    CHANNEL,

    ROUND(SUM(CM2),2) AS Total_CM2

FROM sales_merged

GROUP BY
    CATEGORY,
    CHANNEL

ORDER BY Total_CM2 ASC

LIMIT 5;