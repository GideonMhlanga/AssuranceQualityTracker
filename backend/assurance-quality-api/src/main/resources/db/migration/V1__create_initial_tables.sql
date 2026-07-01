CREATE TABLE IF NOT EXISTS quality_records (
    id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    batch_number VARCHAR(100),
    parameter_name VARCHAR(100) NOT NULL,
    measured_value NUMERIC(12, 4) NOT NULL,
    lower_spec_limit NUMERIC(12, 4),
    upper_spec_limit NUMERIC(12, 4),
    recorded_by BIGINT,
    recorded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
