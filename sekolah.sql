CREATE TABLE siswa (
  id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  umur INT,
  jurusan VARCHAR(50)
);

CREATE TABLE nilai (
  id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  siswa_id INT NOT NULL,
  mata_pelajaran VARCHAR(100) NOT NULL,
  nilai INT CHECK (nilai BETWEEN 0 AND 100),
  CONSTRAINT fk_siswa FOREIGN KEY (siswa_id)
    REFERENCES siswa(id)
    ON DELETE CASCADE
);


INSERT INTO siswa (nama, umur, jurusan)
VALUES 
('Roland', 16, 'IPA'),
('Savitar', 17, 'IPS'),
('Herdiansyah', 16, 'IPA'),
('Enzo', 17, 'Bahasa'),
('Palmer', 16, 'IPS');


INSERT INTO nilai (siswa_id, mata_pelajaran, nilai)
VALUES
(1, 'Matematika', 85),
(1, 'Bahasa Inggris', 88),
(2, 'Matematika', 75),
(3, 'Bahasa Indonesia', 90),
(4, 'Fisika', 80);

SELECT * FROM siswa;
SELECT * FROM nilai;

UPDATE siswa
SET jurusan = 'Bahasa'
WHERE id = 2;

DELETE FROM nilai
WHERE id = 5;

SELECT * FROM siswa;
SELECT * FROM nilai;

