USE stock_market_analysis;

WITH ranked_prices AS (
    SELECT
        ticker,
        trade_date,
        adjusted_close,
        ROW_NUMBER() OVER (
            PARTITION BY ticker
            ORDER BY trade_date DESC
        ) AS rn
    FROM stock_prices
)

SELECT
    ticker,
    trade_date,
    adjusted_close
FROM ranked_prices
WHERE rn = 1
ORDER BY ticker;
