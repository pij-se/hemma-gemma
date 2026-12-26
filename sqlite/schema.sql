-- schema.sql
-- Write-Ahead Logging for simultaneous read and write from Flask (if using multiple Gunicorn workers)
PRAGMA journal_mode = WAL;

-- Sync writes to disk at critical checkpoints, improving write speed while remaining safe against crashes in WAL-mode
PRAGMA synchronous = NORMAL;

-- Create 'users' table (if it does not already exist)
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT, -- User id
    email TEXT NOT NULL UNIQUE COLLATE NOCASE, -- User email
    otp_hash TEXT, -- Hashed OTP
    otp_expire_epoch INTEGER -- Unix time in seconds after which the OTP is invalid
);
