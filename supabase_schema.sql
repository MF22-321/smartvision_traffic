-- Supabase SQL schema for SmartVision Traffic AI

-- 1. cameras
CREATE TABLE IF NOT EXISTS cameras (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    camera_name TEXT NOT NULL,
    location_name TEXT NOT NULL,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    stream_url TEXT,
    status TEXT DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 2. violation_zones
CREATE TABLE IF NOT EXISTS violation_zones (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    camera_id UUID REFERENCES cameras(id) ON DELETE CASCADE,
    zone_name TEXT NOT NULL,
    zone_type TEXT NOT NULL,
    polygon_points JSONB NOT NULL,
    violation_threshold_seconds INTEGER DEFAULT 5,
    allowed_vehicle_types JSONB DEFAULT '[]'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 3. violation_events
CREATE TABLE IF NOT EXISTS violation_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    camera_id UUID REFERENCES cameras(id) ON DELETE SET NULL,
    zone_id UUID REFERENCES violation_zones(id) ON DELETE SET NULL,
    plate_number TEXT,
    vehicle_type TEXT,
    violation_type TEXT,
    location_name TEXT,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE,
    duration_seconds INTEGER,
    evidence_image_url TEXT,
    vehicle_crop_url TEXT,
    plate_crop_url TEXT,
    confidence_score DOUBLE PRECISION,
    status TEXT DEFAULT 'PENDING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 4. vehicle_logs
CREATE TABLE IF NOT EXISTS vehicle_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    camera_id UUID,
    tracking_id TEXT,
    plate_number TEXT,
    vehicle_type TEXT,
    position_x DOUBLE PRECISION,
    position_y DOUBLE PRECISION,
    current_zone TEXT,
    detected_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 5. hotspot_summary
CREATE TABLE IF NOT EXISTS hotspot_summary (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    location_name TEXT,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    violation_type TEXT,
    total_violations INTEGER DEFAULT 0,
    risk_level TEXT,
    summary_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 6. recommendation_results
CREATE TABLE IF NOT EXISTS recommendation_results (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    location_name TEXT,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    total_violations INTEGER DEFAULT 0,
    dominant_violation_type TEXT,
    risk_level TEXT,
    recommendation_action TEXT,
    recommendation_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- 7. executive_summaries
CREATE TABLE IF NOT EXISTS executive_summaries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    summary_date DATE,
    total_violation_today INTEGER DEFAULT 0,
    top_violation_type TEXT,
    top_hotspot TEXT,
    peak_violation_hour TEXT,
    recommendation_action TEXT,
    generated_summary TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Helpful constraints and indexes for dashboard/API queries.
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'cameras_status_check') THEN
        ALTER TABLE cameras
            ADD CONSTRAINT cameras_status_check
            CHECK (status IN ('active', 'inactive', 'maintenance')) NOT VALID;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'violation_zones_type_check') THEN
        ALTER TABLE violation_zones
            ADD CONSTRAINT violation_zones_type_check
            CHECK (zone_type IN ('NO_PARKING', 'BUS_LANE', 'BICYCLE_LANE')) NOT VALID;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'violation_events_type_check') THEN
        ALTER TABLE violation_events
            ADD CONSTRAINT violation_events_type_check
            CHECK (violation_type IN ('ILLEGAL_PARKING', 'BUS_LANE_VIOLATION', 'BICYCLE_LANE_VIOLATION', 'LONG_STOP_VIOLATION')) NOT VALID;
    END IF;
END $$;

CREATE INDEX IF NOT EXISTS idx_violation_events_created_at ON violation_events(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_violation_events_location ON violation_events(location_name);
CREATE INDEX IF NOT EXISTS idx_violation_events_type ON violation_events(violation_type);
CREATE INDEX IF NOT EXISTS idx_vehicle_logs_tracking ON vehicle_logs(camera_id, tracking_id, detected_at DESC);
CREATE INDEX IF NOT EXISTS idx_hotspot_summary_date ON hotspot_summary(summary_date DESC);

-- Supabase Storage bucket for full-frame, vehicle-crop, and plate-crop evidence.
INSERT INTO storage.buckets (id, name, public)
VALUES ('evidence-images', 'evidence-images', true)
ON CONFLICT (id) DO NOTHING;

-- Dummy cameras
INSERT INTO cameras (camera_name, location_name, latitude, longitude, stream_url, status)
VALUES
('Cam-Pasar-Minggu-01', 'Pasar Minggu', -6.2725, 106.8206, 'rtsp://example.com/pasar_minggu', 'active'),
('Cam-Dukuh-Atas-01', 'Dukuh Atas', -6.2001, 106.8223, 'rtsp://example.com/dukuh_atas', 'active'),
('Cam-Blok-M-01', 'Blok M', -6.2314, 106.8001, 'rtsp://example.com/blok_m', 'active'),
('Cam-Tanah-Abang-01', 'Tanah Abang', -6.1658, 106.8228, 'rtsp://example.com/tanah_abang', 'active'),
('Cam-Kota-Tua-01', 'Kota Tua', -6.1352, 106.8134, 'rtsp://example.com/kota_tua', 'active');

-- Dummy zones per camera
INSERT INTO violation_zones (camera_id, zone_name, zone_type, polygon_points, violation_threshold_seconds, allowed_vehicle_types)
SELECT id, 'No Parking Zone 1', 'NO_PARKING', '[{"x":0.1,"y":0.2},{"x":0.4,"y":0.2},{"x":0.4,"y":0.5},{"x":0.1,"y":0.5}]', 10, '[]'
FROM cameras WHERE location_name = 'Pasar Minggu';

INSERT INTO violation_zones (camera_id, zone_name, zone_type, polygon_points, violation_threshold_seconds, allowed_vehicle_types)
SELECT id, 'Bus Lane Zone 1', 'BUS_LANE', '[{"x":0.5,"y":0.1},{"x":0.9,"y":0.1},{"x":0.9,"y":0.3},{"x":0.5,"y":0.3}]', 3, '["bus"]'
FROM cameras WHERE location_name = 'Dukuh Atas';

INSERT INTO violation_zones (camera_id, zone_name, zone_type, polygon_points, violation_threshold_seconds, allowed_vehicle_types)
SELECT id, 'Bicycle Lane Zone 1', 'BICYCLE_LANE', '[{"x":0.2,"y":0.6},{"x":0.7,"y":0.6},{"x":0.7,"y":0.8},{"x":0.2,"y":0.8}]', 3, '["bicycle"]'
FROM cameras WHERE location_name = 'Blok M';

-- sample summary data
INSERT INTO hotspot_summary (location_name, latitude, longitude, violation_type, total_violations, risk_level, summary_date)
VALUES
('Pasar Minggu', -6.2725, 106.8206, 'ILLEGAL_PARKING', 18, 'high', now()::date),
('Dukuh Atas', -6.2001, 106.8223, 'BUS_LANE_VIOLATION', 12, 'medium', now()::date),
('Blok M', -6.2314, 106.8001, 'BICYCLE_LANE_VIOLATION', 9, 'medium', now()::date);

INSERT INTO recommendation_results (location_name, latitude, longitude, total_violations, dominant_violation_type, risk_level, recommendation_action, recommendation_reason)
VALUES
('Pasar Minggu', -6.2725, 106.8206, 18, 'ILLEGAL_PARKING', 'high', 'Install ETLE camera', 'Repeated illegal parking incidents in No Parking Zone'),
('Dukuh Atas', -6.2001, 106.8223, 12, 'BUS_LANE_VIOLATION', 'medium', 'Deploy officer', 'Non-bus vehicles using busway during peak hours');

INSERT INTO executive_summaries (summary_date, total_violation_today, top_violation_type, top_hotspot, peak_violation_hour, recommendation_action, generated_summary)
VALUES
(now()::date, 39, 'ILLEGAL_PARKING', 'Pasar Minggu', '17:00-18:00', 'Increase ETLE enforcement in Pasar Minggu', 'Today the system detected the highest volume of illegal parking at Pasar Minggu, with bus lane violations concentrated at Dukuh Atas.' );
