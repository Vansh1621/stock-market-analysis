CREATE DATABASE IF NOT EXISTS stock_market_analysis;

USE stock_market_analysis;

CREATE TABLE IF NOT EXISTS stocks (
    ticker VARCHAR(20) PRIMARY KEY,
    company_name VARCHAR(100),
    sector VARCHAR(50),
    asset_type VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS stock_prices (
    trade_date DATE NOT NULL,
    ticker VARCHAR(20) NOT NULL,
    adjusted_close DECIMAL(15, 4),
    close_price DECIMAL(15, 4),
    high_price DECIMAL(15, 4),
    low_price DECIMAL(15, 4),
    open_price DECIMAL(15, 4),
    volume BIGINT,
    
    PRIMARY KEY (trade_date, ticker),
    
    CONSTRAINT fk_stock_prices_ticker
        FOREIGN KEY (ticker)
        REFERENCES stocks(ticker)
);