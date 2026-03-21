CREATE TABLE IF NOT EXISTS students (
  id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(255) NOT NULL,
  track VARCHAR(64) NOT NULL
);

INSERT INTO students (full_name, track) VALUES
  ('Alice Chen', 'k8s'),
  ('Brian Lin', 'docker');
