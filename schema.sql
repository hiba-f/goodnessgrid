-- GoodnessGrid schema, reconstructed from database.py and app.py
CREATE DATABASE IF NOT EXISTS goodnessgrid CHARACTER SET utf8mb4;
USE goodnessgrid;

CREATE TABLE IF NOT EXISTS Users (
    user_id             INT AUTO_INCREMENT PRIMARY KEY,
    name                VARCHAR(100) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    password            VARCHAR(255) NOT NULL,
    phone               VARCHAR(15),
    address             TEXT,
    role                VARCHAR(20) NOT NULL,   -- donor, receiver, volunteer, admin
    donor_type          VARCHAR(50),
    company_name        VARCHAR(150),
    gst_no              VARCHAR(30),
    ngo_registration_no VARCHAR(50),
    ngo_type            VARCHAR(50),
    availability        VARCHAR(50),
    vehicle_details     VARCHAR(150),
    verified            BOOLEAN NOT NULL DEFAULT FALSE,
    email_verified      BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Donations (
    donation_id    INT AUTO_INCREMENT PRIMARY KEY,
    donor_id       INT NOT NULL,
    type           VARCHAR(50) NOT NULL,
    description    TEXT NOT NULL,
    quantity       VARCHAR(100) NOT NULL,
    pickup_address TEXT NOT NULL,
    pickup_time    DATETIME,
    expiry_date    DATE,
    status         VARCHAR(20) NOT NULL DEFAULT 'available',  -- available, claimed, completed
    image_path     VARCHAR(500),
    created_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donor_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Transactions (
    transaction_id      INT AUTO_INCREMENT PRIMARY KEY,
    donation_id         INT NOT NULL,
    ngo_id              INT NOT NULL,
    volunteer_id        INT NULL,
    status              VARCHAR(20) NOT NULL DEFAULT 'pending',  -- pending, in_progress, completed
    self_pickup_allowed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at        DATETIME NULL,
    FOREIGN KEY (donation_id)  REFERENCES Donations(donation_id) ON DELETE CASCADE,
    FOREIGN KEY (ngo_id)       REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (volunteer_id) REFERENCES Users(user_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS Feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    donation_id INT NOT NULL,
    donor_id    INT NOT NULL,
    receiver_id INT NOT NULL,
    rating      INT NOT NULL,
    comments    TEXT,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donation_id) REFERENCES Donations(donation_id) ON DELETE CASCADE,
    FOREIGN KEY (donor_id)    REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_id) REFERENCES Users(user_id) ON DELETE CASCADE
);
