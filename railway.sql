
use railway;

CREATE TABLE dim_zone (
    zone_key   INT PRIMARY KEY,
    zone_name  VARCHAR(30) NOT NULL
);

CREATE TABLE dim_fare_class (
    fare_class_key INT PRIMARY KEY,
    class_name     VARCHAR(20) NOT NULL
);

CREATE TABLE dim_train_type (
    train_type_key INT PRIMARY KEY,
    type_name      VARCHAR(30) NOT NULL,        
    is_ac          BOOLEAN NOT NULL
);

-- Dimensions
CREATE TABLE dim_station (
    station_key   INT PRIMARY KEY,
    station_code  VARCHAR(10) NOT NULL,
    station_name  VARCHAR(60) NOT NULL,
    zone_key      INT NOT NULL,
    FOREIGN KEY (zone_key) REFERENCES dim_zone (zone_key)
);

CREATE TABLE dim_ticket_type (
    ticket_type_key INT PRIMARY KEY,
    type_name       VARCHAR(40) NOT NULL,
    fare_class_key  INT NOT NULL,
    FOREIGN KEY (fare_class_key) REFERENCES dim_fare_class (fare_class_key)
);

CREATE TABLE dim_train (
    train_key       INT PRIMARY KEY,
    train_number    VARCHAR(15) NOT NULL,
    train_name      VARCHAR(80),
    train_type_key  INT NOT NULL,
    FOREIGN KEY (train_type_key) REFERENCES dim_train_type (train_type_key)
);

CREATE TABLE dim_payment_mode (
    payment_mode_key INT PRIMARY KEY,
    mode_name        VARCHAR(30) NOT NULL
);

CREATE TABLE dim_passenger (
    passenger_key   INT PRIMARY KEY,
    passenger_name  VARCHAR(80) NOT NULL,
    gender          VARCHAR(10),
    age             INT
);

CREATE TABLE dim_date (
    date_key    INT PRIMARY KEY,        
    full_date   DATE NOT NULL,
    day_name    VARCHAR(12) NOT NULL,
    month_name  VARCHAR(15) NOT NULL,
    year_num    INT NOT NULL,
    is_weekend  BOOLEAN NOT NULL
);


CREATE TABLE fact_passenger_entry (
    entry_id           INT PRIMARY KEY,
    passenger_key      INT NOT NULL,
    entry_station_key  INT NOT NULL,
    exit_station_key   INT NOT NULL,
    train_key          INT NOT NULL,
    date_key           INT NOT NULL,
    ticket_type_key    INT NOT NULL,
    payment_mode_key   INT NOT NULL,
    entry_time         TIMESTAMP NOT NULL,
    exit_time          TIMESTAMP NOT NULL,
    fare_paid          DECIMAL(8,2) NOT NULL,   
    journey_minutes    INT NOT NULL,
    FOREIGN KEY (passenger_key)     REFERENCES dim_passenger (passenger_key),
    FOREIGN KEY (entry_station_key) REFERENCES dim_station (station_key),
    FOREIGN KEY (exit_station_key)  REFERENCES dim_station (station_key),
    FOREIGN KEY (train_key)         REFERENCES dim_train (train_key),
    FOREIGN KEY (date_key)          REFERENCES dim_date (date_key),
    FOREIGN KEY (ticket_type_key)   REFERENCES dim_ticket_type (ticket_type_key),
    FOREIGN KEY (payment_mode_key)  REFERENCES dim_payment_mode (payment_mode_key)
);




INSERT INTO dim_zone (zone_key, zone_name) VALUES
    (1, 'Western'),
    (2, 'Central'),
    (3, 'Harbour');


INSERT INTO dim_fare_class (fare_class_key, class_name) VALUES
    (1, 'Second class'),
    (2, 'First class'),
    (3, 'AC');


INSERT INTO dim_train_type (train_type_key, type_name, is_ac) VALUES
    (1, 'Slow', FALSE),
    (2, 'Fast', FALSE),
    (3, 'AC', TRUE);


INSERT INTO dim_station (station_key, station_code, station_name, zone_key) VALUES
    (101, 'CCG', 'Churchgate', 1),
    (102, 'MMCT', 'Mumbai Central', 1),
    (103, 'DR', 'Dadar', 1),
    (104, 'BA', 'Bandra', 1),
    (105, 'ADH', 'Andheri', 1),
    (106, 'GMN', 'Goregaon', 1),
    (107, 'BVI', 'Borivali', 1),
    (108, 'BSR', 'Vasai Road', 1),
    (109, 'VR', 'Virar', 1),
    (110, 'CSMT', 'CSMT', 2),
    (111, 'BY', 'Byculla', 2),
    (112, 'CLA', 'Kurla', 2),
    (113, 'GC', 'Ghatkopar', 2),
    (114, 'MLND', 'Mulund', 2),
    (115, 'TNA', 'Thane', 2),
    (116, 'DI', 'Dombivli', 2),
    (117, 'KYN', 'Kalyan', 2),
    (118, 'VDLR', 'Vadala Road', 3),
    (119, 'CMBR', 'Chembur', 3),
    (120, 'VSH', 'Vashi', 3),
    (121, 'NEU', 'Nerul', 3),
    (122, 'PNVL', 'Panvel', 3);


INSERT INTO dim_ticket_type (ticket_type_key, type_name, fare_class_key) VALUES
    (1, 'Single journey - Second', 1),
    (2, 'Single journey - First', 2),
    (3, 'Single journey - AC', 3),
    (4, 'Monthly pass - Second', 1),
    (5, 'Monthly pass - First', 2),
    (6, 'Monthly pass - AC', 3);


INSERT INTO dim_train (train_key, train_number, train_name, train_type_key) VALUES
    (1, 'WR-F101', 'Virar Fast 101', 2),
    (2, 'WR-S201', 'Borivali Slow 201', 1),
    (3, 'WR-A301', 'Churchgate AC 301', 3),
    (4, 'CR-F101', 'Kalyan Fast 101', 2),
    (5, 'CR-S201', 'Thane Slow 201', 1),
    (6, 'CR-A301', 'CSMT AC 301', 3),
    (7, 'HR-S101', 'Panvel Slow 101', 1),
    (8, 'HR-S102', 'Panvel Slow 102', 1);


INSERT INTO dim_payment_mode (payment_mode_key, mode_name) VALUES
    (1, 'Cash at counter'),
    (2, 'UPI / UTS app'),
    (3, 'Smart card / ATVM'),
    (4, 'Season pass');


INSERT INTO dim_passenger (passenger_key, passenger_name, gender, age) VALUES
    (1, 'Imran Sheikh', 'Male', 18),
    (2, 'Prakash Naik', 'Male', 37),
    (3, 'Deepak Yadav', 'Male', 50),
    (4, 'Amit Deshmukh', 'Male', 47),
    (5, 'Anjali Singh', 'Female', 60),
    (6, 'Yash Chavan', 'Male', 23),
    (7, 'Komal Thakur', 'Female', 57),
    (8, 'Nikhil More', 'Male', 39),
    (9, 'Vikram Shah', 'Male', 17),
    (10, 'Sanjay Kulkarni', 'Male', 25),
    (11, 'Rohan Patil', 'Male', 63),
    (12, 'Swati Pillai', 'Female', 68),
    (13, 'Shreya Desai', 'Female', 21),
    (14, 'Pooja Mishra', 'Female', 23),
    (15, 'Divya Reddy', 'Female', 67),
    (16, 'Aarav Mehta', 'Male', 17),
    (17, 'Manish Gupta', 'Male', 45),
    (18, 'Sneha Gaikwad', 'Female', 26),
    (19, 'Aisha Ansari', 'Female', 51),
    (20, 'Pallavi Sawant', 'Female', 62),
    (21, 'Neha Kamble', 'Female', 37),
    (22, 'Meera Bhatt', 'Female', 41),
    (23, 'Karan Joshi', 'Male', 47),
    (24, 'Priya Sharma', 'Female', 25),
    (25, 'Siddharth Rao', 'Male', 27),
    (26, 'Kavita Menon', 'Female', 58),
    (27, 'Sunita Rane', 'Female', 18),
    (28, 'Rutuja Shinde', 'Female', 46),
    (29, 'Arjun Nair', 'Male', 71),
    (30, 'Rahul Verma', 'Male', 68);


INSERT INTO dim_date (date_key, full_date, day_name, month_name, year_num, is_weekend) VALUES
    (20260106, '2026-01-06', 'Tuesday', 'January', 2026, FALSE),
    (20260108, '2026-01-08', 'Thursday', 'January', 2026, FALSE),
    (20260113, '2026-01-13', 'Tuesday', 'January', 2026, FALSE),
    (20260115, '2026-01-15', 'Thursday', 'January', 2026, FALSE),
    (20260120, '2026-01-20', 'Tuesday', 'January', 2026, FALSE),
    (20260306, '2026-03-06', 'Friday', 'March', 2026, FALSE),
    (20260308, '2026-03-08', 'Sunday', 'March', 2026, TRUE),
    (20260313, '2026-03-13', 'Friday', 'March', 2026, FALSE),
    (20260315, '2026-03-15', 'Sunday', 'March', 2026, TRUE),
    (20260320, '2026-03-20', 'Friday', 'March', 2026, FALSE),
    (20260706, '2026-07-06', 'Monday', 'July', 2026, FALSE),
    (20260708, '2026-07-08', 'Wednesday', 'July', 2026, FALSE),
    (20260713, '2026-07-13', 'Monday', 'July', 2026, FALSE),
    (20260715, '2026-07-15', 'Wednesday', 'July', 2026, FALSE),
    (20260720, '2026-07-20', 'Monday', 'July', 2026, FALSE),
    (20260806, '2026-08-06', 'Thursday', 'August', 2026, FALSE),
    (20260808, '2026-08-08', 'Saturday', 'August', 2026, TRUE),
    (20260813, '2026-08-13', 'Thursday', 'August', 2026, FALSE),
    (20260815, '2026-08-15', 'Saturday', 'August', 2026, TRUE),
    (20260820, '2026-08-20', 'Thursday', 'August', 2026, FALSE);


INSERT INTO fact_passenger_entry (entry_id, passenger_key, entry_station_key, exit_station_key, train_key, date_key, ticket_type_key, payment_mode_key, entry_time, exit_time, fare_paid, journey_minutes) VALUES
    (1, 8, 104, 109, 3, 20260815, 6, 4, '2026-08-15 07:30:00', '2026-08-15 07:52:00', 0.0, 22),
    (2, 13, 106, 103, 2, 20260813, 2, 3, '2026-08-13 19:32:00', '2026-08-13 19:48:00', 70.0, 16),
    (3, 13, 110, 116, 5, 20260113, 1, 2, '2026-01-13 06:04:00', '2026-01-13 06:29:00', 15.0, 25),
    (4, 17, 106, 102, 2, 20260306, 4, 4, '2026-03-06 18:21:00', '2026-03-06 18:37:00', 0.0, 16),
    (5, 25, 120, 119, 7, 20260115, 1, 2, '2026-01-15 18:23:00', '2026-01-15 18:29:00', 5.0, 6),
    (6, 22, 119, 121, 7, 20260306, 5, 4, '2026-03-06 19:31:00', '2026-03-06 19:43:00', 0.0, 12),
    (7, 13, 104, 103, 2, 20260813, 1, 1, '2026-08-13 18:30:00', '2026-08-13 18:41:00', 5.0, 11),
    (8, 28, 114, 110, 5, 20260715, 1, 3, '2026-07-15 07:21:00', '2026-07-15 07:41:00', 10.0, 20),
    (9, 24, 110, 112, 5, 20260120, 5, 4, '2026-01-20 06:13:00', '2026-01-20 06:23:00', 0.0, 10),
    (10, 26, 106, 107, 2, 20260806, 4, 4, '2026-08-06 08:34:00', '2026-08-06 08:45:00', 0.0, 11),
    (11, 5, 107, 103, 2, 20260106, 1, 2, '2026-01-06 17:54:00', '2026-01-06 18:12:00', 10.0, 18),
    (12, 22, 112, 111, 4, 20260120, 1, 2, '2026-01-20 08:41:00', '2026-01-20 08:48:00', 5.0, 7),
    (13, 3, 105, 103, 3, 20260320, 3, 2, '2026-03-20 09:56:00', '2026-03-20 10:03:00', 60.0, 7),
    (14, 6, 107, 104, 1, 20260813, 4, 4, '2026-08-13 18:00:00', '2026-08-13 18:14:00', 0.0, 14),
    (15, 28, 107, 103, 2, 20260313, 1, 1, '2026-03-13 18:15:00', '2026-03-13 18:32:00', 10.0, 17),
    (16, 24, 117, 114, 4, 20260115, 4, 4, '2026-01-15 12:47:00', '2026-01-15 12:57:00', 0.0, 10),
    (17, 17, 114, 115, 6, 20260820, 3, 1, '2026-08-20 07:52:00', '2026-08-20 07:59:00', 60.0, 7),
    (18, 11, 111, 116, 5, 20260113, 4, 4, '2026-01-13 12:01:00', '2026-01-13 12:24:00', 0.0, 23),
    (19, 21, 117, 114, 5, 20260808, 2, 2, '2026-08-08 07:01:00', '2026-08-08 07:17:00', 70.0, 16),
    (20, 8, 116, 115, 4, 20260715, 2, 2, '2026-07-15 09:20:00', '2026-07-15 09:28:00', 50.0, 8),
    (21, 21, 101, 108, 3, 20260306, 3, 2, '2026-03-06 18:40:00', '2026-03-06 19:01:00', 120.0, 21),
    (22, 22, 120, 119, 8, 20260806, 4, 4, '2026-08-06 08:24:00', '2026-08-06 08:38:00', 0.0, 14),
    (23, 30, 103, 106, 2, 20260308, 1, 1, '2026-03-08 18:05:00', '2026-03-08 18:20:00', 10.0, 15),
    (24, 17, 116, 115, 6, 20260720, 6, 4, '2026-07-20 18:13:00', '2026-07-20 18:24:00', 0.0, 11),
    (25, 12, 119, 120, 8, 20260113, 5, 4, '2026-01-13 12:54:00', '2026-01-13 13:00:00', 0.0, 6),
    (26, 29, 119, 122, 8, 20260820, 4, 4, '2026-08-20 07:25:00', '2026-08-20 07:42:00', 0.0, 17),
    (27, 14, 114, 115, 5, 20260306, 4, 4, '2026-03-06 07:13:00', '2026-03-06 07:18:00', 0.0, 5),
    (28, 12, 110, 117, 5, 20260808, 4, 4, '2026-08-08 17:44:00', '2026-08-08 18:12:00', 0.0, 28),
    (29, 1, 119, 118, 8, 20260320, 1, 1, '2026-03-20 19:23:00', '2026-03-20 19:29:00', 5.0, 6),
    (30, 26, 110, 112, 4, 20260308, 2, 3, '2026-03-08 08:51:00', '2026-03-08 09:01:00', 50.0, 10),
    (31, 29, 102, 109, 1, 20260715, 5, 4, '2026-07-15 07:31:00', '2026-07-15 07:55:00', 0.0, 24),
    (32, 18, 121, 122, 7, 20260706, 1, 1, '2026-07-06 08:19:00', '2026-07-06 08:34:00', 5.0, 15),
    (33, 26, 102, 103, 1, 20260808, 1, 1, '2026-08-08 08:22:00', '2026-08-08 08:27:00', 5.0, 5),
    (34, 16, 116, 111, 5, 20260108, 1, 2, '2026-01-08 12:26:00', '2026-01-08 12:45:00', 15.0, 19),
    (35, 24, 121, 118, 7, 20260706, 4, 4, '2026-07-06 12:46:00', '2026-07-06 13:03:00', 0.0, 17),
    (36, 18, 101, 106, 3, 20260806, 3, 1, '2026-08-06 18:58:00', '2026-08-06 19:17:00', 90.0, 19),
    (37, 22, 122, 118, 8, 20260320, 1, 1, '2026-03-20 19:50:00', '2026-03-20 20:06:00', 10.0, 16),
    (38, 12, 105, 101, 1, 20260713, 4, 4, '2026-07-13 07:34:00', '2026-07-13 07:51:00', 0.0, 17),
    (39, 7, 109, 105, 2, 20260720, 4, 4, '2026-07-20 19:15:00', '2026-07-20 19:36:00', 0.0, 21),
    (40, 6, 115, 114, 6, 20260120, 6, 4, '2026-01-20 19:48:00', '2026-01-20 19:52:00', 0.0, 4),
    (41, 22, 102, 104, 3, 20260813, 3, 2, '2026-08-13 07:15:00', '2026-08-13 07:29:00', 60.0, 14),
    (42, 15, 113, 115, 5, 20260308, 1, 2, '2026-03-08 18:14:00', '2026-03-08 18:25:00', 5.0, 11),
    (43, 2, 121, 119, 8, 20260108, 4, 4, '2026-01-08 17:51:00', '2026-01-08 18:01:00', 0.0, 10),
    (44, 24, 104, 103, 1, 20260713, 1, 2, '2026-07-13 06:42:00', '2026-07-13 06:52:00', 5.0, 10),
    (45, 15, 108, 104, 2, 20260813, 4, 4, '2026-08-13 18:01:00', '2026-08-13 18:23:00', 0.0, 22),
    (46, 5, 115, 113, 5, 20260708, 2, 1, '2026-07-08 17:44:00', '2026-07-08 17:58:00', 50.0, 14),
    (47, 4, 114, 115, 4, 20260720, 4, 4, '2026-07-20 17:21:00', '2026-07-20 17:30:00', 0.0, 9),
    (48, 10, 103, 109, 2, 20260315, 1, 1, '2026-03-15 17:32:00', '2026-03-15 17:54:00', 15.0, 22),
    (49, 25, 113, 110, 5, 20260706, 5, 4, '2026-07-06 06:53:00', '2026-07-06 07:07:00', 0.0, 14),
    (50, 2, 116, 110, 4, 20260115, 4, 4, '2026-01-15 22:14:00', '2026-01-15 22:32:00', 0.0, 18),
    (51, 23, 117, 114, 6, 20260813, 6, 4, '2026-08-13 09:01:00', '2026-08-13 09:16:00', 0.0, 15),
    (52, 5, 116, 117, 5, 20260720, 4, 4, '2026-07-20 18:37:00', '2026-07-20 18:46:00', 0.0, 9),
    (53, 26, 101, 108, 1, 20260313, 4, 4, '2026-03-13 08:09:00', '2026-03-13 08:26:00', 0.0, 17),
    (54, 1, 115, 117, 4, 20260706, 1, 2, '2026-07-06 09:12:00', '2026-07-06 09:19:00', 5.0, 7),
    (55, 28, 104, 102, 3, 20260306, 3, 1, '2026-03-06 17:07:00', '2026-03-06 17:13:00', 60.0, 6),
    (56, 23, 109, 101, 1, 20260113, 4, 4, '2026-01-13 17:06:00', '2026-01-13 17:25:00', 0.0, 19),
    (57, 7, 110, 113, 5, 20260320, 5, 4, '2026-03-20 19:26:00', '2026-03-20 19:37:00', 0.0, 11),
    (58, 19, 110, 113, 6, 20260815, 3, 2, '2026-08-15 19:05:00', '2026-08-15 19:21:00', 60.0, 16),
    (59, 9, 119, 120, 8, 20260706, 1, 1, '2026-07-06 17:24:00', '2026-07-06 17:31:00', 5.0, 7),
    (60, 19, 108, 106, 1, 20260120, 4, 4, '2026-01-20 08:24:00', '2026-01-20 08:30:00', 0.0, 6),
    (61, 9, 113, 110, 5, 20260708, 4, 4, '2026-07-08 12:06:00', '2026-07-08 12:25:00', 0.0, 19),
    (62, 7, 120, 119, 8, 20260108, 2, 2, '2026-01-08 17:27:00', '2026-01-08 17:33:00', 50.0, 6),
    (63, 1, 113, 111, 4, 20260108, 1, 2, '2026-01-08 19:21:00', '2026-01-08 19:27:00', 5.0, 6),
    (64, 8, 113, 115, 6, 20260708, 3, 1, '2026-07-08 08:44:00', '2026-07-08 09:00:00', 60.0, 16),
    (65, 12, 112, 117, 4, 20260708, 5, 4, '2026-07-08 08:48:00', '2026-07-08 09:10:00', 0.0, 22),
    (66, 24, 101, 104, 2, 20260320, 1, 2, '2026-03-20 18:50:00', '2026-03-20 19:02:00', 10.0, 12),
    (67, 1, 120, 122, 7, 20260308, 4, 4, '2026-03-08 18:55:00', '2026-03-08 19:03:00', 0.0, 8),
    (68, 29, 107, 104, 1, 20260806, 4, 4, '2026-08-06 22:41:00', '2026-08-06 22:55:00', 0.0, 14),
    (69, 22, 112, 114, 4, 20260713, 1, 2, '2026-07-13 18:10:00', '2026-07-13 18:19:00', 5.0, 9),
    (70, 2, 106, 102, 3, 20260306, 3, 1, '2026-03-06 17:55:00', '2026-03-06 18:10:00', 60.0, 15),
    (71, 25, 111, 112, 5, 20260708, 1, 2, '2026-07-08 18:56:00', '2026-07-08 19:06:00', 5.0, 10),
    (72, 11, 115, 111, 5, 20260808, 1, 2, '2026-08-08 08:10:00', '2026-08-08 08:26:00', 10.0, 16),
    (73, 6, 106, 101, 1, 20260306, 4, 4, '2026-03-06 12:02:00', '2026-03-06 12:14:00', 0.0, 12),
    (74, 6, 113, 116, 4, 20260120, 4, 4, '2026-01-20 17:12:00', '2026-01-20 17:20:00', 0.0, 8),
    (75, 6, 116, 112, 5, 20260706, 1, 3, '2026-07-06 09:50:00', '2026-07-06 10:11:00', 10.0, 21),
    (76, 2, 105, 106, 2, 20260313, 1, 2, '2026-03-13 18:12:00', '2026-03-13 18:17:00', 5.0, 5),
    (77, 29, 117, 115, 5, 20260306, 1, 3, '2026-03-06 22:56:00', '2026-03-06 23:07:00', 5.0, 11),
    (78, 3, 121, 119, 7, 20260813, 4, 4, '2026-08-13 18:01:00', '2026-08-13 18:15:00', 0.0, 14),
    (79, 5, 102, 108, 2, 20260113, 4, 4, '2026-01-13 22:55:00', '2026-01-13 23:19:00', 0.0, 24),
    (80, 26, 117, 115, 5, 20260315, 1, 1, '2026-03-15 17:14:00', '2026-03-15 17:24:00', 5.0, 10),
    (81, 30, 103, 107, 2, 20260706, 4, 4, '2026-07-06 09:47:00', '2026-07-06 10:03:00', 0.0, 16),
    (82, 18, 118, 122, 8, 20260308, 4, 4, '2026-03-08 08:18:00', '2026-03-08 08:36:00', 0.0, 18),
    (83, 27, 109, 108, 2, 20260315, 4, 4, '2026-03-15 08:37:00', '2026-03-15 08:47:00', 0.0, 10),
    (84, 16, 121, 119, 7, 20260315, 1, 1, '2026-03-15 22:33:00', '2026-03-15 22:42:00', 5.0, 9),
    (85, 24, 105, 108, 2, 20260715, 4, 4, '2026-07-15 08:16:00', '2026-07-15 08:33:00', 0.0, 17),
    (86, 20, 105, 102, 3, 20260308, 6, 4, '2026-03-08 18:32:00', '2026-03-08 18:44:00', 0.0, 12),
    (87, 17, 107, 109, 1, 20260713, 1, 3, '2026-07-13 09:00:00', '2026-07-13 09:13:00', 5.0, 13),
    (88, 14, 105, 107, 1, 20260806, 1, 3, '2026-08-06 07:23:00', '2026-08-06 07:33:00', 5.0, 10),
    (89, 17, 110, 112, 4, 20260306, 5, 4, '2026-03-06 19:06:00', '2026-03-06 19:14:00', 0.0, 8),
    (90, 21, 103, 109, 1, 20260706, 4, 4, '2026-07-06 06:03:00', '2026-07-06 06:25:00', 0.0, 22);

use railway;
--    join queries
select 
class_name,ticket_type_key,type_name 
from dim_fare_class as f join dim_ticket_type as t 
on f.fare_class_key = t.fare_class_key;



select
 zone_name,station_code,station_name 
 from dim_station as s left join dim_zone as z 
 on s.zone_key = z.zone_key;
 
 
 
select 
passenger_name,gender,age,journey_minutes
 from fact_passenger_entry as f left join dim_passenger as d 
 on f.passenger_key = d.passenger_key;
 
 
select 
train_number,train_name,type_name,is_ac 
from dim_train as t left join dim_train_type as p 
on t.train_type_key = p.train_type_key;


SELECT 
    p.passenger_name,
    t.train_name,
    f.fare_paid
FROM fact_passenger_entry f
JOIN dim_passenger p
    ON f.passenger_key = p.passenger_key
JOIN dim_train t
    ON f.train_key = t.train_key;


-- sub Queries --
use railway;


select 
dim_passenger.passenger_name,fare_paid 
from fact_passenger_entry join dim_passenger 
on dim_passenger.passenger_key =
fact_passenger_Entry.passenger_key
 where fare_paid > (select avg(fare_paid) 
 from fact_passenger_entry);
 
 
 
select avg(fare_paid) from fact_passenger_entry;


SELECT 
    s.station_name,
    COUNT(*) AS total_entries
FROM fact_passenger_entry f
JOIN dim_station s
    ON f.entry_station_key = s.station_key
GROUP BY s.station_name
HAVING COUNT(*) = (
    SELECT MAX(station_entries)
    FROM (
        SELECT COUNT(*) AS station_entries
        FROM fact_passenger_entry
        GROUP BY entry_station_key
    ) AS station_counts
);

SELECT 
    t.train_name,
    COUNT(*) AS passenger_entries
FROM fact_passenger_entry f
JOIN dim_train t
    ON f.train_key = t.train_key
GROUP BY t.train_name
HAVING COUNT(*) > (
    SELECT AVG(train_entries)
    FROM (
        SELECT COUNT(*) AS train_entries
        FROM fact_passenger_entry
        GROUP BY train_key
    ) AS train_counts
);


SELECT 
    t.type_name,
    AVG(f.fare_paid) AS average_fare
FROM fact_passenger_entry f
JOIN dim_ticket_type t
    ON f.ticket_type_key = t.ticket_type_key
GROUP BY t.type_name
HAVING AVG(f.fare_paid) = (
    SELECT MAX(avg_fare)
    FROM (
        SELECT AVG(fare_paid) AS avg_fare
        FROM fact_passenger_entry
        GROUP BY ticket_type_key
    ) AS ticket_avg
);

SELECT 
    p.passenger_name,
    f.fare_paid
FROM fact_passenger_entry f
JOIN dim_passenger p
    ON f.passenger_key = p.passenger_key
WHERE f.fare_paid = (
    SELECT MAX(fare_paid)
    FROM fact_passenger_entry
);


-- mix all--
-- aggregate ==
SELECT 
    COUNT(*) AS total_entries,
    SUM(fare_paid) AS total_revenue,
    AVG(fare_paid) AS average_fare,
    MAX(fare_paid) AS highest_fare,
    MIN(fare_paid) AS lowest_fare
FROM fact_passenger_entry;

-- group by --
SELECT 
    ticket_type_key,
    COUNT(*) AS total_passengers,
    SUM(fare_paid) AS total_revenue
FROM fact_passenger_entry
GROUP BY ticket_type_key;

    -- having 
    SELECT 
    ticket_type_key,
    AVG(fare_paid) AS average_fare
FROM fact_passenger_entry
GROUP BY ticket_type_key
HAVING AVG(fare_paid) >20;

-- window function 
SELECT 
    passenger_key,
    fare_paid,
    RANK() OVER (ORDER BY fare_paid DESC) AS fare_rank
FROM fact_passenger_entry;

-- order by 
SELECT 
    passenger_key,
    fare_paid
FROM fact_passenger_entry
ORDER BY fare_paid DESC;
-- limit 
SELECT 
    passenger_key,
    fare_paid
FROM fact_passenger_entry
ORDER BY fare_paid DESC
LIMIT 5;
 desc dim_train_type;
;
 ;