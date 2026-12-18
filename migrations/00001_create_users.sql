-- +goose Up
-- Crease users table strong profile metadata and timezone cooldown
CREATE TABLE users(
	id UUID PRIMARY KEY,
	username VARCHAR(50) NOT NULL UNIQUE,
	timezone VARCHAR(64) NOT NULL DEFAULT 'UTC',
	-- Null indicates the user has never explicitly updated their timezone,
	-- allowing the initial change with triggering the cooldown window. 
	timezone_updated_at TIMESTAMPTZ,
	created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
	updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- +goose Down
-- Remove users table when rolling back the inital user schema.
DROP TABLE IF EXISTS users;
