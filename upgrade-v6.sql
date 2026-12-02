BEGIN;
CREATE SCHEMA IF NOT EXISTS destruction;
CREATE TABLE IF NOT EXISTS destruction.locations (warehouse text REFERENCES public.warehouses(code), code text, PRIMARY KEY(warehouse,code));
CREATE TABLE IF NOT EXISTS destruction.inventory (id serial PRIMARY KEY, warehouse text NOT NULL, sku text NOT NULL, product_sku text NOT NULL, name text NOT NULL, location text NOT NULL, initial integer NOT NULL CHECK(initial>=0), remaining integer NOT NULL CHECK(remaining>=0 AND remaining<=initial), UNIQUE(warehouse,sku,location), FOREIGN KEY(warehouse,location) REFERENCES destruction.locations(warehouse,code));
CREATE TABLE IF NOT EXISTS destruction.audit (id bigserial PRIMARY KEY, warehouse text REFERENCES public.warehouses(code), operator text NOT NULL, action text NOT NULL, detail jsonb NOT NULL, created_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS destruction.pickups (id bigserial PRIMARY KEY, warehouse text REFERENCES public.warehouses(code), inventory_id integer REFERENCES destruction.inventory(id), quantity integer NOT NULL, direction text NOT NULL, before_qty integer, after_qty integer, operator text NOT NULL, note text, created_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS destruction.moves (id bigserial PRIMARY KEY, warehouse text REFERENCES public.warehouses(code), sku text, source text, destination text, quantity integer, operator text, created_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS destruction.imports (warehouse text REFERENCES public.warehouses(code), fingerprint text, PRIMARY KEY(warehouse,fingerprint));
COMMIT;
