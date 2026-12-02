CREATE TABLE IF NOT EXISTS accounts (username text PRIMARY KEY, password_hash text NOT NULL);
CREATE TABLE IF NOT EXISTS sessions (token_hash text PRIMARY KEY, username text NOT NULL REFERENCES accounts(username), expires_at timestamptz NOT NULL);
CREATE TABLE IF NOT EXISTS warehouses (code text PRIMARY KEY);
CREATE TABLE IF NOT EXISTS locations (warehouse text REFERENCES warehouses(code), code text, PRIMARY KEY(warehouse,code));
CREATE TABLE IF NOT EXISTS inventory (id serial PRIMARY KEY, warehouse text NOT NULL, sku text NOT NULL, product_sku text NOT NULL, name text NOT NULL, location text NOT NULL, initial integer NOT NULL CHECK(initial>=0), remaining integer NOT NULL CHECK(remaining>=0 AND remaining<=initial), UNIQUE(warehouse,sku,location), FOREIGN KEY(warehouse,location) REFERENCES locations(warehouse,code));
CREATE TABLE IF NOT EXISTS audit (id bigserial PRIMARY KEY, warehouse text REFERENCES warehouses(code), operator text NOT NULL, action text NOT NULL, detail jsonb NOT NULL, created_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS pickups (id bigserial PRIMARY KEY, warehouse text REFERENCES warehouses(code), inventory_id integer REFERENCES inventory(id), quantity integer NOT NULL, direction text NOT NULL, before_qty integer, after_qty integer, operator text NOT NULL, note text, created_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS moves (id bigserial PRIMARY KEY, warehouse text REFERENCES warehouses(code), sku text, source text, destination text, quantity integer, operator text, created_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS imports (warehouse text REFERENCES warehouses(code), fingerprint text, PRIMARY KEY(warehouse,fingerprint));
