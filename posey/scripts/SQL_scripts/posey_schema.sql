-- Accounts table
CREATE TABLE accounts (
    id INTEGER PRIMARY KEY,
    name TEXT,
    website TEXT,
    lat DOUBLE PRECISION,
    long DOUBLE PRECISION,
    primary_poc TEXT,
    sales_rep_id INTEGER
);

-- Orders table
CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    account_id INTEGER,
    occurred_at TIMESTAMP,
    standard_qty INTEGER,
    gloss_qty INTEGER,
    poster_qty INTEGER,
    total INTEGER,
    standard_amt_usd NUMERIC(12,2),
    gloss_amt_usd NUMERIC(12,2),
    poster_amt_usd NUMERIC(12,2),
    total_amt_usd NUMERIC(12,2)
);

-- Region table
CREATE TABLE region (
    id INTEGER PRIMARY KEY,
    name TEXT
);

-- Sales reps table
CREATE TABLE sales_reps (
    id INTEGER PRIMARY KEY,
    name TEXT,
    region_id INTEGER
);

-- Web events table
CREATE TABLE web_events (
    id INTEGER PRIMARY KEY,
    account_id INTEGER,
    occurred_at TIMESTAMP,
    channel TEXT
);

