-- =========================================================================
-- Supabase PostgreSQL Schema Migration Script
-- Optimized for Polling Application
-- =========================================================================

-- Drop tables if they exist to start fresh (in correct order of dependencies)
DROP TABLE IF EXISTS poll_responses CASCADE;
DROP TABLE IF EXISTS poll_options CASCADE;
DROP TABLE IF EXISTS polls CASCADE;
DROP TABLE IF EXISTS admins CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- 1. Create 'users' table
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 2. Create 'admins' table
CREATE TABLE admins (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 3. Create 'polls' table
CREATE TABLE polls (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    admin_id BIGINT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ends_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_polls_admin FOREIGN KEY (admin_id) REFERENCES admins (id) ON DELETE CASCADE
);

-- 4. Create 'poll_options' table
CREATE TABLE poll_options (
    id BIGSERIAL PRIMARY KEY,
    option_text VARCHAR(255) NOT NULL,
    vote_count INTEGER NOT NULL DEFAULT 0,
    poll_id BIGINT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_poll_options_poll FOREIGN KEY (poll_id) REFERENCES polls (id) ON DELETE CASCADE
);

-- 5. Create 'poll_responses' table
CREATE TABLE poll_responses (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    poll_id BIGINT NOT NULL,
    poll_option_id BIGINT NOT NULL,
    response_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_poll_responses_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT fk_poll_responses_poll FOREIGN KEY (poll_id) REFERENCES polls (id) ON DELETE CASCADE,
    CONSTRAINT fk_poll_responses_option FOREIGN KEY (poll_option_id) REFERENCES poll_options (id) ON DELETE CASCADE,
    CONSTRAINT uq_user_poll UNIQUE (user_id, poll_id)
);

-- =========================================================================
-- PERFORMANCE INDEXES (Optimized for Supabase / PostgreSQL)
-- =========================================================================

-- Indexes for foreign keys to optimize joins and cascade operations
CREATE INDEX idx_polls_admin_id ON polls(admin_id);
CREATE INDEX idx_poll_options_poll_id ON poll_options(poll_id);
CREATE INDEX idx_poll_responses_user_id ON poll_responses(user_id);
CREATE INDEX idx_poll_responses_poll_id ON poll_responses(poll_id);
CREATE INDEX idx_poll_responses_option_id ON poll_responses(poll_option_id);

-- Partial index for active polls to speed up active poll queries dramatically
CREATE INDEX idx_polls_active_not_expired ON polls(is_active) 
WHERE is_active = TRUE;
