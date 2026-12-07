CREATE TABLE email_tokens (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL 
        CONSTRAINT email_tokens_user_fk REFERENCES users(id),
    purpose TEXT NOT NULL
        CONSTRAINT email_tokens_purpose_check CHECK (purpose IN ('VERIFY_EMAIL', 'RESET_PASSWORD')),
    token_hash TEXT NOT NULL
        CONSTRAINT email_tokens_token_hash_unique UNIQUE,
    expires_at TIMESTAMPTZ NOT NULL,
    used_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()

);

CREATE INDEX email_tokens_user_id_idx ON email_tokens(user_id);
