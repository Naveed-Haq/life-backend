CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  phone VARCHAR(30),
  role ENUM('donor','hospital','admin') NOT NULL DEFAULT 'donor',
  blood_type VARCHAR(5),
  last_donated DATE,
  location_lat DECIMAL(10,7),
  location_lng DECIMAL(10,7),
  points INT DEFAULT 0,
  badges JSON,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS hospital_requests (
  id INT AUTO_INCREMENT PRIMARY KEY,
  hospital_id INT,
  resource_type VARCHAR(100),
  blood_type VARCHAR(5),
  units_required INT,
  urgency ENUM('low','medium','high') DEFAULT 'medium',
  location_lat DECIMAL(10,7),
  location_lng DECIMAL(10,7),
  status ENUM('open','matched','closed') DEFAULT 'open',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS matches (
  id INT AUTO_INCREMENT PRIMARY KEY,
  request_id INT,
  donor_id INT,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status ENUM('notified','accepted','declined','completed') DEFAULT 'notified',
  eta_minutes INT
);

CREATE TABLE IF NOT EXISTS gamification_events (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  event_type VARCHAR(50),
  points_awarded INT,
  details JSON,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
