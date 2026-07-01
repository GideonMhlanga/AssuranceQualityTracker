CREATE TABLE IF NOT EXISTS users (
    username TEXT PRIMARY KEY,
    password_hash TEXT NOT NULL,
    role TEXT NOT NULL DEFAULT 'operator',
    permissions JSONB,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    last_login TIMESTAMP,
    last_tab TEXT DEFAULT 'Dashboard'
);

CREATE TABLE IF NOT EXISTS user_settings (
    username TEXT PRIMARY KEY REFERENCES users(username),
    last_tab TEXT DEFAULT 'Dashboard',
    preferences JSONB
);

CREATE TABLE IF NOT EXISTS torque_tamper (
    check_id TEXT PRIMARY KEY,
    username TEXT NOT NULL REFERENCES users(username),
    timestamp TIMESTAMP NOT NULL,
    start_time TIMESTAMP NOT NULL,
    head1_torque DOUBLE PRECISION,
    head2_torque DOUBLE PRECISION,
    head3_torque DOUBLE PRECISION,
    head4_torque DOUBLE PRECISION,
    head5_torque DOUBLE PRECISION,
    tamper_evidence TEXT,
    comments TEXT
);

CREATE TABLE IF NOT EXISTS net_content (
    check_id TEXT PRIMARY KEY,
    username TEXT NOT NULL REFERENCES users(username),
    timestamp TIMESTAMP NOT NULL,
    start_time TIMESTAMP NOT NULL,
    brix DOUBLE PRECISION,
    titration_acid DOUBLE PRECISION,
    density DOUBLE PRECISION,
    tare DOUBLE PRECISION,
    nominal_volume DOUBLE PRECISION,
    bottle1_weight DOUBLE PRECISION,
    bottle2_weight DOUBLE PRECISION,
    bottle3_weight DOUBLE PRECISION,
    bottle4_weight DOUBLE PRECISION,
    bottle5_weight DOUBLE PRECISION,
    average_weight DOUBLE PRECISION,
    net_content DOUBLE PRECISION,
    comments TEXT
);

CREATE TABLE IF NOT EXISTS quality_check (
    check_id TEXT PRIMARY KEY,
    username TEXT NOT NULL REFERENCES users(username),
    timestamp TIMESTAMP NOT NULL,
    start_time TIMESTAMP NOT NULL,
    trade_name TEXT,
    product TEXT,
    volume TEXT,
    best_before DATE,
    manufacturing_date DATE,
    cap_colour TEXT,
    tare DOUBLE PRECISION,
    brix DOUBLE PRECISION,
    tank_number TEXT,
    label_type TEXT,
    label_application TEXT,
    torque_test TEXT,
    pack_size TEXT,
    pallet_check TEXT,
    date_code TEXT,
    odour TEXT,
    appearance TEXT,
    product_taste TEXT,
    filler_height TEXT,
    keepers_sample TEXT,
    colour_taste_sample TEXT,
    micro_sample TEXT,
    bottle_check TEXT,
    bottle_seams TEXT,
    foreign_material_test TEXT,
    container_rinse_inspection TEXT,
    container_rinse_water_odour TEXT,
    comments TEXT
);

CREATE TABLE IF NOT EXISTS spc_data (
    id SERIAL PRIMARY KEY,
    check_id TEXT NOT NULL,
    check_type TEXT NOT NULL,
    parameter TEXT NOT NULL,
    value DOUBLE PRECISION NOT NULL,
    timestamp TIMESTAMP NOT NULL,
    username TEXT NOT NULL REFERENCES users(username)
);

CREATE TABLE IF NOT EXISTS capability_data (
    id SERIAL PRIMARY KEY,
    product TEXT NOT NULL,
    parameter TEXT NOT NULL,
    cp DOUBLE PRECISION,
    cpk DOUBLE PRECISION,
    pp DOUBLE PRECISION,
    ppk DOUBLE PRECISION,
    sigma DOUBLE PRECISION,
    timestamp TIMESTAMP NOT NULL,
    username TEXT NOT NULL REFERENCES users(username)
);

CREATE TABLE IF NOT EXISTS shift_handover (
    id SERIAL PRIMARY KEY,
    shift TEXT NOT NULL,
    handover_from TEXT NOT NULL REFERENCES users(username),
    handover_to TEXT NOT NULL REFERENCES users(username),
    timestamp TIMESTAMP NOT NULL,
    notes TEXT,
    issues TEXT,
    actions TEXT
);

CREATE TABLE IF NOT EXISTS lab_inventory (
    id SERIAL PRIMARY KEY,
    item_name TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    unit TEXT NOT NULL,
    location TEXT,
    last_checked TIMESTAMP,
    checked_by TEXT REFERENCES users(username),
    notes TEXT
);
