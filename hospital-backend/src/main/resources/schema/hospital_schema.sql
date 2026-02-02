
-- Smart Hospital Management Database Schema

CREATE TABLE users (
                       id SERIAL PRIMARY KEY,
                       username VARCHAR(100) UNIQUE NOT NULL,
                       password VARCHAR(255) NOT NULL,
                       role VARCHAR(20) NOT NULL,
                       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE patients (
                          id SERIAL PRIMARY KEY,
                          full_name VARCHAR(150) NOT NULL,
                          gender VARCHAR(20),
                          dob DATE,
                          phone VARCHAR(20),
                          address TEXT,
                          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE doctors (
                         id SERIAL PRIMARY KEY,
                         user_id INTEGER UNIQUE NOT NULL,
                         name VARCHAR(250) NOT NULL,
                         specialization VARCHAR(100),
                         created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                         CONSTRAINT fk_doctor_user
                             FOREIGN KEY (user_id)
                                 REFERENCES users(id)
                                 ON DELETE CASCADE
);

CREATE TABLE appointments (
                              id SERIAL PRIMARY KEY,
                              patient_id INTEGER NOT NULL,
                              doctor_id INTEGER NOT NULL,
                              appointment_date TIMESTAMP NOT NULL,
                              status VARCHAR(20) DEFAULT 'SCHEDULED',
                              notes TEXT,
                              created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                              CONSTRAINT fk_appointment_patient
                                  FOREIGN KEY (patient_id)
                                      REFERENCES patients(id)
                                      ON DELETE CASCADE,
                              CONSTRAINT fk_appointment_doctor
                                  FOREIGN KEY (doctor_id)
                                      REFERENCES doctors(id)
                                      ON DELETE CASCADE
);

CREATE TABLE vitals (
                                id SERIAL PRIMARY KEY,
                                patient_id INTEGER NOT NULL,
                                systolic_bp INTEGER,
                                diastolic_bp INTEGER,
                                heart_rate INTEGER,
                                blood_sugar INTEGER,
                                recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                CONSTRAINT fk_vitals_patient
                                    FOREIGN KEY (patient_id)
                                        REFERENCES patients(id)
                                        ON DELETE CASCADE
);

CREATE TABLE alerts (
                        id SERIAL PRIMARY KEY,
                        patient_id INTEGER NOT NULL,
                        alert_type VARCHAR(50) NOT NULL,
                        message TEXT NOT NULL,
                        severity VARCHAR(20) NOT NULL,
                        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                        CONSTRAINT fk_alert_patient
                            FOREIGN KEY (patient_id)
                                REFERENCES patients(id)
                                ON DELETE CASCADE
);

CREATE TABLE audit_logs (
                            id SERIAL PRIMARY KEY,
                            user_id INTEGER NOT NULL,
                            action VARCHAR(100) NOT NULL,
                            entity VARCHAR(20),
                            entity_id INTEGER,
                            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                            CONSTRAINT fk_audit_user
                                FOREIGN KEY (user_id)
                                    REFERENCES users(id)
                                    ON DELETE CASCADE
);
