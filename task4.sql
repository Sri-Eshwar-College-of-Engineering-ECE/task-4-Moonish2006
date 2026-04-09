-- USERS
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- MERCHANTS
CREATE TABLE merchants (
    merchant_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    api_key TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ACCOUNTS (Wallet)
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    balance NUMERIC(10,2) DEFAULT 0 CHECK (balance >= 0)
);

-- PAYMENTS
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    merchant_id INT REFERENCES merchants(merchant_id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    status VARCHAR(20) CHECK (status IN ('initiated','success','failed')),
    payment_method VARCHAR(20) CHECK (payment_method IN ('card','upi','netbanking')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- TRANSACTIONS
CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    payment_id INT REFERENCES payments(payment_id),
    from_account INT REFERENCES accounts(account_id),
    to_account INT REFERENCES accounts(account_id),
    amount NUMERIC(10,2) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('pending','completed','failed')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- SIMPLE SECURITY (TOKEN STORAGE)
CREATE TABLE payment_methods (
    method_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    method_type VARCHAR(20),
    token TEXT NOT NULL
);

-- BASIC INDEX
CREATE INDEX idx_payment_user ON payments(user_id);