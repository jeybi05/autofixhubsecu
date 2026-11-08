-- AutoFix Hub Database Backup (AUTO_LOGIN)
-- Generated: 2026-08-01 10:46:58

SET FOREIGN_KEY_CHECKS=0;



CREATE TABLE `announcements` (
  `announcement_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `type` enum('GLOBAL','SHOP') DEFAULT 'SHOP',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`announcement_id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `type` (`type`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO announcements VALUES("1","1","2","aray mo alam mo ha","SHOP","2026-04-05 00:37:32");
INSERT INTO announcements VALUES("2","2","3","aray mo","SHOP","2026-04-06 19:38:14");
INSERT INTO announcements VALUES("3","2","3","aray mo","SHOP","2026-04-06 19:38:15");
INSERT INTO announcements VALUES("4","1","2","olan cuteness","SHOP","2026-04-30 22:51:54");
INSERT INTO announcements VALUES("5","1","2","hihihi","SHOP","2026-04-30 22:54:00");
INSERT INTO announcements VALUES("6","1","2","alabyu","SHOP","2026-05-02 02:39:46");
INSERT INTO announcements VALUES("7","2","3","aray mo alam mo ha","SHOP","2026-05-03 07:14:05");


CREATE TABLE `appointment_services` (
  `appointment_service_id` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  PRIMARY KEY (`appointment_service_id`),
  KEY `appointment_id` (`appointment_id`),
  KEY `service_id` (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO appointment_services VALUES("1","3","1");
INSERT INTO appointment_services VALUES("2","5","1");
INSERT INTO appointment_services VALUES("3","6","1");
INSERT INTO appointment_services VALUES("4","8","1");
INSERT INTO appointment_services VALUES("5","11","1");
INSERT INTO appointment_services VALUES("6","14","1");
INSERT INTO appointment_services VALUES("7","16","1");
INSERT INTO appointment_services VALUES("8","18","1");
INSERT INTO appointment_services VALUES("9","25","1");
INSERT INTO appointment_services VALUES("10","7","10");
INSERT INTO appointment_services VALUES("11","10","10");
INSERT INTO appointment_services VALUES("12","13","13");
INSERT INTO appointment_services VALUES("13","39","14");
INSERT INTO appointment_services VALUES("14","39","9");
INSERT INTO appointment_services VALUES("15","28","18");
INSERT INTO appointment_services VALUES("16","34","18");
INSERT INTO appointment_services VALUES("17","34","20");
INSERT INTO appointment_services VALUES("18","37","19");
INSERT INTO appointment_services VALUES("19","4","2");
INSERT INTO appointment_services VALUES("20","17","2");
INSERT INTO appointment_services VALUES("21","33","20");
INSERT INTO appointment_services VALUES("22","36","20");
INSERT INTO appointment_services VALUES("23","29","20");
INSERT INTO appointment_services VALUES("24","29","19");
INSERT INTO appointment_services VALUES("25","32","22");
INSERT INTO appointment_services VALUES("27","35","25");
INSERT INTO appointment_services VALUES("28","1","3");
INSERT INTO appointment_services VALUES("29","15","6");
INSERT INTO appointment_services VALUES("30","2","7");
INSERT INTO appointment_services VALUES("31","12","7");
INSERT INTO appointment_services VALUES("32","19","8");
INSERT INTO appointment_services VALUES("35","22","9");
INSERT INTO appointment_services VALUES("36","24","9");
INSERT INTO appointment_services VALUES("38","27","9");
INSERT INTO appointment_services VALUES("39","38","9");
INSERT INTO appointment_services VALUES("40","40","9");


CREATE TABLE `appointments` (
  `appointment_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `service_id` varchar(255) DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `status` varchar(50) DEFAULT 'PENDING',
  `payment_status` varchar(20) DEFAULT 'UNPAID',
  `mechanic_id` int(11) DEFAULT NULL,
  `bay_id` int(11) DEFAULT NULL,
  `estimated_amount` decimal(10,2) DEFAULT 0.00,
  `total_estimate` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `requested_mechanic_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`appointment_id`),
  KEY `service_id` (`service_id`),
  KEY `fk_appointments_tenant_id` (`tenant_id`),
  KEY `fk_appointments_customer_id` (`customer_id`),
  KEY `fk_appointments_vehicle_id` (`vehicle_id`)
) ENGINE=MyISAM AUTO_INCREMENT=183 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO appointments VALUES("1","1","1","2","3","2026-04-17","11:00:00","COMPLETED","PAID","1","1","3000.00","0.00","2026-05-03 03:14:11","1");
INSERT INTO appointments VALUES("2","1","2","3","7","2026-04-08","10:00:00","CONFIRMED","PAID",NULL,NULL,"300.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("3","1","2","3","1","2026-03-31","08:00:00","COMPLETED","PAID",NULL,NULL,"1500.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("4","1","2","3","2","2026-03-31","08:00:00","CONFIRMED","PAID",NULL,NULL,"4000.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("5","1","4","6","1","2026-04-09","08:00:00","COMPLETED","PAID",NULL,NULL,"1500.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("6","1","6","7","1","2026-03-31","08:00:00","CANCELLED","PAID",NULL,NULL,"1500.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("7","6","13","4","10","2026-03-31","08:00:00","PENDING","PAID",NULL,"12","100.00","0.00","2026-05-03 03:14:11","0");
INSERT INTO appointments VALUES("8","1","6","7","1","2026-04-09","08:00:00","CONFIRMED","PAID",NULL,NULL,"1500.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("10","6","13","9","10","2026-04-07","11:00:00","PENDING","PAID",NULL,"12","100.00","0.00","2026-05-03 03:14:11","0");
INSERT INTO appointments VALUES("11","1","24","11","1","2026-04-14","10:00:00","PENDING","UNPAID",NULL,"0","0.00","1500.00","2026-05-03 03:14:11","0");
INSERT INTO appointments VALUES("12","1","24","11","7","2026-04-18","02:00:00","CONFIRMED","UNPAID",NULL,NULL,"0.00","300.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("13","1","1","1","13","2026-04-14","05:00:00","PENDING","UNPAID",NULL,"0","0.00","1000.00","2026-05-03 03:14:11","0");
INSERT INTO appointments VALUES("14","1","1","5","1","2026-04-23","08:00:00","COMPLETED","UNPAID","1","1","0.00","1500.00","2026-05-03 03:14:11","1");
INSERT INTO appointments VALUES("15","1","6","7","6","2026-04-30","08:00:00","CANCELLED","UNPAID",NULL,NULL,"0.00","500.00","2026-05-03 03:14:11","0");
INSERT INTO appointments VALUES("16","1","6","7","1","2026-04-09","09:00:00","CONFIRMED","UNPAID","1","1","0.00","1500.00","2026-05-03 03:14:11","1");
INSERT INTO appointments VALUES("17","1","6","7","2","2026-04-19","08:00:00","CONFIRMED","UNPAID",NULL,"0","0.00","4000.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("18","1","26","12","1","2026-04-17","08:00:00","PENDING","UNPAID",NULL,"0","0.00","1500.00","2026-05-03 03:14:11","0");
INSERT INTO appointments VALUES("19","1","26","12","8","2026-04-17","09:00:00","CONFIRMED","UNPAID",NULL,"0","0.00","3500.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("22","2","27","14","9","2026-04-20","08:00:00","CANCELLED","UNPAID",NULL,NULL,"0.00","350.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("24","2","27","14","9","2026-04-22","08:00:00","CANCELLED","UNPAID",NULL,NULL,"0.00","350.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("25","1","3","16","1","2026-04-08","01:00:00","CONFIRMED","PAID",NULL,"0","0.00","6500.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("27","2","7","18","9","2026-04-09","08:00:00","COMPLETED","UNPAID","2","4","0.00","350.00","2026-05-03 03:14:11","2");
INSERT INTO appointments VALUES("28","2","7","18","18","2026-04-08","09:00:00","COMPLETED","PAID","5",NULL,"0.00","2000.00","2026-05-03 03:14:11","5");
INSERT INTO appointments VALUES("29","2","30","21","20,19","2026-04-22","09:00:00","COMPLETED","PAID","2",NULL,"0.00","4600.00","2026-05-03 03:14:11","2");
INSERT INTO appointments VALUES("32","2","7","18","22","2026-04-30","08:00:00","CANCELLED","PAID",NULL,NULL,"0.00","700.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("33","2","7","18","20","2026-05-02","10:00:00","COMPLETED","PAID","6",NULL,"0.00","600.00","2026-05-03 03:14:11","6");
INSERT INTO appointments VALUES("34","2","7","18","18,20","2026-05-04","10:00:00","COMPLETED","PAID","5",NULL,"0.00","2600.00","2026-05-03 03:14:11","5");
INSERT INTO appointments VALUES("35","4","8","20","25","2026-05-05","11:00:00","CONFIRMED","PAID","3",NULL,"0.00","500.00","2026-05-03 03:14:11","3");
INSERT INTO appointments VALUES("36","2","7","18","20","2026-05-04","01:00:00","COMPLETED","UNPAID",NULL,NULL,"0.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("37","2","7","18","19","2026-05-04","02:00:00","COMPLETED","PAID",NULL,NULL,"4000.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("38","2","7","18","9","2026-05-07","11:00:00","CANCELLED","PAID",NULL,NULL,"350.00","0.00","2026-05-03 03:14:11",NULL);
INSERT INTO appointments VALUES("39","2","7","18","14,9","2026-05-06","10:00:00","CANCELLED","PAID",NULL,NULL,"2850.00","0.00","2026-05-04 01:33:57",NULL);
INSERT INTO appointments VALUES("40","2","7","18","9","2026-05-05","12:00:00","COMPLETED","UNPAID","8","25","350.00","0.00","2026-05-04 08:51:57","6");
INSERT INTO appointments VALUES("42","2","7","29","14","2026-05-06","10:00:00","CANCELLED","UNPAID",NULL,NULL,"2500.00","0.00","2026-05-04 19:44:07","2");
INSERT INTO appointments VALUES("43","2","7","18","19","2026-05-06","10:00:00","COMPLETED","UNPAID","8","3","4000.00","0.00","2026-05-04 19:52:17","3");
INSERT INTO appointments VALUES("44","2","7","29","19","2026-05-06","10:00:00","CANCELLED","UNPAID",NULL,NULL,"4000.00","0.00","2026-05-04 20:10:51","1");
INSERT INTO appointments VALUES("55","2","42","35","19,18,14","2026-06-25","08:00:00","COMPLETED","UNPAID","12","4","8500.00","0.00","2026-06-03 06:44:04","12");
INSERT INTO appointments VALUES("45","2","7","31","14","2026-05-11","09:00:00","COMPLETED","UNPAID","8","4","2500.00","0.00","2026-05-04 22:43:54","1");
INSERT INTO appointments VALUES("46","2","7","31","9,14,19,18","2026-05-11","08:00:00","COMPLETED","UNPAID","8","27","8850.00","0.00","2026-05-05 00:22:09","8");
INSERT INTO appointments VALUES("47","4","8","20","24","2026-05-06","09:30:00","PENDING","UNPAID","2",NULL,"1500.00","0.00","2026-05-05 03:58:03","2");
INSERT INTO appointments VALUES("48","2","7","18","9,18","2026-06-08","12:00:00","CANCELLED","UNPAID",NULL,NULL,"2350.00","0.00","2026-06-02 09:20:00","44");
INSERT INTO appointments VALUES("49","2","7","18","9","2026-06-03","08:00:00","CANCELLED","UNPAID",NULL,NULL,"350.00","0.00","2026-06-02 10:02:21","6");
INSERT INTO appointments VALUES("50","2","7","18","14","2026-06-09","08:00:00","CANCELLED","UNPAID",NULL,NULL,"2500.00","0.00","2026-06-02 10:03:03","44");
INSERT INTO appointments VALUES("51","2","7","18","9","2026-06-04","09:00:00","COMPLETED","UNPAID","12","4","350.00","0.00","2026-06-03 04:27:50","44");
INSERT INTO appointments VALUES("52","2","42","35","18,19,14","2026-06-17","08:00:00","COMPLETED","UNPAID","2","3","8500.00","0.00","2026-06-03 06:26:35","6");
INSERT INTO appointments VALUES("53","2","42","35","18,19,20,32","2026-06-27","08:00:00","CANCELLED","UNPAID",NULL,NULL,"7600.00","0.00","2026-06-03 06:28:43","6");
INSERT INTO appointments VALUES("54","2","42","35","14,18,19","2026-06-11","08:00:00","COMPLETED","UNPAID","12","3","8500.00","0.00","2026-06-03 06:40:12","12");
INSERT INTO appointments VALUES("56","2","42","35","19,18,32","2026-06-20","08:00:00","COMPLETED","UNPAID","12","3","7000.00","0.00","2026-06-03 06:48:00","6");
INSERT INTO appointments VALUES("57","2","42","35","19,18,32,22","2026-06-18","08:00:00","COMPLETED","UNPAID","12","3","7700.00","0.00","2026-06-03 06:56:30","12");
INSERT INTO appointments VALUES("58","2","42","35","9,14,18,19","2026-06-26","08:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 06:58:16","2");
INSERT INTO appointments VALUES("59","2","42","35","19","2026-06-20","08:00:00","COMPLETED","UNPAID","12","3","7900.00","0.00","2026-06-03 07:03:29","44");
INSERT INTO appointments VALUES("60","2","42","35","18","2026-06-20","08:00:00","COMPLETED","UNPAID","12","3","7900.00","0.00","2026-06-03 07:03:29","44");
INSERT INTO appointments VALUES("61","2","42","35","32","2026-06-20","08:00:00","COMPLETED","UNPAID","12","3","7900.00","0.00","2026-06-03 07:03:29","44");
INSERT INTO appointments VALUES("62","2","42","35","28","2026-06-20","08:00:00","COMPLETED","UNPAID","12","3","7900.00","0.00","2026-06-03 07:03:29","44");
INSERT INTO appointments VALUES("63","2","42","35","9","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 07:05:36","2");
INSERT INTO appointments VALUES("64","2","42","35","14","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 07:05:36","2");
INSERT INTO appointments VALUES("65","2","42","35","18","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 07:05:36","2");
INSERT INTO appointments VALUES("66","2","42","35","19","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 07:05:36","2");
INSERT INTO appointments VALUES("67","2","42","35","29","2026-06-25","08:00:00","COMPLETED","UNPAID","12","3","7800.00","0.00","2026-06-03 07:15:15","12");
INSERT INTO appointments VALUES("68","2","42","35","32","2026-06-25","08:00:00","COMPLETED","UNPAID","12","3","7800.00","0.00","2026-06-03 07:15:15","12");
INSERT INTO appointments VALUES("69","2","42","35","22","2026-06-25","08:00:00","COMPLETED","UNPAID","12","3","7800.00","0.00","2026-06-03 07:15:15","12");
INSERT INTO appointments VALUES("70","2","42","35","28","2026-06-25","08:00:00","COMPLETED","UNPAID","12","3","7800.00","0.00","2026-06-03 07:15:15","12");
INSERT INTO appointments VALUES("71","2","7","18","28","2026-06-09","09:00:00","COMPLETED","UNPAID","12","3","900.00","0.00","2026-06-03 07:53:46","6");
INSERT INTO appointments VALUES("72","2","7","18","14","2026-06-08","09:00:00","COMPLETED","UNPAID","2","4","4850.00","0.00","2026-06-03 07:55:14","6");
INSERT INTO appointments VALUES("73","2","7","18","9","2026-06-08","09:00:00","COMPLETED","UNPAID","2","4","4850.00","0.00","2026-06-03 07:55:14","6");
INSERT INTO appointments VALUES("74","2","7","18","18","2026-06-08","09:00:00","COMPLETED","UNPAID","2","4","4850.00","0.00","2026-06-03 07:55:14","6");
INSERT INTO appointments VALUES("75","2","7","18","22","2026-06-06","10:00:00","COMPLETED","UNPAID","12","3","3200.00","0.00","2026-06-03 08:10:51","12");
INSERT INTO appointments VALUES("76","2","7","18","28","2026-06-06","10:00:00","COMPLETED","UNPAID","12","3","3200.00","0.00","2026-06-03 08:10:51","12");
INSERT INTO appointments VALUES("77","2","7","18","32","2026-06-06","10:00:00","COMPLETED","UNPAID","12","3","3200.00","0.00","2026-06-03 08:10:51","12");
INSERT INTO appointments VALUES("78","2","7","18","20","2026-06-06","10:00:00","COMPLETED","UNPAID","12","3","3200.00","0.00","2026-06-03 08:10:51","12");
INSERT INTO appointments VALUES("79","2","7","36","9","2026-06-09","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 08:18:18","12");
INSERT INTO appointments VALUES("80","2","7","36","14","2026-06-09","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 08:18:18","12");
INSERT INTO appointments VALUES("81","2","7","36","18","2026-06-09","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 08:18:18","12");
INSERT INTO appointments VALUES("82","2","7","36","19","2026-06-09","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 08:18:18","12");
INSERT INTO appointments VALUES("83","2","42","35","14","2026-06-17","08:00:00","COMPLETED","UNPAID","2","3","8500.00","0.00","2026-06-03 08:50:17","6");
INSERT INTO appointments VALUES("84","2","42","35","18","2026-06-17","08:00:00","COMPLETED","UNPAID","2","3","8500.00","0.00","2026-06-03 08:50:17","6");
INSERT INTO appointments VALUES("85","2","42","35","19","2026-06-17","08:00:00","COMPLETED","UNPAID","2","3","8500.00","0.00","2026-06-03 08:50:17","6");
INSERT INTO appointments VALUES("86","2","44","37","9","2026-06-08","08:00:00","COMPLETED","UNPAID","2","3","4850.00","0.00","2026-06-03 09:35:21","2");
INSERT INTO appointments VALUES("87","2","44","37","14","2026-06-08","08:00:00","COMPLETED","UNPAID","2","3","4850.00","0.00","2026-06-03 09:35:21","2");
INSERT INTO appointments VALUES("88","2","44","37","18","2026-06-08","08:00:00","COMPLETED","UNPAID","2","3","4850.00","0.00","2026-06-03 09:35:21","2");
INSERT INTO appointments VALUES("89","2","44","37","20","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","3200.00","0.00","2026-06-03 10:48:23","44");
INSERT INTO appointments VALUES("90","2","44","37","32","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","3200.00","0.00","2026-06-03 10:48:23","44");
INSERT INTO appointments VALUES("91","2","44","37","22","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","3200.00","0.00","2026-06-03 10:48:23","44");
INSERT INTO appointments VALUES("92","2","44","37","28","2026-06-12","08:00:00","COMPLETED","UNPAID","2","3","3200.00","0.00","2026-06-03 10:48:23","44");
INSERT INTO appointments VALUES("93","2","44","37","9","2026-06-09","10:00:00","PENDING","UNPAID","44",NULL,"9450.00","0.00","2026-06-03 10:59:03","44");
INSERT INTO appointments VALUES("94","2","44","37","14","2026-06-09","10:00:00","PENDING","UNPAID","44",NULL,"9450.00","0.00","2026-06-03 10:59:03","44");
INSERT INTO appointments VALUES("95","2","44","37","18","2026-06-09","10:00:00","PENDING","UNPAID","44",NULL,"9450.00","0.00","2026-06-03 10:59:03","44");
INSERT INTO appointments VALUES("96","2","44","37","19","2026-06-09","10:00:00","PENDING","UNPAID","44",NULL,"9450.00","0.00","2026-06-03 10:59:03","44");
INSERT INTO appointments VALUES("97","2","44","37","20","2026-06-09","10:00:00","PENDING","UNPAID","44",NULL,"9450.00","0.00","2026-06-03 10:59:03","44");
INSERT INTO appointments VALUES("98","2","44","37","9","2026-06-10","08:00:00","COMPLETED","UNPAID","2","4","4850.00","0.00","2026-06-03 10:59:43","6");
INSERT INTO appointments VALUES("99","2","44","37","14","2026-06-10","08:00:00","COMPLETED","UNPAID","2","4","4850.00","0.00","2026-06-03 10:59:43","6");
INSERT INTO appointments VALUES("100","2","44","37","18","2026-06-10","08:00:00","COMPLETED","UNPAID","2","4","4850.00","0.00","2026-06-03 10:59:43","6");
INSERT INTO appointments VALUES("101","2","44","37","9","2026-06-11","11:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:07","6");
INSERT INTO appointments VALUES("102","2","44","37","14","2026-06-11","11:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:07","6");
INSERT INTO appointments VALUES("103","2","44","37","18","2026-06-11","11:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:07","6");
INSERT INTO appointments VALUES("104","2","44","37","19","2026-06-11","11:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:07","6");
INSERT INTO appointments VALUES("105","2","44","37","14","2026-06-13","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:26","6");
INSERT INTO appointments VALUES("106","2","44","37","18","2026-06-13","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:26","6");
INSERT INTO appointments VALUES("107","2","44","37","9","2026-06-13","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:26","6");
INSERT INTO appointments VALUES("108","2","44","37","19","2026-06-13","08:00:00","COMPLETED","UNPAID","12","3","8850.00","0.00","2026-06-03 11:00:26","6");
INSERT INTO appointments VALUES("109","2","44","37","9","2026-06-08","09:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 11:01:26","6");
INSERT INTO appointments VALUES("110","2","44","37","14","2026-06-08","09:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 11:01:26","6");
INSERT INTO appointments VALUES("111","2","44","37","18","2026-06-08","09:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 11:01:26","6");
INSERT INTO appointments VALUES("112","2","44","37","19","2026-06-08","09:00:00","COMPLETED","UNPAID","2","3","8850.00","0.00","2026-06-03 11:01:26","6");
INSERT INTO appointments VALUES("113","2","42","35","9","2026-06-19","08:00:00","COMPLETED","UNPAID","2","3","4850.00","0.00","2026-06-03 12:07:22","2");
INSERT INTO appointments VALUES("114","2","42","35","14","2026-06-19","08:00:00","COMPLETED","UNPAID","2","3","4850.00","0.00","2026-06-03 12:07:22","2");
INSERT INTO appointments VALUES("115","2","42","35","18","2026-06-19","08:00:00","COMPLETED","UNPAID","2","3","4850.00","0.00","2026-06-03 12:07:22","2");
INSERT INTO appointments VALUES("116","2","42","35","18","2026-06-19","08:00:00","COMPLETED","UNPAID","2","3","6000.00","0.00","2026-06-03 12:34:19","2");
INSERT INTO appointments VALUES("117","2","42","35","19","2026-06-19","08:00:00","COMPLETED","UNPAID","2","3","6000.00","0.00","2026-06-03 12:34:19","2");
INSERT INTO appointments VALUES("118","2","42","35","32","2026-06-26","08:00:00","COMPLETED","UNPAID","2","3","1600.00","0.00","2026-06-03 12:35:36","6");
INSERT INTO appointments VALUES("119","2","42","35","20","2026-06-26","08:00:00","COMPLETED","UNPAID","2","3","1600.00","0.00","2026-06-03 12:35:36","6");
INSERT INTO appointments VALUES("120","2","42","35","32","2026-06-25","08:00:00","COMPLETED","UNPAID","12","3","1000.00","0.00","2026-06-03 12:35:54","6");
INSERT INTO appointments VALUES("121","2","42","35","18","2026-06-15","08:00:00","COMPLETED","UNPAID","12","3","6000.00","0.00","2026-06-03 12:42:15","6");
INSERT INTO appointments VALUES("122","2","42","35","19","2026-06-15","08:00:00","COMPLETED","UNPAID","12","3","6000.00","0.00","2026-06-03 12:42:15","6");
INSERT INTO appointments VALUES("123","2","42","35","20","2026-06-08","08:00:00","COMPLETED","UNPAID","2","4","5800.00","0.00","2026-06-03 12:42:52","6");
INSERT INTO appointments VALUES("124","2","42","35","29","2026-06-08","08:00:00","COMPLETED","UNPAID","2","4","5800.00","0.00","2026-06-03 12:42:52","6");
INSERT INTO appointments VALUES("125","2","42","35","18","2026-06-25","08:00:00","COMPLETED","UNPAID","12","3","6000.00","0.00","2026-06-03 12:50:10","12");
INSERT INTO appointments VALUES("126","2","42","35","19","2026-06-25","08:00:00","COMPLETED","UNPAID","12","3","6000.00","0.00","2026-06-03 12:50:10","12");
INSERT INTO appointments VALUES("127","2","42","35","9","2026-06-19","08:00:00","COMPLETED","UNPAID","2","3","350.00","0.00","2026-06-03 12:50:29","6");
INSERT INTO appointments VALUES("128","2","42","35","19","2026-06-26","08:00:00","CANCELLED","UNPAID",NULL,NULL,"4000.00","0.00","2026-06-03 12:54:12","6");
INSERT INTO appointments VALUES("129","2","42","35","18","2026-06-26","08:00:00","CANCELLED","UNPAID",NULL,NULL,"2000.00","0.00","2026-06-03 12:54:26","44");
INSERT INTO appointments VALUES("132","2","42","35","29","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","6100.00","0.00","2026-06-03 13:16:33","6");
INSERT INTO appointments VALUES("130","2","42","35","9","2026-06-08","08:00:00","COMPLETED","UNPAID","12","3","350.00","0.00","2026-06-03 13:13:57","12");
INSERT INTO appointments VALUES("131","2","42","35","19","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","4000.00","0.00","2026-06-03 13:14:14","6");
INSERT INTO appointments VALUES("133","2","42","35","28","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","6100.00","0.00","2026-06-03 13:16:33","6");
INSERT INTO appointments VALUES("134","2","42","35","19","2026-06-23","08:00:00","COMPLETED","UNPAID","12","3","8500.00","0.00","2026-06-03 13:17:14","6");
INSERT INTO appointments VALUES("135","2","42","35","18","2026-06-23","08:00:00","COMPLETED","UNPAID","12","3","8500.00","0.00","2026-06-03 13:17:14","6");
INSERT INTO appointments VALUES("136","2","42","35","14","2026-06-23","08:00:00","COMPLETED","UNPAID","12","3","8500.00","0.00","2026-06-03 13:17:14","6");
INSERT INTO appointments VALUES("137","2","42","35","32","2026-06-30","08:00:00","COMPLETED","UNPAID","12","3","1700.00","0.00","2026-06-03 13:17:31","6");
INSERT INTO appointments VALUES("138","2","42","35","22","2026-06-30","08:00:00","COMPLETED","UNPAID","12","3","1700.00","0.00","2026-06-03 13:17:31","6");
INSERT INTO appointments VALUES("139","2","42","35","19","2026-06-22","08:00:00","COMPLETED","UNPAID","2","3","4000.00","0.00","2026-06-03 13:25:45","2");
INSERT INTO appointments VALUES("140","2","42","35","14","2026-06-19","08:00:00","COMPLETED","UNPAID","2","3","2500.00","0.00","2026-06-03 13:26:08","6");
INSERT INTO appointments VALUES("141","2","42","35","14","2026-06-18","08:00:00","COMPLETED","UNPAID","12","3","8500.00","0.00","2026-06-03 13:27:53","6");
INSERT INTO appointments VALUES("142","2","42","35","18","2026-06-18","08:00:00","COMPLETED","UNPAID","12","3","8500.00","0.00","2026-06-03 13:27:53","6");
INSERT INTO appointments VALUES("143","2","42","35","19","2026-06-18","08:00:00","COMPLETED","UNPAID","12","3","8500.00","0.00","2026-06-03 13:27:53","6");
INSERT INTO appointments VALUES("144","2","42","35","32","2026-06-15","08:00:00","COMPLETED","UNPAID","2","3","1000.00","0.00","2026-06-03 13:28:10","2");
INSERT INTO appointments VALUES("145","2","42","35","28","2026-06-11","08:00:00","COMPLETED","UNPAID","12","3","900.00","0.00","2026-06-03 13:28:28","6");
INSERT INTO appointments VALUES("146","2","42","35","9","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("147","2","42","35","14","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("148","2","42","35","18","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("149","2","42","35","19","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("150","2","42","35","20","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("151","2","42","35","32","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("152","2","42","35","22","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("153","2","42","35","28","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("154","2","42","35","29","2026-06-16","08:00:00","COMPLETED","UNPAID","12","3","17250.00","0.00","2026-06-03 13:40:45","6");
INSERT INTO appointments VALUES("155","2","42","35","18","2026-06-22","08:00:00","COMPLETED","UNPAID","12","4","2000.00","0.00","2026-06-03 14:11:01","12");
INSERT INTO appointments VALUES("156","2","7","36","28","2026-06-15","08:00:00","COMPLETED","UNPAID","2","3","7800.00","0.00","2026-06-03 17:49:33","6");
INSERT INTO appointments VALUES("157","2","7","36","29","2026-06-15","08:00:00","COMPLETED","UNPAID","2","3","7800.00","0.00","2026-06-03 17:49:33","6");
INSERT INTO appointments VALUES("158","2","7","36","32","2026-06-15","08:00:00","COMPLETED","UNPAID","2","3","7800.00","0.00","2026-06-03 17:49:33","6");
INSERT INTO appointments VALUES("159","2","7","36","22","2026-06-15","08:00:00","COMPLETED","UNPAID","2","3","7800.00","0.00","2026-06-03 17:49:33","6");
INSERT INTO appointments VALUES("160","2","44","37","18","2026-06-08","08:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 18:03:48","44");
INSERT INTO appointments VALUES("161","2","44","37","19","2026-06-08","08:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 18:03:48","44");
INSERT INTO appointments VALUES("162","2","44","37","14","2026-06-08","08:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 18:03:48","44");
INSERT INTO appointments VALUES("163","2","44","37","33","2026-06-08","08:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 18:03:48","44");
INSERT INTO appointments VALUES("164","2","44","37","33","2026-06-05","08:00:00","PENDING","UNPAID","6",NULL,"9250.00","0.00","2026-06-03 20:55:47","6");
INSERT INTO appointments VALUES("165","2","44","37","14","2026-06-05","08:00:00","PENDING","UNPAID","6",NULL,"9250.00","0.00","2026-06-03 20:55:47","6");
INSERT INTO appointments VALUES("166","2","44","37","18","2026-06-05","08:00:00","PENDING","UNPAID","6",NULL,"9250.00","0.00","2026-06-03 20:55:47","6");
INSERT INTO appointments VALUES("167","2","44","37","19","2026-06-05","08:00:00","PENDING","UNPAID","6",NULL,"9250.00","0.00","2026-06-03 20:55:47","6");
INSERT INTO appointments VALUES("168","2","44","37","18","2026-06-05","08:00:00","PENDING","UNPAID","44",NULL,"9100.00","0.00","2026-06-03 20:56:10","44");
INSERT INTO appointments VALUES("169","2","44","37","19","2026-06-05","08:00:00","PENDING","UNPAID","44",NULL,"9100.00","0.00","2026-06-03 20:56:10","44");
INSERT INTO appointments VALUES("170","2","44","37","14","2026-06-05","08:00:00","PENDING","UNPAID","44",NULL,"9100.00","0.00","2026-06-03 20:56:10","44");
INSERT INTO appointments VALUES("171","2","44","37","20","2026-06-05","08:00:00","PENDING","UNPAID","44",NULL,"9100.00","0.00","2026-06-03 20:56:10","44");
INSERT INTO appointments VALUES("172","2","44","37","28","2026-06-06","08:00:00","PENDING","UNPAID","6",NULL,"7800.00","0.00","2026-06-03 20:56:36","6");
INSERT INTO appointments VALUES("173","2","44","37","22","2026-06-06","08:00:00","PENDING","UNPAID","6",NULL,"7800.00","0.00","2026-06-03 20:56:36","6");
INSERT INTO appointments VALUES("174","2","44","37","29","2026-06-06","08:00:00","PENDING","UNPAID","6",NULL,"7800.00","0.00","2026-06-03 20:56:36","6");
INSERT INTO appointments VALUES("175","2","44","37","32","2026-06-06","08:00:00","PENDING","UNPAID","6",NULL,"7800.00","0.00","2026-06-03 20:56:36","6");
INSERT INTO appointments VALUES("176","2","44","37","28","2026-06-09","08:00:00","PENDING","UNPAID","6",NULL,"2600.00","0.00","2026-06-03 20:56:56","6");
INSERT INTO appointments VALUES("177","2","44","37","22","2026-06-09","08:00:00","PENDING","UNPAID","6",NULL,"2600.00","0.00","2026-06-03 20:56:56","6");
INSERT INTO appointments VALUES("178","2","44","37","32","2026-06-09","08:00:00","PENDING","UNPAID","6",NULL,"2600.00","0.00","2026-06-03 20:56:56","6");
INSERT INTO appointments VALUES("179","2","44","37","33","2026-06-08","10:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 21:45:57","6");
INSERT INTO appointments VALUES("180","2","44","37","14","2026-06-08","10:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 21:45:57","6");
INSERT INTO appointments VALUES("181","2","44","37","18","2026-06-08","10:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 21:45:57","6");
INSERT INTO appointments VALUES("182","2","44","37","19","2026-06-08","10:00:00","COMPLETED","UNPAID","2","3","9250.00","0.00","2026-06-03 21:45:57","6");


CREATE TABLE `audit_logs` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `activity_type` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`),
  KEY `fk_audit_logs_tenant_id` (`tenant_id`),
  KEY `fk_audit_logs_user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=1359 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO audit_logs VALUES("68",NULL,NULL,NULL,"SECURITY","Platform Audit Trail purged by Super Admin","2026-03-23 09:55:43");
INSERT INTO audit_logs VALUES("69",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 10:03:19");
INSERT INTO audit_logs VALUES("70","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-23 10:23:13");
INSERT INTO audit_logs VALUES("71",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 10:25:10");
INSERT INTO audit_logs VALUES("72","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-23 10:46:34");
INSERT INTO audit_logs VALUES("73","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-23 10:46:38");
INSERT INTO audit_logs VALUES("74","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-23 10:46:57");
INSERT INTO audit_logs VALUES("75","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-23 10:47:18");
INSERT INTO audit_logs VALUES("76","7",NULL,NULL,"REGISTRATION","New Tenant Registered: Piere Shop","2026-03-23 11:01:22");
INSERT INTO audit_logs VALUES("77","7","16",NULL,"AUTH","User Piere  Kups (OWNER) logged in to system","2026-03-23 11:01:50");
INSERT INTO audit_logs VALUES("78","7","16",NULL,"AUTH","User Piere  Kups logged out from Piere Shop","2026-03-23 11:02:23");
INSERT INTO audit_logs VALUES("79",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 11:02:36");
INSERT INTO audit_logs VALUES("80",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 11:14:39");
INSERT INTO audit_logs VALUES("81","7","16",NULL,"AUTH","User Piere  Kups (OWNER) logged in to system","2026-03-23 11:14:56");
INSERT INTO audit_logs VALUES("82","7","16",NULL,"AUTH","User Piere  Kups logged out from Piere Shop","2026-03-23 11:15:11");
INSERT INTO audit_logs VALUES("83",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 11:15:25");
INSERT INTO audit_logs VALUES("84","8",NULL,NULL,"REGISTRATION","New Tenant Registered: Argem Shop","2026-03-23 11:27:59");
INSERT INTO audit_logs VALUES("85","8","17",NULL,"AUTH","User Argem Tiangco (OWNER) logged in to system","2026-03-23 11:28:13");
INSERT INTO audit_logs VALUES("86","8","17",NULL,"AUTH","User Argem Tiangco logged out from Argem Shop","2026-03-23 11:28:17");
INSERT INTO audit_logs VALUES("87",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 11:28:25");
INSERT INTO audit_logs VALUES("88",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Argem Shop (ID: 8) status to SUSPENDED","2026-03-23 11:29:31");
INSERT INTO audit_logs VALUES("89",NULL,NULL,NULL,"CRUD","Changed tenant 8 status to suspended","2026-03-23 11:29:31");
INSERT INTO audit_logs VALUES("90",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Argem Shop (ID: 8) status to ACTIVE","2026-03-23 11:29:56");
INSERT INTO audit_logs VALUES("91",NULL,NULL,NULL,"CRUD","Changed tenant 8 status to active","2026-03-23 11:29:56");
INSERT INTO audit_logs VALUES("92",NULL,NULL,NULL,"SYSTEM","Full system backup generated: backup_2026-03-24_03-00-37.sql (0.13 KB)","2026-03-23 12:00:36");
INSERT INTO audit_logs VALUES("93","9",NULL,NULL,"REGISTRATION","New Tenant Registered: Harvey Shop","2026-03-23 12:05:06");
INSERT INTO audit_logs VALUES("94",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 12:05:46");
INSERT INTO audit_logs VALUES("95",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Harvey Shop","2026-03-23 12:15:55");
INSERT INTO audit_logs VALUES("96",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Harvey Shop","2026-03-23 12:18:58");
INSERT INTO audit_logs VALUES("97","9","18",NULL,"AUTH","User Harvey The Man (OWNER) logged in to system","2026-03-23 12:20:32");
INSERT INTO audit_logs VALUES("98","9","18",NULL,"AUTH","User Harvey The Man logged out from Harvey Shop","2026-03-23 12:20:36");
INSERT INTO audit_logs VALUES("99",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 12:20:42");
INSERT INTO audit_logs VALUES("100",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Harvey Shop","2026-03-23 12:23:14");
INSERT INTO audit_logs VALUES("101",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Harvey Shop","2026-03-23 12:24:34");
INSERT INTO audit_logs VALUES("102",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-23 12:33:58");
INSERT INTO audit_logs VALUES("103",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-03-23 12:33:58");
INSERT INTO audit_logs VALUES("104",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-23 12:34:15");
INSERT INTO audit_logs VALUES("105",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-23 12:34:16");
INSERT INTO audit_logs VALUES("106",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 18:15:09");
INSERT INTO audit_logs VALUES("107",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 18:17:53");
INSERT INTO audit_logs VALUES("108",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-23 18:19:03");
INSERT INTO audit_logs VALUES("109",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-03-23 18:19:04");
INSERT INTO audit_logs VALUES("110",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-23 18:19:15");
INSERT INTO audit_logs VALUES("111",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-23 18:19:16");
INSERT INTO audit_logs VALUES("112",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 19:35:02");
INSERT INTO audit_logs VALUES("113",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 19:44:42");
INSERT INTO audit_logs VALUES("114",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:20:37");
INSERT INTO audit_logs VALUES("115",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:23:49");
INSERT INTO audit_logs VALUES("116",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:25:23");
INSERT INTO audit_logs VALUES("117",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:31:20");
INSERT INTO audit_logs VALUES("118",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-23 20:37:38");
INSERT INTO audit_logs VALUES("119",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-03-23 20:37:38");
INSERT INTO audit_logs VALUES("120",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-23 20:38:12");
INSERT INTO audit_logs VALUES("121",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-23 20:38:12");
INSERT INTO audit_logs VALUES("122",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:42:46");
INSERT INTO audit_logs VALUES("123",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:50:33");
INSERT INTO audit_logs VALUES("124",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:51:11");
INSERT INTO audit_logs VALUES("125",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-23 20:53:04");
INSERT INTO audit_logs VALUES("126",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-23 20:53:04");
INSERT INTO audit_logs VALUES("127",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:53:18");
INSERT INTO audit_logs VALUES("128",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-23 20:53:31");
INSERT INTO audit_logs VALUES("129",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-23 20:53:31");
INSERT INTO audit_logs VALUES("130",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:53:44");
INSERT INTO audit_logs VALUES("131",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:55:17");
INSERT INTO audit_logs VALUES("132",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-23 20:55:32");
INSERT INTO audit_logs VALUES("133",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-23 20:55:32");
INSERT INTO audit_logs VALUES("134",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:55:42");
INSERT INTO audit_logs VALUES("135",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-23 20:56:29");
INSERT INTO audit_logs VALUES("136",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-23 20:56:29");
INSERT INTO audit_logs VALUES("137",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:56:41");
INSERT INTO audit_logs VALUES("138",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 20:57:18");
INSERT INTO audit_logs VALUES("139",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 21:06:52");
INSERT INTO audit_logs VALUES("140",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-23 21:07:12");
INSERT INTO audit_logs VALUES("141",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-23 21:07:12");
INSERT INTO audit_logs VALUES("142",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 21:07:46");
INSERT INTO audit_logs VALUES("143",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 21:09:05");
INSERT INTO audit_logs VALUES("144",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-23 21:12:26");
INSERT INTO audit_logs VALUES("145",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-23 21:12:26");
INSERT INTO audit_logs VALUES("146",NULL,"1",NULL,"AUTH","User Main Admin (SUPER_ADMIN) logged in to system","2026-03-23 21:12:54");
INSERT INTO audit_logs VALUES("147",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-23 21:13:07");
INSERT INTO audit_logs VALUES("148",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-23 21:13:07");
INSERT INTO audit_logs VALUES("149",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 21:13:18");
INSERT INTO audit_logs VALUES("150","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-23 21:14:40");
INSERT INTO audit_logs VALUES("151","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-23 21:14:43");
INSERT INTO audit_logs VALUES("152",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 21:18:41");
INSERT INTO audit_logs VALUES("153","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-23 22:34:59");
INSERT INTO audit_logs VALUES("154","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-23 22:50:57");
INSERT INTO audit_logs VALUES("155","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-23 22:50:57");
INSERT INTO audit_logs VALUES("156","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-23 22:51:19");
INSERT INTO audit_logs VALUES("157","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-23 22:51:19");
INSERT INTO audit_logs VALUES("158","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-23 22:51:39");
INSERT INTO audit_logs VALUES("159","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-23 22:51:40");
INSERT INTO audit_logs VALUES("160","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-23 22:51:49");
INSERT INTO audit_logs VALUES("161","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-23 22:51:50");
INSERT INTO audit_logs VALUES("162","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-23 22:52:13");
INSERT INTO audit_logs VALUES("163","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-23 22:52:13");
INSERT INTO audit_logs VALUES("164","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-23 22:52:49");
INSERT INTO audit_logs VALUES("165",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 22:54:20");
INSERT INTO audit_logs VALUES("166",NULL,NULL,NULL,"SYSTEM","Full system backup generated: backup_2026-03-24_13-54-54.sql (0.13 KB)","2026-03-23 22:54:54");
INSERT INTO audit_logs VALUES("167",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-23 23:38:23");
INSERT INTO audit_logs VALUES("168",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 00:35:40");
INSERT INTO audit_logs VALUES("169",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-24 00:36:48");
INSERT INTO audit_logs VALUES("170",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-03-24 00:36:48");
INSERT INTO audit_logs VALUES("171",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-24 00:37:22");
INSERT INTO audit_logs VALUES("172",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-24 00:37:22");
INSERT INTO audit_logs VALUES("173",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 00:38:21");
INSERT INTO audit_logs VALUES("174",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-24 00:38:51");
INSERT INTO audit_logs VALUES("175",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-03-24 00:38:52");
INSERT INTO audit_logs VALUES("176",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-24 00:39:03");
INSERT INTO audit_logs VALUES("177",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-24 00:39:04");
INSERT INTO audit_logs VALUES("178",NULL,NULL,NULL,"SYSTEM","Full system backup generated: backup_2026-03-24_15-42-52.sql (0.13 KB)","2026-03-24 00:42:52");
INSERT INTO audit_logs VALUES("179","10",NULL,NULL,"REGISTRATION","New Tenant Registered: Manila ","2026-03-24 00:44:57");
INSERT INTO audit_logs VALUES("180",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 00:45:44");
INSERT INTO audit_logs VALUES("181",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Manila ","2026-03-24 00:46:09");
INSERT INTO audit_logs VALUES("182","11",NULL,NULL,"REGISTRATION","New Tenant Registered: baguio","2026-03-24 00:49:30");
INSERT INTO audit_logs VALUES("183",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 00:49:44");
INSERT INTO audit_logs VALUES("184",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: baguio","2026-03-24 00:49:50");
INSERT INTO audit_logs VALUES("185","11","20",NULL,"AUTH","User olan (OWNER) logged in to system","2026-03-24 00:50:05");
INSERT INTO audit_logs VALUES("186","11","20",NULL,"AUTH","User olan logged out from baguio","2026-03-24 00:50:10");
INSERT INTO audit_logs VALUES("187","11","20",NULL,"AUTH","User olan (OWNER) logged in to system","2026-03-24 00:50:20");
INSERT INTO audit_logs VALUES("188","11","20",NULL,"INFO","Staff olan updated shop settings/branding","2026-03-24 00:50:31");
INSERT INTO audit_logs VALUES("189","11","20",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-24 00:50:32");
INSERT INTO audit_logs VALUES("190",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 00:51:22");
INSERT INTO audit_logs VALUES("191",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-24 00:52:52");
INSERT INTO audit_logs VALUES("192",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-24 00:52:52");
INSERT INTO audit_logs VALUES("193",NULL,"1",NULL,"AUTH","User Main Admin (SUPER_ADMIN) logged in to system","2026-03-24 00:53:04");
INSERT INTO audit_logs VALUES("194",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-03-24 00:53:15");
INSERT INTO audit_logs VALUES("195",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-03-24 00:53:15");
INSERT INTO audit_logs VALUES("196",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 00:53:27");
INSERT INTO audit_logs VALUES("197",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-24 00:59:10");
INSERT INTO audit_logs VALUES("198",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-03-24 00:59:11");
INSERT INTO audit_logs VALUES("199",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-24 00:59:20");
INSERT INTO audit_logs VALUES("200",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-24 00:59:21");
INSERT INTO audit_logs VALUES("201",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:00:26");
INSERT INTO audit_logs VALUES("202",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-24 01:08:38");
INSERT INTO audit_logs VALUES("203",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:09:16");
INSERT INTO audit_logs VALUES("204",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-24 01:09:37");
INSERT INTO audit_logs VALUES("205",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-24 01:09:37");
INSERT INTO audit_logs VALUES("206","12",NULL,NULL,"REGISTRATION","New Tenant Registered: Kyle Shop","2026-03-24 01:10:59");
INSERT INTO audit_logs VALUES("207",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:11:23");
INSERT INTO audit_logs VALUES("208",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Kyle Shop","2026-03-24 01:11:35");
INSERT INTO audit_logs VALUES("209","12","21",NULL,"AUTH","User kyle jio (OWNER) logged in to system","2026-03-24 01:12:09");
INSERT INTO audit_logs VALUES("210","12","21",NULL,"AUTH","User kyle jio logged out from Kyle Shop","2026-03-24 01:12:30");
INSERT INTO audit_logs VALUES("211",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:14:19");
INSERT INTO audit_logs VALUES("212","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-24 01:14:53");
INSERT INTO audit_logs VALUES("213","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-24 01:15:06");
INSERT INTO audit_logs VALUES("214","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-24 01:15:06");
INSERT INTO audit_logs VALUES("215","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-24 01:15:12");
INSERT INTO audit_logs VALUES("216","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-24 01:16:48");
INSERT INTO audit_logs VALUES("217","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-24 01:17:02");
INSERT INTO audit_logs VALUES("218",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:21:29");
INSERT INTO audit_logs VALUES("219",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:29:36");
INSERT INTO audit_logs VALUES("220",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:36:36");
INSERT INTO audit_logs VALUES("221",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:45:11");
INSERT INTO audit_logs VALUES("222",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-03-24 01:46:24");
INSERT INTO audit_logs VALUES("223",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-03-24 01:46:25");
INSERT INTO audit_logs VALUES("224",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-03-24 01:46:41");
INSERT INTO audit_logs VALUES("225",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-03-24 01:46:42");
INSERT INTO audit_logs VALUES("226","13",NULL,NULL,"REGISTRATION","New Tenant Registered: Baliwg","2026-03-24 01:47:54");
INSERT INTO audit_logs VALUES("227",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:48:11");
INSERT INTO audit_logs VALUES("228",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Baliwg","2026-03-24 01:48:21");
INSERT INTO audit_logs VALUES("229","13","22",NULL,"AUTH","User jb (OWNER) logged in to system","2026-03-24 01:48:51");
INSERT INTO audit_logs VALUES("230","13","22",NULL,"INFO","Staff jb updated shop settings/branding","2026-03-24 01:49:05");
INSERT INTO audit_logs VALUES("231","13","22",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-24 01:49:06");
INSERT INTO audit_logs VALUES("232",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-24 01:54:45");
INSERT INTO audit_logs VALUES("233",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-03-24 01:54:56");
INSERT INTO audit_logs VALUES("234",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-03-24 01:55:41");
INSERT INTO audit_logs VALUES("235",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 01:55:41");
INSERT INTO audit_logs VALUES("236",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-03-24 01:55:53");
INSERT INTO audit_logs VALUES("237",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 01:55:53");
INSERT INTO audit_logs VALUES("238",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: PRO (ID: 2)","2026-03-24 01:56:16");
INSERT INTO audit_logs VALUES("239",NULL,NULL,NULL,"CRUD","Plan \'PRO\' updated in DB","2026-03-24 01:56:17");
INSERT INTO audit_logs VALUES("240",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-03-24 01:56:27");
INSERT INTO audit_logs VALUES("241",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 01:56:28");
INSERT INTO audit_logs VALUES("242",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: ENTERPRISE (ID: 3)","2026-03-24 01:56:39");
INSERT INTO audit_logs VALUES("243",NULL,NULL,NULL,"CRUD","Plan \'ENTERPRISE\' updated in DB","2026-03-24 01:56:40");
INSERT INTO audit_logs VALUES("244",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-03-24 01:56:49");
INSERT INTO audit_logs VALUES("245",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 01:56:49");
INSERT INTO audit_logs VALUES("246",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-03-24 01:57:10");
INSERT INTO audit_logs VALUES("247",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 01:57:10");
INSERT INTO audit_logs VALUES("248",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: PRO (ID: 2)","2026-03-24 01:57:28");
INSERT INTO audit_logs VALUES("249",NULL,NULL,NULL,"CRUD","Plan \'PRO\' updated in DB","2026-03-24 01:57:28");
INSERT INTO audit_logs VALUES("250",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: nigga (ID: 2)","2026-03-24 01:59:36");
INSERT INTO audit_logs VALUES("251",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: nigga (ID: 2)","2026-03-24 01:59:36");
INSERT INTO audit_logs VALUES("252",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: nigga (ID: 2)","2026-03-24 01:59:36");
INSERT INTO audit_logs VALUES("253",NULL,NULL,NULL,"CRUD","Plan \'nigga\' updated in DB","2026-03-24 01:59:36");
INSERT INTO audit_logs VALUES("254",NULL,NULL,NULL,"CRUD","Plan \'nigga\' updated in DB","2026-03-24 01:59:36");
INSERT INTO audit_logs VALUES("255",NULL,NULL,NULL,"CRUD","Plan \'nigga\' updated in DB","2026-03-24 01:59:36");
INSERT INTO audit_logs VALUES("256",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-03-24 01:59:58");
INSERT INTO audit_logs VALUES("257",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 01:59:58");
INSERT INTO audit_logs VALUES("258",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: PRO (ID: 1)","2026-03-24 02:00:17");
INSERT INTO audit_logs VALUES("259",NULL,NULL,NULL,"CRUD","Plan \'PRO\' updated in DB","2026-03-24 02:00:17");
INSERT INTO audit_logs VALUES("260",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-03-24 02:00:28");
INSERT INTO audit_logs VALUES("261",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 02:00:28");
INSERT INTO audit_logs VALUES("262",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-03-24 02:00:37");
INSERT INTO audit_logs VALUES("263",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 02:00:38");
INSERT INTO audit_logs VALUES("264",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: PRO (ID: 1)","2026-03-24 02:00:53");
INSERT INTO audit_logs VALUES("265",NULL,NULL,NULL,"CRUD","Plan \'PRO\' updated in DB","2026-03-24 02:00:53");
INSERT INTO audit_logs VALUES("266",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: ENTERPRISE (ID: 3)","2026-03-24 02:01:00");
INSERT INTO audit_logs VALUES("267",NULL,NULL,NULL,"CRUD","Plan \'ENTERPRISE\' updated in DB","2026-03-24 02:01:00");
INSERT INTO audit_logs VALUES("268",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-03-24 02:01:20");
INSERT INTO audit_logs VALUES("269",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-03-24 02:01:20");
INSERT INTO audit_logs VALUES("270",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: PRO (ID: 1)","2026-03-24 02:01:28");
INSERT INTO audit_logs VALUES("271",NULL,NULL,NULL,"CRUD","Plan \'PRO\' updated in DB","2026-03-24 02:01:28");
INSERT INTO audit_logs VALUES("272",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: PRO (ID: 1)","2026-03-24 02:01:48");
INSERT INTO audit_logs VALUES("273",NULL,NULL,NULL,"CRUD","Plan \'PRO\' updated in DB","2026-03-24 02:01:48");
INSERT INTO audit_logs VALUES("274",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: ENTERPRISE (ID: 3)","2026-03-24 02:01:58");
INSERT INTO audit_logs VALUES("275",NULL,NULL,NULL,"CRUD","Plan \'ENTERPRISE\' updated in DB","2026-03-24 02:01:58");
INSERT INTO audit_logs VALUES("276",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-28 05:14:32");
INSERT INTO audit_logs VALUES("277",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-28 05:15:35");
INSERT INTO audit_logs VALUES("278",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-28 21:14:54");
INSERT INTO audit_logs VALUES("279","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-28 21:15:45");
INSERT INTO audit_logs VALUES("280","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-28 22:45:11");
INSERT INTO audit_logs VALUES("281","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-03-28 22:45:23");
INSERT INTO audit_logs VALUES("282","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-28 22:45:54");
INSERT INTO audit_logs VALUES("283","2","7",NULL,"AUTH","User Brent Campos logged out from EliteDrive Auto Repair","2026-03-28 23:02:56");
INSERT INTO audit_logs VALUES("284",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-28 23:03:02");
INSERT INTO audit_logs VALUES("285","6","15",NULL,"AUTH","User keane (OWNER) logged in to system","2026-03-28 23:03:42");
INSERT INTO audit_logs VALUES("286","6","15",NULL,"AUTH","User keane logged out from Auto Repair Shop","2026-03-28 23:04:50");
INSERT INTO audit_logs VALUES("287","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-28 23:05:12");
INSERT INTO audit_logs VALUES("288","1","2",NULL,"AUTH","User Jb Jalasco logged out from Kei Cars","2026-03-28 23:05:45");
INSERT INTO audit_logs VALUES("289","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-03-28 23:06:00");
INSERT INTO audit_logs VALUES("290","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-28 23:06:14");
INSERT INTO audit_logs VALUES("291","2","7",NULL,"CRUD","Staff User performed: ADD PAYMENT","2026-03-28 23:35:22");
INSERT INTO audit_logs VALUES("292","2","7",NULL,"AUTH","User Brent Campos logged out from EliteDrive Auto Repair","2026-03-28 23:51:27");
INSERT INTO audit_logs VALUES("293","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-28 23:51:52");
INSERT INTO audit_logs VALUES("294","2","7",NULL,"AUTH","User Brent Campos logged out from EliteDrive Auto Repair","2026-03-28 23:53:33");
INSERT INTO audit_logs VALUES("295",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-28 23:54:11");
INSERT INTO audit_logs VALUES("296","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-28 23:55:03");
INSERT INTO audit_logs VALUES("297","2","7",NULL,"AUTH","User Brent Campos logged out from EliteDrive Auto Repair","2026-03-28 23:55:19");
INSERT INTO audit_logs VALUES("298","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-28 23:55:34");
INSERT INTO audit_logs VALUES("299","2","7",NULL,"AUTH","User Brent Campos logged out from EliteDrive Auto Repair","2026-03-28 23:55:37");
INSERT INTO audit_logs VALUES("300",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-03-28 23:57:06");
INSERT INTO audit_logs VALUES("301","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-28 23:57:28");
INSERT INTO audit_logs VALUES("302","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-28 23:57:51");
INSERT INTO audit_logs VALUES("303","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged in to system","2026-03-28 23:58:55");
INSERT INTO audit_logs VALUES("304","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-29 23:39:34");
INSERT INTO audit_logs VALUES("305","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-03-29 23:40:14");
INSERT INTO audit_logs VALUES("306","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-29 23:40:33");
INSERT INTO audit_logs VALUES("307","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-03-29 23:42:01");
INSERT INTO audit_logs VALUES("308","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: UnderWash (₱350)","2026-03-29 23:44:17");
INSERT INTO audit_logs VALUES("309","2","3",NULL,"CRUD","Staff User performed: ADD SERVICE","2026-03-29 23:44:18");
INSERT INTO audit_logs VALUES("310","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-03-29 23:48:33");
INSERT INTO audit_logs VALUES("311","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-29 23:51:53");
INSERT INTO audit_logs VALUES("312","1","2",NULL,"CRUD","Staff Jb Jalasco created new staff account: rhianne@gmail.com (ID: 23)","2026-03-29 23:52:29");
INSERT INTO audit_logs VALUES("313","1","2",NULL,"CRUD","Staff User performed: ADD STAFF","2026-03-29 23:52:30");
INSERT INTO audit_logs VALUES("314","1","23",NULL,"AUTH","User Rhianne Angeles (CASHIER) logged in to system","2026-03-29 23:52:51");
INSERT INTO audit_logs VALUES("315","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-30 00:23:42");
INSERT INTO audit_logs VALUES("316","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-30 00:29:52");
INSERT INTO audit_logs VALUES("317","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-30 00:29:52");
INSERT INTO audit_logs VALUES("318","1","2",NULL,"INFO","Staff Jb Jalasco updated shop settings/branding","2026-03-30 00:30:05");
INSERT INTO audit_logs VALUES("319","1","2",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-30 00:30:05");
INSERT INTO audit_logs VALUES("320","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-03-30 01:21:08");
INSERT INTO audit_logs VALUES("321","2","3",NULL,"INFO","Staff Carlo Hernal updated shop settings/branding","2026-03-30 01:29:02");
INSERT INTO audit_logs VALUES("322","2","3",NULL,"CRUD","Staff User performed: SAVE CUSTOMIZATION","2026-03-30 01:29:02");
INSERT INTO audit_logs VALUES("323","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-30 07:58:17");
INSERT INTO audit_logs VALUES("324","6","15",NULL,"AUTH","User keane (OWNER) logged in to system","2026-03-30 08:47:17");
INSERT INTO audit_logs VALUES("325","6","15",NULL,"CRUD","Staff keane added new service: HAHAHAHAHAHAAHHA (₱100)","2026-03-30 08:51:37");
INSERT INTO audit_logs VALUES("326","6","15",NULL,"CRUD","Staff User performed: ADD SERVICE","2026-03-30 08:51:38");
INSERT INTO audit_logs VALUES("327","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-30 08:59:17");
INSERT INTO audit_logs VALUES("328","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-03-30 09:26:35");
INSERT INTO audit_logs VALUES("329","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-30 09:31:29");
INSERT INTO audit_logs VALUES("330","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-03-30 09:32:15");
INSERT INTO audit_logs VALUES("331","1","8",NULL,"CRUD","Staff Jerald Lopez updated appointment #1 status to CONFIRMED","2026-03-30 10:10:08");
INSERT INTO audit_logs VALUES("332","1","8",NULL,"CRUD","Updated appointment #5 status to CONFIRMED","2026-03-30 10:42:34");
INSERT INTO audit_logs VALUES("333","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-03-30 10:56:03");
INSERT INTO audit_logs VALUES("334","1","2",NULL,"CRUD","Updated appointment #6 status to CANCELLED","2026-03-30 11:02:37");
INSERT INTO audit_logs VALUES("335","1","2",NULL,"CRUD","Updated appt #8 to CONFIRMED","2026-03-30 11:18:01");
INSERT INTO audit_logs VALUES("336",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 00:58:14");
INSERT INTO audit_logs VALUES("337","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-04 00:59:41");
INSERT INTO audit_logs VALUES("338","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-04 01:00:10");
INSERT INTO audit_logs VALUES("339",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:04:13");
INSERT INTO audit_logs VALUES("340","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-04 01:12:39");
INSERT INTO audit_logs VALUES("341",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:15:29");
INSERT INTO audit_logs VALUES("342","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-04 01:15:46");
INSERT INTO audit_logs VALUES("343",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:18:01");
INSERT INTO audit_logs VALUES("344","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-04 01:18:22");
INSERT INTO audit_logs VALUES("345",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:21:58");
INSERT INTO audit_logs VALUES("346","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-04 01:22:19");
INSERT INTO audit_logs VALUES("347",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:25:29");
INSERT INTO audit_logs VALUES("348","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-04 01:25:47");
INSERT INTO audit_logs VALUES("349",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:44:28");
INSERT INTO audit_logs VALUES("350",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:56:21");
INSERT INTO audit_logs VALUES("351","14",NULL,NULL,"REGISTRATION","New Tenant Registered: Siraniko","2026-04-04 01:58:06");
INSERT INTO audit_logs VALUES("352",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 01:59:54");
INSERT INTO audit_logs VALUES("353",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Siraniko","2026-04-04 02:06:34");
INSERT INTO audit_logs VALUES("354",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 02:17:12");
INSERT INTO audit_logs VALUES("355",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 02:30:43");
INSERT INTO audit_logs VALUES("356",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 03:35:01");
INSERT INTO audit_logs VALUES("357",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-04-04 04:07:31");
INSERT INTO audit_logs VALUES("358",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-04-04 04:07:31");
INSERT INTO audit_logs VALUES("359",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 04:07:48");
INSERT INTO audit_logs VALUES("360",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-04-04 04:11:12");
INSERT INTO audit_logs VALUES("361",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' updated in DB","2026-04-04 04:11:13");
INSERT INTO audit_logs VALUES("362",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 04:11:37");
INSERT INTO audit_logs VALUES("363",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-04-04 04:13:48");
INSERT INTO audit_logs VALUES("364",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-04-04 04:13:48");
INSERT INTO audit_logs VALUES("365",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-04-04 04:15:59");
INSERT INTO audit_logs VALUES("366",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-04-04 04:15:59");
INSERT INTO audit_logs VALUES("367",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 04:16:38");
INSERT INTO audit_logs VALUES("368",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-04-04 04:16:47");
INSERT INTO audit_logs VALUES("369",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-04-04 04:16:47");
INSERT INTO audit_logs VALUES("370",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 04:17:02");
INSERT INTO audit_logs VALUES("371",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 10:39:40");
INSERT INTO audit_logs VALUES("372","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-04 10:42:29");
INSERT INTO audit_logs VALUES("373","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-04 10:47:25");
INSERT INTO audit_logs VALUES("374",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 10:48:19");
INSERT INTO audit_logs VALUES("375","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-04 10:48:54");
INSERT INTO audit_logs VALUES("376",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 10:52:24");
INSERT INTO audit_logs VALUES("377","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-04 10:52:42");
INSERT INTO audit_logs VALUES("378",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:03:19");
INSERT INTO audit_logs VALUES("379","1","1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:17:31");
INSERT INTO audit_logs VALUES("380",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:17:37");
INSERT INTO audit_logs VALUES("381",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:20:07");
INSERT INTO audit_logs VALUES("382",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:20:13");
INSERT INTO audit_logs VALUES("383",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:22:27");
INSERT INTO audit_logs VALUES("384",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:22:37");
INSERT INTO audit_logs VALUES("385",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:25:05");
INSERT INTO audit_logs VALUES("386",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:25:11");
INSERT INTO audit_logs VALUES("387",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:26:57");
INSERT INTO audit_logs VALUES("388",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:27:03");
INSERT INTO audit_logs VALUES("389","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-04 23:27:23");
INSERT INTO audit_logs VALUES("390","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-04 23:28:18");
INSERT INTO audit_logs VALUES("391",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:28:26");
INSERT INTO audit_logs VALUES("392",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-04-04 23:29:27");
INSERT INTO audit_logs VALUES("393",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-04-04 23:29:27");
INSERT INTO audit_logs VALUES("394",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-04-04 23:29:58");
INSERT INTO audit_logs VALUES("395",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-04-04 23:29:59");
INSERT INTO audit_logs VALUES("396",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-04-04 23:30:18");
INSERT INTO audit_logs VALUES("397",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-04-04 23:30:18");
INSERT INTO audit_logs VALUES("398",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:30:26");
INSERT INTO audit_logs VALUES("399",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:30:39");
INSERT INTO audit_logs VALUES("400",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 2)","2026-04-04 23:31:14");
INSERT INTO audit_logs VALUES("401",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-04-04 23:31:14");
INSERT INTO audit_logs VALUES("402",NULL,NULL,NULL,"CRUD","Super Admin CREATED new subscription tier: Halimaw (ID: 4)","2026-04-04 23:41:08");
INSERT INTO audit_logs VALUES("403",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:41:25");
INSERT INTO audit_logs VALUES("404",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:41:46");
INSERT INTO audit_logs VALUES("405",NULL,NULL,NULL,"CRUD","Super Admin deleted subscription tier ID: 4","2026-04-04 23:44:50");
INSERT INTO audit_logs VALUES("406",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-04 23:45:00");
INSERT INTO audit_logs VALUES("407",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-04 23:45:14");
INSERT INTO audit_logs VALUES("408",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-05 00:10:53");
INSERT INTO audit_logs VALUES("409","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 00:11:01");
INSERT INTO audit_logs VALUES("410","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-05 00:28:47");
INSERT INTO audit_logs VALUES("411","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 00:28:56");
INSERT INTO audit_logs VALUES("412","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-05 00:30:46");
INSERT INTO audit_logs VALUES("413","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 00:30:59");
INSERT INTO audit_logs VALUES("414","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-05 00:33:45");
INSERT INTO audit_logs VALUES("415","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 00:33:54");
INSERT INTO audit_logs VALUES("416","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-05 00:36:51");
INSERT INTO audit_logs VALUES("417",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 00:36:59");
INSERT INTO audit_logs VALUES("418",NULL,"1",NULL,"AUTH","User Main Admin logged out from AutoFix Hub","2026-04-05 00:37:07");
INSERT INTO audit_logs VALUES("419","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 00:37:18");
INSERT INTO audit_logs VALUES("420","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-05 00:37:38");
INSERT INTO audit_logs VALUES("421","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 00:37:47");
INSERT INTO audit_logs VALUES("422","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-05 00:38:31");
INSERT INTO audit_logs VALUES("423","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 00:38:54");
INSERT INTO audit_logs VALUES("424","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 00:39:11");
INSERT INTO audit_logs VALUES("425","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 00:50:19");
INSERT INTO audit_logs VALUES("426","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 01:19:39");
INSERT INTO audit_logs VALUES("427","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 02:38:06");
INSERT INTO audit_logs VALUES("428","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 02:45:27");
INSERT INTO audit_logs VALUES("429","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 02:45:44");
INSERT INTO audit_logs VALUES("430",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 02:48:07");
INSERT INTO audit_logs VALUES("431","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 02:49:03");
INSERT INTO audit_logs VALUES("432","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 02:51:11");
INSERT INTO audit_logs VALUES("433","1","2",NULL,"CRUD","Staff Jb Jalasco updated service: Oil Change (ID: 1)","2026-04-05 02:52:53");
INSERT INTO audit_logs VALUES("434","1","2",NULL,"CRUD","Staff User performed: EDIT SERVICE","2026-04-05 02:52:53");
INSERT INTO audit_logs VALUES("435","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 02:54:02");
INSERT INTO audit_logs VALUES("436","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-05 02:54:12");
INSERT INTO audit_logs VALUES("437",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 02:54:29");
INSERT INTO audit_logs VALUES("438","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 02:55:13");
INSERT INTO audit_logs VALUES("439","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 03:01:09");
INSERT INTO audit_logs VALUES("440","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 03:01:52");
INSERT INTO audit_logs VALUES("441","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 03:03:17");
INSERT INTO audit_logs VALUES("442","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 03:05:59");
INSERT INTO audit_logs VALUES("443","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 03:09:21");
INSERT INTO audit_logs VALUES("444","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 03:31:20");
INSERT INTO audit_logs VALUES("445",NULL,NULL,NULL,"SECURITY","Failed login attempt for user: zhempogi@gmail.com","2026-04-05 03:44:07");
INSERT INTO audit_logs VALUES("446","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 03:44:35");
INSERT INTO audit_logs VALUES("447","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 03:46:01");
INSERT INTO audit_logs VALUES("448",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 04:23:24");
INSERT INTO audit_logs VALUES("449","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 04:23:45");
INSERT INTO audit_logs VALUES("450","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-05 04:36:56");
INSERT INTO audit_logs VALUES("451","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 04:37:07");
INSERT INTO audit_logs VALUES("452",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 05:52:04");
INSERT INTO audit_logs VALUES("453","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 05:52:36");
INSERT INTO audit_logs VALUES("454","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-05 05:52:44");
INSERT INTO audit_logs VALUES("455","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 05:52:55");
INSERT INTO audit_logs VALUES("456",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 06:24:55");
INSERT INTO audit_logs VALUES("457","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 06:25:10");
INSERT INTO audit_logs VALUES("458",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 06:39:35");
INSERT INTO audit_logs VALUES("459","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 06:39:51");
INSERT INTO audit_logs VALUES("460",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 06:43:34");
INSERT INTO audit_logs VALUES("461","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 06:43:49");
INSERT INTO audit_logs VALUES("462","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 06:44:03");
INSERT INTO audit_logs VALUES("463","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 06:51:25");
INSERT INTO audit_logs VALUES("464","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 06:52:15");
INSERT INTO audit_logs VALUES("465","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 06:54:40");
INSERT INTO audit_logs VALUES("466","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-05 06:59:31");
INSERT INTO audit_logs VALUES("467","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-05 07:01:31");
INSERT INTO audit_logs VALUES("468",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 07:01:44");
INSERT INTO audit_logs VALUES("469","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 07:02:17");
INSERT INTO audit_logs VALUES("470","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-05 07:02:25");
INSERT INTO audit_logs VALUES("471",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 07:02:35");
INSERT INTO audit_logs VALUES("472","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 07:02:52");
INSERT INTO audit_logs VALUES("473","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-05 08:41:51");
INSERT INTO audit_logs VALUES("474","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 08:42:00");
INSERT INTO audit_logs VALUES("475","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-05 08:42:07");
INSERT INTO audit_logs VALUES("476","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 08:42:16");
INSERT INTO audit_logs VALUES("477","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-05 08:44:46");
INSERT INTO audit_logs VALUES("478","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 08:44:55");
INSERT INTO audit_logs VALUES("479","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-05 08:45:51");
INSERT INTO audit_logs VALUES("480","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 08:45:59");
INSERT INTO audit_logs VALUES("481","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-04-05 08:46:54");
INSERT INTO audit_logs VALUES("482","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 08:47:02");
INSERT INTO audit_logs VALUES("483",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 08:47:33");
INSERT INTO audit_logs VALUES("484","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 08:47:59");
INSERT INTO audit_logs VALUES("485","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 08:49:56");
INSERT INTO audit_logs VALUES("486",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 08:51:55");
INSERT INTO audit_logs VALUES("487","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 08:52:46");
INSERT INTO audit_logs VALUES("488","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 08:53:27");
INSERT INTO audit_logs VALUES("489","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 08:54:07");
INSERT INTO audit_logs VALUES("490","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 08:59:46");
INSERT INTO audit_logs VALUES("491","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 09:00:23");
INSERT INTO audit_logs VALUES("492","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 09:00:59");
INSERT INTO audit_logs VALUES("493","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 09:02:00");
INSERT INTO audit_logs VALUES("494",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 09:04:00");
INSERT INTO audit_logs VALUES("495","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 09:04:19");
INSERT INTO audit_logs VALUES("496","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 09:05:02");
INSERT INTO audit_logs VALUES("497","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 09:05:33");
INSERT INTO audit_logs VALUES("498","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 09:12:03");
INSERT INTO audit_logs VALUES("499","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 09:12:30");
INSERT INTO audit_logs VALUES("500","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-05 09:13:13");
INSERT INTO audit_logs VALUES("501","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 09:13:40");
INSERT INTO audit_logs VALUES("502","1","8",NULL,"CRUD","Staff Jerald Lopez updated service: Oil Change (ID: 1)","2026-04-05 09:55:34");
INSERT INTO audit_logs VALUES("503","1","8",NULL,"CRUD","Staff Jerald Lopez updated service: Oil Change (ID: 1)","2026-04-05 09:55:41");
INSERT INTO audit_logs VALUES("504","1","8",NULL,"CRUD","Staff Jerald Lopez added new service: AntiBac (₱350)","2026-04-05 09:56:37");
INSERT INTO audit_logs VALUES("505","1","8",NULL,"CRUD","Staff Jerald Lopez added new service: AntiBac (₱350)","2026-04-05 09:56:39");
INSERT INTO audit_logs VALUES("506","1","8",NULL,"CRUD","Staff Jerald Lopez added new service: AntiBac (₱350)","2026-04-05 09:56:39");
INSERT INTO audit_logs VALUES("507","1","8",NULL,"CRUD","Staff Jerald Lopez deleted service ID: 12","2026-04-05 09:56:47");
INSERT INTO audit_logs VALUES("508","1","8",NULL,"CRUD","Staff Jerald Lopez deleted service ID: 11","2026-04-05 09:56:50");
INSERT INTO audit_logs VALUES("509","1","8",NULL,"CRUD","Staff Jerald Lopez updated service: Oil Change (ID: 1)","2026-04-05 09:57:32");
INSERT INTO audit_logs VALUES("510",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-05 10:39:12");
INSERT INTO audit_logs VALUES("511","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-05 10:39:27");
INSERT INTO audit_logs VALUES("512","1","8",NULL,"CRUD","Staff Jerald Lopez updated service: AntiBac (ID: 13)","2026-04-05 10:43:28");
INSERT INTO audit_logs VALUES("513","1","8",NULL,"CRUD","Staff Jerald Lopez updated service: Oil Change (ID: 1)","2026-04-05 10:43:38");
INSERT INTO audit_logs VALUES("514",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 09:16:20");
INSERT INTO audit_logs VALUES("515","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-04-06 09:17:04");
INSERT INTO audit_logs VALUES("516","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-04-06 09:56:26");
INSERT INTO audit_logs VALUES("517","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-06 09:56:44");
INSERT INTO audit_logs VALUES("518","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-04-06 09:57:30");
INSERT INTO audit_logs VALUES("519",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 10:23:32");
INSERT INTO audit_logs VALUES("520","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged in to system","2026-04-06 10:24:09");
INSERT INTO audit_logs VALUES("521","15",NULL,NULL,"REGISTRATION","New Tenant Registered: Shop ni JB","2026-04-06 10:38:23");
INSERT INTO audit_logs VALUES("522",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 10:50:29");
INSERT INTO audit_logs VALUES("523",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Shop ni JB","2026-04-06 11:21:08");
INSERT INTO audit_logs VALUES("524",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 11:37:53");
INSERT INTO audit_logs VALUES("525","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-06 11:38:33");
INSERT INTO audit_logs VALUES("526","1","2",NULL,"CRUD","Staff Jb Jalasco updated service: AntiBac (ID: 13)","2026-04-06 11:39:11");
INSERT INTO audit_logs VALUES("527","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-06 11:40:50");
INSERT INTO audit_logs VALUES("528",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 11:41:04");
INSERT INTO audit_logs VALUES("529",NULL,"1",NULL,"AUTH","Super Admin logged out from AutoFix Hub","2026-04-06 11:41:14");
INSERT INTO audit_logs VALUES("530",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 11:41:27");
INSERT INTO audit_logs VALUES("531",NULL,"1",NULL,"AUTH","Super Admin logged out from AutoFix Hub","2026-04-06 11:57:36");
INSERT INTO audit_logs VALUES("532","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-06 11:57:46");
INSERT INTO audit_logs VALUES("533","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-06 13:46:01");
INSERT INTO audit_logs VALUES("534","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged in to system","2026-04-06 14:08:57");
INSERT INTO audit_logs VALUES("535","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-06 14:26:44");
INSERT INTO audit_logs VALUES("536","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-06 14:59:13");
INSERT INTO audit_logs VALUES("537","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 14:59:33");
INSERT INTO audit_logs VALUES("538","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged in to system","2026-04-06 15:09:47");
INSERT INTO audit_logs VALUES("539","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 15:11:03");
INSERT INTO audit_logs VALUES("540",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 15:28:21");
INSERT INTO audit_logs VALUES("541","2","1",NULL,"AUTH","Super Admin logged out from AutoFix Hub","2026-04-06 15:28:44");
INSERT INTO audit_logs VALUES("542","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 15:28:58");
INSERT INTO audit_logs VALUES("543","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged in to system","2026-04-06 15:47:36");
INSERT INTO audit_logs VALUES("544",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 15:48:15");
INSERT INTO audit_logs VALUES("545","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 15:48:46");
INSERT INTO audit_logs VALUES("546","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged in to system","2026-04-06 15:50:03");
INSERT INTO audit_logs VALUES("547","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 15:50:51");
INSERT INTO audit_logs VALUES("548","16",NULL,NULL,"REGISTRATION","New Tenant Registered: lapit na","2026-04-06 16:12:50");
INSERT INTO audit_logs VALUES("549",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 16:13:11");
INSERT INTO audit_logs VALUES("550",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: lapit na","2026-04-06 16:13:33");
INSERT INTO audit_logs VALUES("551","2","1",NULL,"AUTH","Super Admin logged out from AutoFix Hub","2026-04-06 16:15:32");
INSERT INTO audit_logs VALUES("552",NULL,NULL,NULL,"SECURITY","Failed login attempt for user:  noyibev463@lealking.com","2026-04-06 16:15:38");
INSERT INTO audit_logs VALUES("553",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 16:16:05");
INSERT INTO audit_logs VALUES("554","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-06 16:41:04");
INSERT INTO audit_logs VALUES("555","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-06 17:07:42");
INSERT INTO audit_logs VALUES("556","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-06 17:08:47");
INSERT INTO audit_logs VALUES("557","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-06 17:15:09");
INSERT INTO audit_logs VALUES("558","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-06 17:21:37");
INSERT INTO audit_logs VALUES("559",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-06 17:22:01");
INSERT INTO audit_logs VALUES("560","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-06 17:22:26");
INSERT INTO audit_logs VALUES("561","1","5",NULL,"AUTH","Zhem Santos logged out from Kei Cars","2026-04-06 17:36:45");
INSERT INTO audit_logs VALUES("562","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-06 17:36:56");
INSERT INTO audit_logs VALUES("563","1","2",NULL,"CRUD","Registered new mechanic: Cardo","2026-04-06 17:54:33");
INSERT INTO audit_logs VALUES("564","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-06 18:57:11");
INSERT INTO audit_logs VALUES("565","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 18:57:49");
INSERT INTO audit_logs VALUES("566","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged in to system","2026-04-06 19:36:21");
INSERT INTO audit_logs VALUES("567",NULL,NULL,NULL,"SECURITY","Failed login attempt for user: josephhernal48@gmail.com","2026-04-06 19:37:03");
INSERT INTO audit_logs VALUES("568","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 19:37:07");
INSERT INTO audit_logs VALUES("569","2","3",NULL,"CRUD","Registered new mechanic: dodong","2026-04-06 20:07:38");
INSERT INTO audit_logs VALUES("570","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Wheel Align (₱3000)","2026-04-06 20:16:02");
INSERT INTO audit_logs VALUES("571","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Wheel Align (₱3000)","2026-04-06 20:16:02");
INSERT INTO audit_logs VALUES("572","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Wheel Align (₱3000)","2026-04-06 20:16:03");
INSERT INTO audit_logs VALUES("573","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Wheel Align (₱3000)","2026-04-06 20:16:16");
INSERT INTO audit_logs VALUES("574","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 20:16:53");
INSERT INTO audit_logs VALUES("575","2","3",NULL,"CRUD","Staff Carlo Hernal deleted service ID: 17","2026-04-06 20:20:38");
INSERT INTO audit_logs VALUES("576","2","3",NULL,"CRUD","Staff Carlo Hernal deleted service ID: 16","2026-04-06 20:20:41");
INSERT INTO audit_logs VALUES("577","2","3",NULL,"CRUD","Staff Carlo Hernal deleted service ID: 15","2026-04-06 20:20:43");
INSERT INTO audit_logs VALUES("578","2","3",NULL,"CRUD","Staff Carlo Hernal updated service: Wheel Align (ID: 14)","2026-04-06 20:30:02");
INSERT INTO audit_logs VALUES("579","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Aircon Check Up (₱2000)","2026-04-06 21:04:55");
INSERT INTO audit_logs VALUES("580","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged out from EliteDrive Auto Repair","2026-04-06 21:10:54");
INSERT INTO audit_logs VALUES("581","4","9",NULL,"AUTH","User Justine Berte (OWNER) logged in to system","2026-04-06 21:11:23");
INSERT INTO audit_logs VALUES("582","4","9",NULL,"AUTH","User Justine Berte (OWNER) logged out from Benjhu Car Repair","2026-04-06 21:16:22");
INSERT INTO audit_logs VALUES("583","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 21:17:09");
INSERT INTO audit_logs VALUES("584","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Brake Pad Replacement (₱4000)","2026-04-06 21:17:48");
INSERT INTO audit_logs VALUES("585","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Air Filter Change (₱600)","2026-04-06 21:18:10");
INSERT INTO audit_logs VALUES("586","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Olan Kalabaw hahahha (₱0)","2026-04-06 21:18:24");
INSERT INTO audit_logs VALUES("587","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: OIl Filter Change (₱700)","2026-04-06 22:09:10");
INSERT INTO audit_logs VALUES("588","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 22:46:35");
INSERT INTO audit_logs VALUES("589","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged out from EliteDrive Auto Repair","2026-04-06 22:47:49");
INSERT INTO audit_logs VALUES("590","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged in to system","2026-04-06 22:48:00");
INSERT INTO audit_logs VALUES("591","2","3",NULL,"AUTH","User Carlo Hernal (OWNER) logged in to system","2026-04-06 22:59:06");
INSERT INTO audit_logs VALUES("592","2","3",NULL,"CRUD","Registered new mechanic: Cardo Dalisay","2026-04-06 23:17:26");
INSERT INTO audit_logs VALUES("593",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-11 22:34:48");
INSERT INTO audit_logs VALUES("594",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-11 22:36:13");
INSERT INTO audit_logs VALUES("595",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-11 22:36:28");
INSERT INTO audit_logs VALUES("596",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-11 22:37:22");
INSERT INTO audit_logs VALUES("597",NULL,"1",NULL,"AUTH","Super Admin logged out from AutoFix Hub","2026-04-11 22:37:41");
INSERT INTO audit_logs VALUES("598","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-11 22:37:52");
INSERT INTO audit_logs VALUES("599",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-23 21:50:37");
INSERT INTO audit_logs VALUES("600",NULL,"1",NULL,"AUTH","Super Admin logged in to central console","2026-04-28 08:52:57");
INSERT INTO audit_logs VALUES("601",NULL,"1",NULL,"AUTH","Super Admin logged out from AutoFix Hub","2026-04-28 08:54:05");
INSERT INTO audit_logs VALUES("602","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-28 08:54:16");
INSERT INTO audit_logs VALUES("603","1","2",NULL,"CRUD","Registered new mechanic: Pedro Penduko","2026-04-28 08:54:54");
INSERT INTO audit_logs VALUES("604","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-28 09:20:56");
INSERT INTO audit_logs VALUES("605","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-28 10:16:41");
INSERT INTO audit_logs VALUES("606","1","2",NULL,"CRUD","Updated appt #12 to CONFIRMED","2026-04-28 10:54:04");
INSERT INTO audit_logs VALUES("607","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-28 11:33:17");
INSERT INTO audit_logs VALUES("608","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-29 02:09:40");
INSERT INTO audit_logs VALUES("609","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged in to system","2026-04-29 02:10:46");
INSERT INTO audit_logs VALUES("610","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:10:58");
INSERT INTO audit_logs VALUES("611","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged in to system","2026-04-29 02:11:16");
INSERT INTO audit_logs VALUES("612","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 02:14:03");
INSERT INTO audit_logs VALUES("613","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:14:15");
INSERT INTO audit_logs VALUES("614","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:14:32");
INSERT INTO audit_logs VALUES("615","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-29 02:17:24");
INSERT INTO audit_logs VALUES("616","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 02:17:34");
INSERT INTO audit_logs VALUES("617","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:17:56");
INSERT INTO audit_logs VALUES("618","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:18:12");
INSERT INTO audit_logs VALUES("619","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:20:09");
INSERT INTO audit_logs VALUES("620","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 02:20:27");
INSERT INTO audit_logs VALUES("621","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:20:37");
INSERT INTO audit_logs VALUES("622","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:20:51");
INSERT INTO audit_logs VALUES("623","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:23:47");
INSERT INTO audit_logs VALUES("624","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 02:24:08");
INSERT INTO audit_logs VALUES("625","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:24:16");
INSERT INTO audit_logs VALUES("626","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:24:27");
INSERT INTO audit_logs VALUES("627","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 02:28:27");
INSERT INTO audit_logs VALUES("628","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:28:42");
INSERT INTO audit_logs VALUES("629","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:28:55");
INSERT INTO audit_logs VALUES("630","1","2",NULL,"AUTH","User Jb Jalasco (OWNER) logged out from Kei Cars","2026-04-29 02:30:40");
INSERT INTO audit_logs VALUES("631","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 02:31:10");
INSERT INTO audit_logs VALUES("632","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:31:24");
INSERT INTO audit_logs VALUES("633","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:31:46");
INSERT INTO audit_logs VALUES("634","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 02:52:13");
INSERT INTO audit_logs VALUES("635","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 02:52:36");
INSERT INTO audit_logs VALUES("636","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 02:52:58");
INSERT INTO audit_logs VALUES("637","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-29 03:52:42");
INSERT INTO audit_logs VALUES("638","1","5",NULL,"AUTH","User Zhem Santos (MECHANIC) logged out from Kei Cars","2026-04-29 03:52:57");
INSERT INTO audit_logs VALUES("639","1","2",NULL,"AUTH","User logged in: Jb Jalasco (OWNER)","2026-04-29 03:53:16");
INSERT INTO audit_logs VALUES("640",NULL,"1",NULL,"AUTH","Super Admin accessed central console","2026-04-30 22:15:21");
INSERT INTO audit_logs VALUES("641","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-30 22:52:11");
INSERT INTO audit_logs VALUES("642","1","5",NULL,"AUTH","User logged in: Zhem Santos (MECHANIC)","2026-04-30 22:54:14");
INSERT INTO audit_logs VALUES("643","1","2",NULL,"CRUD","Staff Jb Jalasco added new service: Exterior Cleaning (₱3500)","2026-05-01 03:44:22");
INSERT INTO audit_logs VALUES("644","1","2",NULL,"INFO","Updated shop setting: primary_color","2026-05-01 04:39:43");
INSERT INTO audit_logs VALUES("645","1","2",NULL,"INFO","Updated shop setting: primary_color","2026-05-01 04:45:20");
INSERT INTO audit_logs VALUES("646","1","2",NULL,"INFO","Updated shop setting: primary_color","2026-05-01 04:46:18");
INSERT INTO audit_logs VALUES("647","1","2",NULL,"INFO","Updated shop setting: hero_title","2026-05-01 06:24:29");
INSERT INTO audit_logs VALUES("648","1","2",NULL,"INFO","Updated shop setting: hero_title","2026-05-01 06:24:50");
INSERT INTO audit_logs VALUES("649","1","2",NULL,"INFO","Updated shop setting: hero_subtitle","2026-05-01 06:28:28");
INSERT INTO audit_logs VALUES("650","1","2",NULL,"INFO","Updated shop setting: shop_name","2026-05-01 06:28:43");
INSERT INTO audit_logs VALUES("651","1","2",NULL,"INFO","Updated shop setting: primary_color","2026-05-01 07:02:38");
INSERT INTO audit_logs VALUES("652",NULL,"1",NULL,"AUTH","Super Admin accessed central console","2026-05-01 22:59:16");
INSERT INTO audit_logs VALUES("653",NULL,"1",NULL,"AUTH","Super Admin accessed central console","2026-05-01 22:59:48");
INSERT INTO audit_logs VALUES("654",NULL,NULL,NULL,"CRUD","Super admin updated tenant: why zhong (ID: 1) status to SUSPENDED","2026-05-02 01:36:46");
INSERT INTO audit_logs VALUES("655",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-05-02 01:36:47");
INSERT INTO audit_logs VALUES("656","1","2",NULL,"INFO","Updated shop setting: shop_name","2026-05-02 01:54:04");
INSERT INTO audit_logs VALUES("657",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-05-02 02:21:17");
INSERT INTO audit_logs VALUES("658",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to active","2026-05-02 02:21:17");
INSERT INTO audit_logs VALUES("659",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-02 02:23:08");
INSERT INTO audit_logs VALUES("660",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-05-02 02:23:08");
INSERT INTO audit_logs VALUES("661",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-02 02:32:36");
INSERT INTO audit_logs VALUES("662",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-05-02 02:32:36");
INSERT INTO audit_logs VALUES("663",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-02 02:33:53");
INSERT INTO audit_logs VALUES("664",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-05-02 02:33:54");
INSERT INTO audit_logs VALUES("665",NULL,NULL,NULL,"CRUD","Super Admin tried to update plan: BASIC (ID: 1) - No changes or ID not found","2026-05-02 02:35:56");
INSERT INTO audit_logs VALUES("666",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-05-02 02:35:57");
INSERT INTO audit_logs VALUES("667",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-02 02:36:12");
INSERT INTO audit_logs VALUES("668",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-05-02 02:36:13");
INSERT INTO audit_logs VALUES("669",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-02 02:38:30");
INSERT INTO audit_logs VALUES("670",NULL,NULL,NULL,"CRUD","Plan \'BASIC\' synced to DB","2026-05-02 02:38:31");
INSERT INTO audit_logs VALUES("671","1",NULL,NULL,"SUBSCRIPTION","Subscription renewed until 2027-04-14. Ref: RNW-0FB29E435","2026-05-02 02:56:42");
INSERT INTO audit_logs VALUES("672","1",NULL,NULL,"SUBSCRIPTION","Upgraded to BASIC plan. Ref: UPG-5E0A528CF","2026-05-02 03:10:11");
INSERT INTO audit_logs VALUES("673","1",NULL,NULL,"SUBSCRIPTION","Upgraded to PRO plan. Ref: UPG-3F431ECAD","2026-05-02 03:21:06");
INSERT INTO audit_logs VALUES("674","1",NULL,NULL,"SUBSCRIPTION","Upgraded to ENTERPRISE plan. Ref: UPG-73D8F2FEF","2026-05-02 03:26:52");
INSERT INTO audit_logs VALUES("675","1",NULL,NULL,"SUBSCRIPTION","Upgraded to PRO plan. Ref: UPG-583F48CEA","2026-05-02 03:34:34");
INSERT INTO audit_logs VALUES("676",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to SUSPENDED","2026-05-02 03:58:36");
INSERT INTO audit_logs VALUES("677",NULL,NULL,NULL,"CRUD","Changed tenant 1 status to suspended","2026-05-02 03:58:37");
INSERT INTO audit_logs VALUES("678","17",NULL,NULL,"REGISTRATION","New Tenant Registered: Auto  Zone","2026-05-02 04:22:31");
INSERT INTO audit_logs VALUES("679","18",NULL,NULL,"REGISTRATION","New Tenant Registered: diyan diyan lng","2026-05-02 04:31:16");
INSERT INTO audit_logs VALUES("680","19",NULL,NULL,"REGISTRATION","New Tenant Registered: wag na","2026-05-02 04:35:12");
INSERT INTO audit_logs VALUES("681",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Kei Cars (ID: 1) status to ACTIVE","2026-05-02 04:41:48");
INSERT INTO audit_logs VALUES("682","20",NULL,NULL,"REGISTRATION","New Tenant Registered: hi","2026-05-02 04:43:29");
INSERT INTO audit_logs VALUES("683","21",NULL,NULL,"REGISTRATION","New Tenant Registered: ok","2026-05-02 04:50:51");
INSERT INTO audit_logs VALUES("684",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: ok","2026-05-02 04:52:33");
INSERT INTO audit_logs VALUES("685",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 04:54:21");
INSERT INTO audit_logs VALUES("686",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 04:54:55");
INSERT INTO audit_logs VALUES("687",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 04:55:53");
INSERT INTO audit_logs VALUES("688",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 04:58:16");
INSERT INTO audit_logs VALUES("689",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 04:58:28");
INSERT INTO audit_logs VALUES("690",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:03:15");
INSERT INTO audit_logs VALUES("691",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:05:31");
INSERT INTO audit_logs VALUES("692",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:08:26");
INSERT INTO audit_logs VALUES("693",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:09:07");
INSERT INTO audit_logs VALUES("694",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:10:12");
INSERT INTO audit_logs VALUES("695",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:11:19");
INSERT INTO audit_logs VALUES("696",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:11:27");
INSERT INTO audit_logs VALUES("697",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:12:25");
INSERT INTO audit_logs VALUES("698",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:13:47");
INSERT INTO audit_logs VALUES("699",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:16:19");
INSERT INTO audit_logs VALUES("700",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: hi","2026-05-02 05:22:43");
INSERT INTO audit_logs VALUES("701","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-05-02 08:50:43");
INSERT INTO audit_logs VALUES("702","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-05-02 09:03:54");
INSERT INTO audit_logs VALUES("703","1","2",NULL,"INFO","Updated shop setting: primary_color","2026-05-02 21:50:36");
INSERT INTO audit_logs VALUES("704","1","2",NULL,"CRUD","Staff Jb Jalasco created new staff account: haha@gmail.com","2026-05-02 22:01:03");
INSERT INTO audit_logs VALUES("705","1","32",NULL,"AUTH","User Hershey (CASHIER) logged out from Kei Cars","2026-05-02 22:26:22");
INSERT INTO audit_logs VALUES("706","1","8",NULL,"AUTH","Jerald Lopez (MANAGER) logged in to Kei Cars","2026-05-03 00:19:53");
INSERT INTO audit_logs VALUES("707","1","8",NULL,"AUTH","User Jerald Lopez (MANAGER) logged out from Kei Cars","2026-05-03 00:21:38");
INSERT INTO audit_logs VALUES("708",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-03 00:21:52");
INSERT INTO audit_logs VALUES("709","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-03 00:48:09");
INSERT INTO audit_logs VALUES("710","1","2",NULL,"CRUD","Staff Jb Jalasco added new service: Alternator Repair/Replacement (₱4500)","2026-05-03 00:57:54");
INSERT INTO audit_logs VALUES("711","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 01:04:33");
INSERT INTO audit_logs VALUES("712","2","3",NULL,"CRUD","Registered new mechanic: carlo gago","2026-05-03 01:23:34");
INSERT INTO audit_logs VALUES("713","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 01:31:38");
INSERT INTO audit_logs VALUES("714","2","3",NULL,"CRUD","Updated appt #37 to CONFIRMED","2026-05-03 01:37:01");
INSERT INTO audit_logs VALUES("715","2","33",NULL,"AUTH","carlo gago (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-03 02:04:17");
INSERT INTO audit_logs VALUES("716","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 02:04:51");
INSERT INTO audit_logs VALUES("717","2","3",NULL,"CRUD","Updated appt #38 to CANCELLED","2026-05-03 03:16:06");
INSERT INTO audit_logs VALUES("718","2","3",NULL,"CRUD","Updated appt #20 to CONFIRMED","2026-05-03 03:35:32");
INSERT INTO audit_logs VALUES("719","2","3",NULL,"CRUD","Updated appt #32 to CANCELLED","2026-05-03 03:53:28");
INSERT INTO audit_logs VALUES("720","2","3",NULL,"CRUD","Assigned vehicle ID  to Bay 3. Job #29 created.","2026-05-03 05:34:45");
INSERT INTO audit_logs VALUES("721","2",NULL,NULL,"SUBSCRIPTION","Upgraded to PRO plan. Ref: UPG-C64954D95","2026-05-03 06:03:51");
INSERT INTO audit_logs VALUES("722","2","3",NULL,"INFO","Updated shop setting: secondary_color","2026-05-03 06:04:56");
INSERT INTO audit_logs VALUES("723","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-03 06:05:53");
INSERT INTO audit_logs VALUES("724","1","8",NULL,"AUTH","Jerald Lopez (MANAGER) logged in to Kei Cars","2026-05-03 06:06:16");
INSERT INTO audit_logs VALUES("725","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 06:07:31");
INSERT INTO audit_logs VALUES("726","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 06:08:17");
INSERT INTO audit_logs VALUES("727","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-03 06:09:31");
INSERT INTO audit_logs VALUES("728","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 06:09:44");
INSERT INTO audit_logs VALUES("729","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-03 06:18:23");
INSERT INTO audit_logs VALUES("730","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 06:18:44");
INSERT INTO audit_logs VALUES("731","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-03 06:19:08");
INSERT INTO audit_logs VALUES("732","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 06:19:16");
INSERT INTO audit_logs VALUES("733","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-03 06:21:10");
INSERT INTO audit_logs VALUES("734","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 06:21:17");
INSERT INTO audit_logs VALUES("735","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-03 06:22:38");
INSERT INTO audit_logs VALUES("736","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 06:22:46");
INSERT INTO audit_logs VALUES("737","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-03 06:25:13");
INSERT INTO audit_logs VALUES("738","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 06:25:25");
INSERT INTO audit_logs VALUES("739","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-03 06:26:07");
INSERT INTO audit_logs VALUES("740","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 06:26:14");
INSERT INTO audit_logs VALUES("741","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-03 06:29:36");
INSERT INTO audit_logs VALUES("742","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 06:29:46");
INSERT INTO audit_logs VALUES("743","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-03 06:29:55");
INSERT INTO audit_logs VALUES("744","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 06:30:05");
INSERT INTO audit_logs VALUES("745","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-03 06:32:41");
INSERT INTO audit_logs VALUES("746","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 06:32:48");
INSERT INTO audit_logs VALUES("747","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-03 06:33:16");
INSERT INTO audit_logs VALUES("748","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 06:33:22");
INSERT INTO audit_logs VALUES("749","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-03 06:34:14");
INSERT INTO audit_logs VALUES("750","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 06:34:22");
INSERT INTO audit_logs VALUES("751","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 06:49:36");
INSERT INTO audit_logs VALUES("752",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-03 07:16:51");
INSERT INTO audit_logs VALUES("753","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 07:17:16");
INSERT INTO audit_logs VALUES("754","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 07:27:22");
INSERT INTO audit_logs VALUES("755","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 07:27:54");
INSERT INTO audit_logs VALUES("756","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 07:54:32");
INSERT INTO audit_logs VALUES("757","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 08:18:38");
INSERT INTO audit_logs VALUES("758","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-03 08:32:08");
INSERT INTO audit_logs VALUES("759",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-03 16:21:51");
INSERT INTO audit_logs VALUES("760","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-03 16:23:48");
INSERT INTO audit_logs VALUES("761","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-03 16:26:21");
INSERT INTO audit_logs VALUES("762","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 16:28:55");
INSERT INTO audit_logs VALUES("763","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-03 16:32:08");
INSERT INTO audit_logs VALUES("764","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 16:32:49");
INSERT INTO audit_logs VALUES("765","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 21:00:48");
INSERT INTO audit_logs VALUES("766","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-03 21:01:22");
INSERT INTO audit_logs VALUES("767","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-03 21:01:44");
INSERT INTO audit_logs VALUES("768","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-03 21:02:03");
INSERT INTO audit_logs VALUES("769","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 21:25:20");
INSERT INTO audit_logs VALUES("770","2","13",NULL,"CRUD","Staff Carl Matthew added new service: Freon Charging (₱900)","2026-05-03 21:30:50");
INSERT INTO audit_logs VALUES("771","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 22:20:42");
INSERT INTO audit_logs VALUES("772","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 22:21:21");
INSERT INTO audit_logs VALUES("773","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-03 22:25:17");
INSERT INTO audit_logs VALUES("774",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-03 22:27:02");
INSERT INTO audit_logs VALUES("775","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 22:28:10");
INSERT INTO audit_logs VALUES("776","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-03 22:50:06");
INSERT INTO audit_logs VALUES("777","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged out from EliteDrive Auto Repair","2026-05-03 22:57:55");
INSERT INTO audit_logs VALUES("778","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 22:58:11");
INSERT INTO audit_logs VALUES("779","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-03 23:34:28");
INSERT INTO audit_logs VALUES("780","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-03 23:39:28");
INSERT INTO audit_logs VALUES("781","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-03 23:39:51");
INSERT INTO audit_logs VALUES("782","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-03 23:50:15");
INSERT INTO audit_logs VALUES("783","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-04 01:19:36");
INSERT INTO audit_logs VALUES("784","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged out from EliteDrive Auto Repair","2026-05-04 01:28:00");
INSERT INTO audit_logs VALUES("785","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-04 01:28:07");
INSERT INTO audit_logs VALUES("786","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-04 01:34:51");
INSERT INTO audit_logs VALUES("787","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 01:39:49");
INSERT INTO audit_logs VALUES("788","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-04 04:40:09");
INSERT INTO audit_logs VALUES("789","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-04 04:40:46");
INSERT INTO audit_logs VALUES("790","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 04:40:57");
INSERT INTO audit_logs VALUES("791","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-04 05:42:19");
INSERT INTO audit_logs VALUES("792","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 05:42:49");
INSERT INTO audit_logs VALUES("793",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 06:07:58");
INSERT INTO audit_logs VALUES("794","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 06:08:31");
INSERT INTO audit_logs VALUES("795","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Shock Absorber Replacement (₱4700)","2026-05-04 06:14:10");
INSERT INTO audit_logs VALUES("796","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: kahit ano nalang (₱12)","2026-05-04 06:14:30");
INSERT INTO audit_logs VALUES("797","2",NULL,NULL,"SUBSCRIPTION","Upgraded to ENTERPRISE plan. Ref: UPG-F5C9F5590","2026-05-04 06:18:25");
INSERT INTO audit_logs VALUES("798","2",NULL,NULL,"SUBSCRIPTION","Upgraded to PRO plan. Ref: UPG-AFE8A6D57","2026-05-04 06:31:08");
INSERT INTO audit_logs VALUES("799","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 08:01:41");
INSERT INTO audit_logs VALUES("800","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 08:22:30");
INSERT INTO audit_logs VALUES("801","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 08:23:44");
INSERT INTO audit_logs VALUES("802","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-04 08:24:43");
INSERT INTO audit_logs VALUES("803","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 08:24:55");
INSERT INTO audit_logs VALUES("804","2","3",NULL,"INFO","Updated shop setting: primary_color","2026-05-04 08:32:55");
INSERT INTO audit_logs VALUES("805","2","3",NULL,"INFO","Updated shop setting: instagram_url","2026-05-04 08:33:14");
INSERT INTO audit_logs VALUES("806","2","3",NULL,"INFO","Updated shop setting: address","2026-05-04 08:33:30");
INSERT INTO audit_logs VALUES("807","2",NULL,NULL,"SUBSCRIPTION","Subscription renewed until 2026-07-03. Ref: RNW-7F199B523","2026-05-04 08:38:05");
INSERT INTO audit_logs VALUES("808","2","3",NULL,"INFO","Updated shop setting: hero_subtitle","2026-05-04 08:42:27");
INSERT INTO audit_logs VALUES("809","2","3",NULL,"INFO","Updated shop setting: primary_color","2026-05-04 08:42:29");
INSERT INTO audit_logs VALUES("810",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 08:50:47");
INSERT INTO audit_logs VALUES("811","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 08:52:13");
INSERT INTO audit_logs VALUES("812",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 10:19:51");
INSERT INTO audit_logs VALUES("813","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 10:20:18");
INSERT INTO audit_logs VALUES("814","2","3",NULL,"CRUD","Staff Carlo Hernal updated service: Air Filter Change (ID: 20)","2026-05-04 10:34:47");
INSERT INTO audit_logs VALUES("815","2","3",NULL,"CRUD","Staff Carlo Hernal updated service: Shock Absorber Replacement (ID: 29)","2026-05-04 10:35:09");
INSERT INTO audit_logs VALUES("816","2","3",NULL,"CRUD","Updated appt #39 to CANCELLED","2026-05-04 10:43:36");
INSERT INTO audit_logs VALUES("817","2","3",NULL,"CRUD","Updated appt #31 to CANCELLED","2026-05-04 10:45:22");
INSERT INTO audit_logs VALUES("818","2","3",NULL,"CRUD","Updated appt #20 to CANCELLED","2026-05-04 10:45:33");
INSERT INTO audit_logs VALUES("819","2","3",NULL,"CRUD","Updated appt #22 to CANCELLED","2026-05-04 10:46:05");
INSERT INTO audit_logs VALUES("820","2","3",NULL,"CRUD","Updated appt #23 to CANCELLED","2026-05-04 10:46:25");
INSERT INTO audit_logs VALUES("821","2","3",NULL,"CRUD","Updated appt #41 to CONFIRMED","2026-05-04 10:49:07");
INSERT INTO audit_logs VALUES("822","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-04 11:01:11");
INSERT INTO audit_logs VALUES("823","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-04 11:01:49");
INSERT INTO audit_logs VALUES("824","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 11:06:20");
INSERT INTO audit_logs VALUES("825","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-04 11:12:30");
INSERT INTO audit_logs VALUES("826","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 11:16:07");
INSERT INTO audit_logs VALUES("827","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 11:17:14");
INSERT INTO audit_logs VALUES("828","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 11:18:38");
INSERT INTO audit_logs VALUES("829","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 11:21:36");
INSERT INTO audit_logs VALUES("830","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 11:24:54");
INSERT INTO audit_logs VALUES("831","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 12:40:37");
INSERT INTO audit_logs VALUES("832","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-04 12:45:11");
INSERT INTO audit_logs VALUES("833","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 12:49:30");
INSERT INTO audit_logs VALUES("834","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-04 13:08:57");
INSERT INTO audit_logs VALUES("835","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 13:16:28");
INSERT INTO audit_logs VALUES("836",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 14:18:09");
INSERT INTO audit_logs VALUES("837","22",NULL,NULL,"REGISTRATION","New Tenant Registered: Aguila Glass","2026-05-04 14:36:03");
INSERT INTO audit_logs VALUES("838",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 14:36:49");
INSERT INTO audit_logs VALUES("839",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Aguila Glass","2026-05-04 14:37:24");
INSERT INTO audit_logs VALUES("840",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to SUSPENDED","2026-05-04 14:37:55");
INSERT INTO audit_logs VALUES("841",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 14:39:21");
INSERT INTO audit_logs VALUES("842",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to ACTIVE","2026-05-04 14:39:32");
INSERT INTO audit_logs VALUES("843","22","34",NULL,"AUTH","Harold John (OWNER) logged in to Aguila Glass","2026-05-04 14:39:43");
INSERT INTO audit_logs VALUES("844","22","34",NULL,"INFO","Updated shop setting: hero_title","2026-05-04 14:41:38");
INSERT INTO audit_logs VALUES("845","22","34",NULL,"INFO","Updated shop setting: hero_title","2026-05-04 14:42:21");
INSERT INTO audit_logs VALUES("846","22","34",NULL,"INFO","Updated shop setting: hero_title","2026-05-04 14:42:24");
INSERT INTO audit_logs VALUES("847",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 14:43:48");
INSERT INTO audit_logs VALUES("848",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to SUSPENDED","2026-05-04 14:43:59");
INSERT INTO audit_logs VALUES("849","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 14:52:09");
INSERT INTO audit_logs VALUES("850",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 15:01:08");
INSERT INTO audit_logs VALUES("851",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to ACTIVE","2026-05-04 15:01:30");
INSERT INTO audit_logs VALUES("852","22","34",NULL,"AUTH","Harold John (OWNER) logged in to Aguila Glass","2026-05-04 15:01:37");
INSERT INTO audit_logs VALUES("853",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 15:02:08");
INSERT INTO audit_logs VALUES("854",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to SUSPENDED","2026-05-04 15:02:15");
INSERT INTO audit_logs VALUES("855","22","34",NULL,"AUTH","Harold John (OWNER) logged in to Aguila Glass","2026-05-04 15:06:06");
INSERT INTO audit_logs VALUES("856",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 15:07:53");
INSERT INTO audit_logs VALUES("857","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 15:11:58");
INSERT INTO audit_logs VALUES("858","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-04 15:13:30");
INSERT INTO audit_logs VALUES("859","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 15:18:23");
INSERT INTO audit_logs VALUES("860",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 18:31:37");
INSERT INTO audit_logs VALUES("861",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 18:46:55");
INSERT INTO audit_logs VALUES("862","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 18:48:07");
INSERT INTO audit_logs VALUES("863","2","3",NULL,"CRUD","Updated appt #40 to CONFIRMED","2026-05-04 18:48:26");
INSERT INTO audit_logs VALUES("864",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 18:52:15");
INSERT INTO audit_logs VALUES("865",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 18:59:06");
INSERT INTO audit_logs VALUES("866",NULL,"37",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-04 18:59:25");
INSERT INTO audit_logs VALUES("867",NULL,NULL,NULL,"CRUD","Super Admin added a new management account: admin4","2026-05-04 19:01:39");
INSERT INTO audit_logs VALUES("868",NULL,NULL,NULL,"CRUD","Super Admin added a new management account: admin5","2026-05-04 19:02:01");
INSERT INTO audit_logs VALUES("869",NULL,"40",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-04 19:02:16");
INSERT INTO audit_logs VALUES("870",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-04 19:02:31");
INSERT INTO audit_logs VALUES("871",NULL,"40",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-04 19:02:52");
INSERT INTO audit_logs VALUES("872",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to ACTIVE","2026-05-04 19:18:28");
INSERT INTO audit_logs VALUES("873","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 19:18:48");
INSERT INTO audit_logs VALUES("874","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-04 19:19:34");
INSERT INTO audit_logs VALUES("875","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 19:21:31");
INSERT INTO audit_logs VALUES("876","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-04 19:22:50");
INSERT INTO audit_logs VALUES("877",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 20:12:58");
INSERT INTO audit_logs VALUES("878",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_112102.sql (199.64 KB)","2026-05-04 20:21:02");
INSERT INTO audit_logs VALUES("879",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 20:21:40");
INSERT INTO audit_logs VALUES("880",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_112140.sql (200.06 KB)","2026-05-04 20:21:40");
INSERT INTO audit_logs VALUES("881",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-04 20:22:06");
INSERT INTO audit_logs VALUES("882",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_112206.sql (200.47 KB)","2026-05-04 20:22:06");
INSERT INTO audit_logs VALUES("883",NULL,"40",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-04 20:29:11");
INSERT INTO audit_logs VALUES("884",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_112911.sql (200.86 KB)","2026-05-04 20:29:12");
INSERT INTO audit_logs VALUES("885",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to SUSPENDED","2026-05-04 20:32:33");
INSERT INTO audit_logs VALUES("886",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to ACTIVE","2026-05-04 20:32:47");
INSERT INTO audit_logs VALUES("887","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 20:33:06");
INSERT INTO audit_logs VALUES("888","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 21:02:00");
INSERT INTO audit_logs VALUES("889","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 21:21:19");
INSERT INTO audit_logs VALUES("890","23",NULL,NULL,"REGISTRATION","New Tenant Registered: TSR","2026-05-04 21:37:08");
INSERT INTO audit_logs VALUES("891","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 21:38:52");
INSERT INTO audit_logs VALUES("892",NULL,"40",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-04 21:39:17");
INSERT INTO audit_logs VALUES("893",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_123917.sql (203.44 KB)","2026-05-04 21:39:18");
INSERT INTO audit_logs VALUES("894",NULL,NULL,NULL,"CRUD","Super Admin REJECTED tenant: TSR","2026-05-04 21:40:35");
INSERT INTO audit_logs VALUES("895","24",NULL,NULL,"REGISTRATION","New Tenant Registered: Jerome","2026-05-04 21:42:26");
INSERT INTO audit_logs VALUES("896",NULL,"40",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-04 21:42:51");
INSERT INTO audit_logs VALUES("897",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_124251.sql (204.78 KB)","2026-05-04 21:42:51");
INSERT INTO audit_logs VALUES("898",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Jerome","2026-05-04 21:43:18");
INSERT INTO audit_logs VALUES("899",NULL,"40",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-04 21:48:47");
INSERT INTO audit_logs VALUES("900",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_124847.sql (205.3 KB)","2026-05-04 21:48:48");
INSERT INTO audit_logs VALUES("901","24","42",NULL,"AUTH","olan (OWNER) logged in to Jerome","2026-05-04 21:50:20");
INSERT INTO audit_logs VALUES("902","24",NULL,NULL,"SUBSCRIPTION","Upgraded to ENTERPRISE plan. Ref: UPG-B75473328","2026-05-04 21:50:44");
INSERT INTO audit_logs VALUES("903","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-04 22:24:15");
INSERT INTO audit_logs VALUES("904","2","3",NULL,"CRUD","Staff Carlo Hernal updated service: Shock Absorber Replacement (ID: 29)","2026-05-04 22:35:06");
INSERT INTO audit_logs VALUES("905","2","3",NULL,"CRUD","Updated appt #45 to CONFIRMED","2026-05-04 22:44:29");
INSERT INTO audit_logs VALUES("906","2","3",NULL,"INFO","Updated shop setting: hero_title","2026-05-04 23:40:40");
INSERT INTO audit_logs VALUES("907","2","3",NULL,"INFO","Updated shop setting: hero_title","2026-05-04 23:41:06");
INSERT INTO audit_logs VALUES("908","2","3",NULL,"INFO","Updated shop setting: hero_title","2026-05-04 23:49:05");
INSERT INTO audit_logs VALUES("909","2","3",NULL,"INFO","Updated shop setting: hero_title","2026-05-04 23:49:43");
INSERT INTO audit_logs VALUES("910","2",NULL,NULL,"SETTINGS","Updated hero_title to carloooooooooooooo","2026-05-05 00:04:50");
INSERT INTO audit_logs VALUES("911","2",NULL,NULL,"SETTINGS","Updated hero_title to carlooooooooooooo","2026-05-05 00:05:10");
INSERT INTO audit_logs VALUES("912","2",NULL,NULL,"SETTINGS","Updated hero_title to carloooooooooooo","2026-05-05 00:12:55");
INSERT INTO audit_logs VALUES("913","2",NULL,NULL,"SETTINGS","Updated hero_title to revive your ride","2026-05-05 00:13:33");
INSERT INTO audit_logs VALUES("914","2",NULL,NULL,"SETTINGS","Updated hero_title to revive your ride","2026-05-05 00:15:56");
INSERT INTO audit_logs VALUES("915","2",NULL,NULL,"SETTINGS","Updated hero_title to ","2026-05-05 00:16:16");
INSERT INTO audit_logs VALUES("916","2",NULL,NULL,"SETTINGS","Updated primary_color to #18cc00","2026-05-05 00:16:34");
INSERT INTO audit_logs VALUES("917","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-05-05 00:22:56");
INSERT INTO audit_logs VALUES("918","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 00:31:28");
INSERT INTO audit_logs VALUES("919","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 00:35:52");
INSERT INTO audit_logs VALUES("920","25",NULL,NULL,"REGISTRATION","New Tenant Registered: Nu Baliwag","2026-05-05 00:37:55");
INSERT INTO audit_logs VALUES("921",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 00:38:08");
INSERT INTO audit_logs VALUES("922",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_153809.sql (212.09 KB)","2026-05-05 00:38:08");
INSERT INTO audit_logs VALUES("923",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: Nu Baliwag","2026-05-05 00:38:30");
INSERT INTO audit_logs VALUES("924","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 01:05:56");
INSERT INTO audit_logs VALUES("925","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 01:06:23");
INSERT INTO audit_logs VALUES("926","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 01:07:25");
INSERT INTO audit_logs VALUES("927","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 01:11:46");
INSERT INTO audit_logs VALUES("928","2",NULL,NULL,"SETTINGS","Updated primary_color to #eb00b8","2026-05-05 01:15:59");
INSERT INTO audit_logs VALUES("929","2",NULL,NULL,"SETTINGS","Updated primary_color to #0d0d0d","2026-05-05 01:18:20");
INSERT INTO audit_logs VALUES("930","2",NULL,NULL,"SETTINGS","Updated primary_color to #a07e37","2026-05-05 01:18:41");
INSERT INTO audit_logs VALUES("931","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-05 01:19:11");
INSERT INTO audit_logs VALUES("932","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-05 01:19:33");
INSERT INTO audit_logs VALUES("933","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 02:00:31");
INSERT INTO audit_logs VALUES("934",NULL,"40",NULL,"AUTH","Super Admin logged in to Hub Console","2026-05-05 02:03:40");
INSERT INTO audit_logs VALUES("935",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_170340.sql (214.73 KB)","2026-05-05 02:03:40");
INSERT INTO audit_logs VALUES("936",NULL,NULL,NULL,"CRUD","Super Admin added a new management account: admin6","2026-05-05 02:06:25");
INSERT INTO audit_logs VALUES("937",NULL,NULL,NULL,"CRUD","Super Admin removed management account: admin6","2026-05-05 02:06:49");
INSERT INTO audit_logs VALUES("938",NULL,NULL,NULL,"SECURITY","Super Admin changed their account password","2026-05-05 02:07:15");
INSERT INTO audit_logs VALUES("939",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-05-05 02:07:15");
INSERT INTO audit_logs VALUES("940",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 02:08:04");
INSERT INTO audit_logs VALUES("941",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_170804.sql (215.65 KB)","2026-05-05 02:08:04");
INSERT INTO audit_logs VALUES("942",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Nu Baliwag (ID: 25) status to SUSPENDED","2026-05-05 02:08:18");
INSERT INTO audit_logs VALUES("943",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Jerome (ID: 24) status to SUSPENDED","2026-05-05 02:08:20");
INSERT INTO audit_logs VALUES("944",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to SUSPENDED","2026-05-05 02:08:22");
INSERT INTO audit_logs VALUES("945",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Aguila Glass (ID: 22) status to ACTIVE","2026-05-05 02:08:42");
INSERT INTO audit_logs VALUES("946",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Jerome (ID: 24) status to ACTIVE","2026-05-05 02:08:52");
INSERT INTO audit_logs VALUES("947",NULL,NULL,NULL,"CRUD","Super admin updated tenant: Nu Baliwag (ID: 25) status to ACTIVE","2026-05-05 02:08:59");
INSERT INTO audit_logs VALUES("948","26",NULL,NULL,"REGISTRATION","New Tenant Registered: MotoHub","2026-05-05 02:14:30");
INSERT INTO audit_logs VALUES("949",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 02:14:49");
INSERT INTO audit_logs VALUES("950",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: MotoHub","2026-05-05 02:15:03");
INSERT INTO audit_logs VALUES("951","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-05 02:40:18");
INSERT INTO audit_logs VALUES("952","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-05 02:40:35");
INSERT INTO audit_logs VALUES("953",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 02:41:04");
INSERT INTO audit_logs VALUES("954",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_174105.sql (218.23 KB)","2026-05-05 02:41:05");
INSERT INTO audit_logs VALUES("955","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-05 02:41:19");
INSERT INTO audit_logs VALUES("956","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 02:41:28");
INSERT INTO audit_logs VALUES("957","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 02:41:45");
INSERT INTO audit_logs VALUES("958","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 02:42:07");
INSERT INTO audit_logs VALUES("959",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 02:43:24");
INSERT INTO audit_logs VALUES("960",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_174325.sql (219.18 KB)","2026-05-05 02:43:25");
INSERT INTO audit_logs VALUES("961","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 02:44:33");
INSERT INTO audit_logs VALUES("962",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 02:51:29");
INSERT INTO audit_logs VALUES("963","27",NULL,NULL,"REGISTRATION","New Tenant Registered: olan","2026-05-05 02:52:43");
INSERT INTO audit_logs VALUES("964",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 02:52:51");
INSERT INTO audit_logs VALUES("965",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: olan","2026-05-05 02:53:10");
INSERT INTO audit_logs VALUES("966",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-05 02:53:44");
INSERT INTO audit_logs VALUES("967",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:01:11");
INSERT INTO audit_logs VALUES("968",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_180112.sql (220.99 KB)","2026-05-05 03:01:12");
INSERT INTO audit_logs VALUES("969","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:03:45");
INSERT INTO audit_logs VALUES("970","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:04:12");
INSERT INTO audit_logs VALUES("971","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:04:31");
INSERT INTO audit_logs VALUES("972","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:04:43");
INSERT INTO audit_logs VALUES("973",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:05:02");
INSERT INTO audit_logs VALUES("974","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:05:34");
INSERT INTO audit_logs VALUES("975","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:06:50");
INSERT INTO audit_logs VALUES("976","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:07:01");
INSERT INTO audit_logs VALUES("977","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:07:37");
INSERT INTO audit_logs VALUES("978","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:09:36");
INSERT INTO audit_logs VALUES("979","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:11:59");
INSERT INTO audit_logs VALUES("980",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:14:02");
INSERT INTO audit_logs VALUES("981",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_181403.sql (222.88 KB)","2026-05-05 03:14:03");
INSERT INTO audit_logs VALUES("982","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:15:23");
INSERT INTO audit_logs VALUES("983","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-05 03:15:51");
INSERT INTO audit_logs VALUES("984",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:16:18");
INSERT INTO audit_logs VALUES("985",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_181619.sql (223.56 KB)","2026-05-05 03:16:18");
INSERT INTO audit_logs VALUES("986","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-05 03:16:49");
INSERT INTO audit_logs VALUES("987","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-05 03:17:49");
INSERT INTO audit_logs VALUES("988",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:18:37");
INSERT INTO audit_logs VALUES("989",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_181838.sql (224.23 KB)","2026-05-05 03:18:37");
INSERT INTO audit_logs VALUES("990","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-05 03:22:28");
INSERT INTO audit_logs VALUES("991","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:23:47");
INSERT INTO audit_logs VALUES("992",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:24:20");
INSERT INTO audit_logs VALUES("993",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_182421.sql (224.89 KB)","2026-05-05 03:24:20");
INSERT INTO audit_logs VALUES("994",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:25:01");
INSERT INTO audit_logs VALUES("995",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_182502.sql (225.29 KB)","2026-05-05 03:25:02");
INSERT INTO audit_logs VALUES("996","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:25:22");
INSERT INTO audit_logs VALUES("997","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:26:13");
INSERT INTO audit_logs VALUES("998",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:30:26");
INSERT INTO audit_logs VALUES("999",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_183028.sql (225.97 KB)","2026-05-05 03:30:27");
INSERT INTO audit_logs VALUES("1000","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:35:14");
INSERT INTO audit_logs VALUES("1001","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:40:56");
INSERT INTO audit_logs VALUES("1002","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 03:42:33");
INSERT INTO audit_logs VALUES("1003","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-05 03:44:50");
INSERT INTO audit_logs VALUES("1004","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-05 03:45:33");
INSERT INTO audit_logs VALUES("1005",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:50:55");
INSERT INTO audit_logs VALUES("1006",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_185056.sql (227.08 KB)","2026-05-05 03:50:55");
INSERT INTO audit_logs VALUES("1007","28",NULL,NULL,"REGISTRATION","New Tenant Registered: tenant89","2026-05-05 03:51:49");
INSERT INTO audit_logs VALUES("1008",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:52:02");
INSERT INTO audit_logs VALUES("1009",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: tenant89","2026-05-05 03:52:11");
INSERT INTO audit_logs VALUES("1010","28","49",NULL,"AUTH","Harold John (OWNER) logged in to tenant89","2026-05-05 03:52:27");
INSERT INTO audit_logs VALUES("1011","29",NULL,NULL,"REGISTRATION","New Tenant Registered: tenant99","2026-05-05 03:54:00");
INSERT INTO audit_logs VALUES("1012",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-05 03:54:10");
INSERT INTO audit_logs VALUES("1013",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-05_185411.sql (229.74 KB)","2026-05-05 03:54:11");
INSERT INTO audit_logs VALUES("1014",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: tenant99","2026-05-05 03:54:21");
INSERT INTO audit_logs VALUES("1015","29","50",NULL,"AUTH","hi (OWNER) logged in to tenant99","2026-05-05 03:54:38");
INSERT INTO audit_logs VALUES("1016","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-05 04:06:16");
INSERT INTO audit_logs VALUES("1017","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-05-05 04:08:14");
INSERT INTO audit_logs VALUES("1018","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-05 04:14:16");
INSERT INTO audit_logs VALUES("1019","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-05 04:19:25");
INSERT INTO audit_logs VALUES("1020","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-05 04:19:33");
INSERT INTO audit_logs VALUES("1021",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-10 04:44:45");
INSERT INTO audit_logs VALUES("1022",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-10_194445.sql (233.24 KB)","2026-05-10 04:44:45");
INSERT INTO audit_logs VALUES("1023","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-10 04:45:20");
INSERT INTO audit_logs VALUES("1024",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-10 04:46:19");
INSERT INTO audit_logs VALUES("1025",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-10_194619.sql (233.78 KB)","2026-05-10 04:46:19");
INSERT INTO audit_logs VALUES("1026",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-16 06:10:22");
INSERT INTO audit_logs VALUES("1027",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-16_211023.sql (234.19 KB)","2026-05-16 06:10:22");
INSERT INTO audit_logs VALUES("1028","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-16 06:10:40");
INSERT INTO audit_logs VALUES("1029",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-16 06:26:51");
INSERT INTO audit_logs VALUES("1030",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-16_212652.sql (234.73 KB)","2026-05-16 06:26:51");
INSERT INTO audit_logs VALUES("1031",NULL,NULL,NULL,"SYSTEM","Manual database snapshot created: backup_2026-05-16_212729.sql (235 KB)","2026-05-16 06:27:29");
INSERT INTO audit_logs VALUES("1032",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-16 06:28:52");
INSERT INTO audit_logs VALUES("1033",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-16_212853.sql (235.4 KB)","2026-05-16 06:28:53");
INSERT INTO audit_logs VALUES("1034",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-16 06:31:19");
INSERT INTO audit_logs VALUES("1035",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-16 06:31:30");
INSERT INTO audit_logs VALUES("1036","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-16 06:31:56");
INSERT INTO audit_logs VALUES("1037",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-16 06:34:28");
INSERT INTO audit_logs VALUES("1038",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-16 06:36:28");
INSERT INTO audit_logs VALUES("1039",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-16_213629.sql (236.34 KB)","2026-05-16 06:36:28");
INSERT INTO audit_logs VALUES("1040",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-16 09:40:37");
INSERT INTO audit_logs VALUES("1041",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-16_214038.sql (236.84 KB)","2026-05-16 21:40:38");
INSERT INTO audit_logs VALUES("1042","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-16 09:41:55");
INSERT INTO audit_logs VALUES("1043","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-16 09:54:08");
INSERT INTO audit_logs VALUES("1044",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-17 03:37:56");
INSERT INTO audit_logs VALUES("1045",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-17_153757.sql (237.53 KB)","2026-05-17 15:37:57");
INSERT INTO audit_logs VALUES("1046",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-17 13:30:26");
INSERT INTO audit_logs VALUES("1047",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-18_013027.sql (237.93 KB)","2026-05-18 01:30:27");
INSERT INTO audit_logs VALUES("1048",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-18 01:31:03");
INSERT INTO audit_logs VALUES("1049",NULL,NULL,NULL,"CRUD","Super Admin updated subscription plan: BASIC (ID: 1)","2026-05-18 01:31:12");
INSERT INTO audit_logs VALUES("1050",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-17 13:43:55");
INSERT INTO audit_logs VALUES("1051",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-18_014355.sql (238.61 KB)","2026-05-18 01:43:55");
INSERT INTO audit_logs VALUES("1052",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-17 19:39:47");
INSERT INTO audit_logs VALUES("1053",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-18_073947.sql (239.02 KB)","2026-05-18 07:39:47");
INSERT INTO audit_logs VALUES("1054","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-17 19:41:59");
INSERT INTO audit_logs VALUES("1055",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-17 22:47:25");
INSERT INTO audit_logs VALUES("1056",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-18_104725.sql (239.56 KB)","2026-05-18 10:47:25");
INSERT INTO audit_logs VALUES("1057","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-17 22:49:36");
INSERT INTO audit_logs VALUES("1058",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-20 10:43:30");
INSERT INTO audit_logs VALUES("1059",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-20_224330.sql (240.5 KB)","2026-05-20 22:43:30");
INSERT INTO audit_logs VALUES("1060",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-20 10:46:04");
INSERT INTO audit_logs VALUES("1061",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-20_224604.sql (240.91 KB)","2026-05-20 22:46:04");
INSERT INTO audit_logs VALUES("1062","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-20 10:53:54");
INSERT INTO audit_logs VALUES("1063","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-26 06:10:13");
INSERT INTO audit_logs VALUES("1064","2","3",NULL,"CRUD","Updated mechanic (carlo gago) status to: UNAVAILABLE","2026-05-26 03:14:29");
INSERT INTO audit_logs VALUES("1065","2","3",NULL,"CRUD","Updated mechanic (carlo gago) status to: AVAILABLE","2026-05-26 03:14:53");
INSERT INTO audit_logs VALUES("1066","2","3",NULL,"CRUD","Updated mechanic (Matthew) status to: UNAVAILABLE","2026-05-26 03:15:09");
INSERT INTO audit_logs VALUES("1067","2","3",NULL,"CRUD","Updated mechanic (Matthew) status to: AVAILABLE","2026-05-26 03:15:12");
INSERT INTO audit_logs VALUES("1068",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-26 06:19:36");
INSERT INTO audit_logs VALUES("1069",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-26_181936.sql (242.98 KB)","2026-05-26 18:19:36");
INSERT INTO audit_logs VALUES("1070","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-26 06:19:58");
INSERT INTO audit_logs VALUES("1071","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-26 06:21:15");
INSERT INTO audit_logs VALUES("1072","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-26 06:30:08");
INSERT INTO audit_logs VALUES("1073",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-26 07:10:35");
INSERT INTO audit_logs VALUES("1074",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-26_191035.sql (246.09 KB)","2026-05-26 19:10:35");
INSERT INTO audit_logs VALUES("1075",NULL,NULL,NULL,"INFO","Super Admin updated global system settings","2026-05-26 19:23:43");
INSERT INTO audit_logs VALUES("1076","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-26 07:32:39");
INSERT INTO audit_logs VALUES("1077",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-26 07:35:19");
INSERT INTO audit_logs VALUES("1078",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-26_193519.sql (247.25 KB)","2026-05-26 19:35:19");
INSERT INTO audit_logs VALUES("1079","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-26 07:38:41");
INSERT INTO audit_logs VALUES("1080",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-26 07:39:24");
INSERT INTO audit_logs VALUES("1081",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-26_193925.sql (247.79 KB)","2026-05-26 19:39:25");
INSERT INTO audit_logs VALUES("1082","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-26 07:39:56");
INSERT INTO audit_logs VALUES("1083",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-28 08:59:45");
INSERT INTO audit_logs VALUES("1084",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-28_205945.sql (248.76 KB)","2026-05-28 20:59:45");
INSERT INTO audit_logs VALUES("1085","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-28 11:04:13");
INSERT INTO audit_logs VALUES("1086","2","3",NULL,"CRUD","Updated mechanic (Matthew) status to: UNAVAILABLE","2026-05-28 08:11:30");
INSERT INTO audit_logs VALUES("1087","2","3",NULL,"CRUD","Updated mechanic (Matthew) status to: AVAILABLE","2026-05-28 08:11:34");
INSERT INTO audit_logs VALUES("1088","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-28 11:15:05");
INSERT INTO audit_logs VALUES("1089","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-28 12:19:15");
INSERT INTO audit_logs VALUES("1090","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-28 13:03:24");
INSERT INTO audit_logs VALUES("1091","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-28 13:09:36");
INSERT INTO audit_logs VALUES("1092","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-28 13:58:01");
INSERT INTO audit_logs VALUES("1093",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-05-29 04:32:53");
INSERT INTO audit_logs VALUES("1094",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-05-29_163255.sql (253.09 KB)","2026-05-29 16:32:55");
INSERT INTO audit_logs VALUES("1095","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 04:49:18");
INSERT INTO audit_logs VALUES("1096","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 04:58:12");
INSERT INTO audit_logs VALUES("1097","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:18:19");
INSERT INTO audit_logs VALUES("1098","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:18:32");
INSERT INTO audit_logs VALUES("1099","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:28:26");
INSERT INTO audit_logs VALUES("1100","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:29:18");
INSERT INTO audit_logs VALUES("1101","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:30:16");
INSERT INTO audit_logs VALUES("1102","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:31:36");
INSERT INTO audit_logs VALUES("1103","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:32:23");
INSERT INTO audit_logs VALUES("1104","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-05-29 05:46:18");
INSERT INTO audit_logs VALUES("1105","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:47:38");
INSERT INTO audit_logs VALUES("1106","2","3",NULL,"CRUD","Staff Carlo Hernal deleted service ID: 21","2026-05-29 02:48:33");
INSERT INTO audit_logs VALUES("1107","2","3",NULL,"CRUD","Staff Carlo Hernal deleted service ID: 30","2026-05-29 02:48:43");
INSERT INTO audit_logs VALUES("1108","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 05:55:13");
INSERT INTO audit_logs VALUES("1109","2","3",NULL,"CRUD","Updated mechanic (carlo gago) status to: UNAVAILABLE","2026-05-29 02:57:41");
INSERT INTO audit_logs VALUES("1110","2","3",NULL,"CRUD","Removed mechanic: carlo gago (ID: 20)","2026-05-29 03:04:13");
INSERT INTO audit_logs VALUES("1111","2","3",NULL,"CRUD","Removed mechanic: carlo gago (ID: 21)","2026-05-29 03:05:54");
INSERT INTO audit_logs VALUES("1112","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 06:19:29");
INSERT INTO audit_logs VALUES("1113","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 09:17:06");
INSERT INTO audit_logs VALUES("1114","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 09:17:26");
INSERT INTO audit_logs VALUES("1115","2","3",NULL,"CRUD","Staff Carlo Hernal updated service: Air Filter Change (ID: 20)","2026-05-29 06:19:16");
INSERT INTO audit_logs VALUES("1116","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Engine Overhaul (Top) (₱0)","2026-05-29 06:25:06");
INSERT INTO audit_logs VALUES("1117","2","3",NULL,"CRUD","Staff Carlo Hernal deleted service ID: 31","2026-05-29 06:25:13");
INSERT INTO audit_logs VALUES("1118","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Radiator Repair/Cleaning (₱1000)","2026-05-29 06:29:52");
INSERT INTO audit_logs VALUES("1119","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-29 09:53:12");
INSERT INTO audit_logs VALUES("1120","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 09:54:37");
INSERT INTO audit_logs VALUES("1121","2","3",NULL,"CRUD","Updated appt # to CANCELLED","2026-05-29 06:58:06");
INSERT INTO audit_logs VALUES("1122","2",NULL,NULL,"SUBSCRIPTION","Subscription renewed until 2026-08-02. Ref: RNW-C7BA8DC13","2026-05-29 06:59:18");
INSERT INTO audit_logs VALUES("1123","2",NULL,NULL,"SUBSCRIPTION","Upgraded to ENTERPRISE plan. Ref: UPG-A43BF60E7","2026-05-29 07:01:19");
INSERT INTO audit_logs VALUES("1124","2",NULL,NULL,"SUBSCRIPTION","Subscription renewed until 2028-05-29. Ref: RNW-42AEEAF0A","2026-05-29 07:01:52");
INSERT INTO audit_logs VALUES("1125","2",NULL,NULL,"SUBSCRIPTION","Upgraded to BASIC plan. Ref: UPG-B293D4ACD","2026-05-29 07:04:03");
INSERT INTO audit_logs VALUES("1126","2",NULL,NULL,"SETTINGS","Updated hero_title to nge","2026-05-29 07:15:26");
INSERT INTO audit_logs VALUES("1127","2",NULL,NULL,"SETTINGS","Updated hero_title to ","2026-05-29 07:15:34");
INSERT INTO audit_logs VALUES("1128","2",NULL,NULL,"SETTINGS","Updated hero_title to ","2026-05-29 07:15:43");
INSERT INTO audit_logs VALUES("1129","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-29 10:22:05");
INSERT INTO audit_logs VALUES("1130","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-05-29 07:27:12");
INSERT INTO audit_logs VALUES("1131","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 10:27:29");
INSERT INTO audit_logs VALUES("1132","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-05-29 10:28:10");
INSERT INTO audit_logs VALUES("1133","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 10:35:39");
INSERT INTO audit_logs VALUES("1134","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 11:06:51");
INSERT INTO audit_logs VALUES("1135","2","13",NULL,"AUTH","Carl Matthew (MANAGER) logged in to EliteDrive Auto Repair","2026-05-29 11:18:18");
INSERT INTO audit_logs VALUES("1136","2","13",NULL,"AUTH","User Carl Matthew (MANAGER) logged out from EliteDrive Auto Repair","2026-05-29 08:18:50");
INSERT INTO audit_logs VALUES("1137","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-29 11:19:07");
INSERT INTO audit_logs VALUES("1138","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged out from EliteDrive Auto Repair","2026-05-29 08:28:52");
INSERT INTO audit_logs VALUES("1139","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-29 11:29:28");
INSERT INTO audit_logs VALUES("1140","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged out from EliteDrive Auto Repair","2026-05-29 08:29:33");
INSERT INTO audit_logs VALUES("1141","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-05-29 11:33:05");
INSERT INTO audit_logs VALUES("1142","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged out from EliteDrive Auto Repair","2026-05-29 08:33:16");
INSERT INTO audit_logs VALUES("1143","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-05-29 12:53:02");
INSERT INTO audit_logs VALUES("1144","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-01 08:56:13");
INSERT INTO audit_logs VALUES("1145","2",NULL,NULL,"SETTINGS","Updated description to ok","2026-06-01 06:13:06");
INSERT INTO audit_logs VALUES("1146","2",NULL,NULL,"SETTINGS","Updated hero_title to carlooooooooooooo","2026-06-01 06:13:17");
INSERT INTO audit_logs VALUES("1147","2",NULL,NULL,"SETTINGS","Updated primary_color to #37a06f","2026-06-01 06:14:13");
INSERT INTO audit_logs VALUES("1148","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-01 09:28:27");
INSERT INTO audit_logs VALUES("1149","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-01 06:45:47");
INSERT INTO audit_logs VALUES("1150","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-06-01 09:47:43");
INSERT INTO audit_logs VALUES("1151","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged out from EliteDrive Auto Repair","2026-06-01 06:48:30");
INSERT INTO audit_logs VALUES("1152","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-01 09:49:01");
INSERT INTO audit_logs VALUES("1153","2",NULL,NULL,"SETTINGS","Updated primary_color to #9e37a0","2026-06-01 06:53:52");
INSERT INTO audit_logs VALUES("1154","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-01 09:59:50");
INSERT INTO audit_logs VALUES("1155","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-01 10:02:17");
INSERT INTO audit_logs VALUES("1156","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-06-01 10:12:21");
INSERT INTO audit_logs VALUES("1157","1","2",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-01 07:13:11");
INSERT INTO audit_logs VALUES("1158","1","2",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-01 07:13:30");
INSERT INTO audit_logs VALUES("1159","1","2",NULL,"CRUD","Updated appt # to CANCELLED","2026-06-01 07:13:55");
INSERT INTO audit_logs VALUES("1160","1","2",NULL,"CRUD","Updated mechanic (Zhem Santos) status to: UNAVAILABLE","2026-06-01 07:14:59");
INSERT INTO audit_logs VALUES("1161","1","2",NULL,"CRUD","Updated mechanic (Zhem Santos) status to: AVAILABLE","2026-06-01 07:15:17");
INSERT INTO audit_logs VALUES("1162","1",NULL,NULL,"SETTINGS","Updated primary_color to #f27107","2026-06-01 07:16:01");
INSERT INTO audit_logs VALUES("1163","1",NULL,NULL,"SETTINGS","Updated hero_title to ","2026-06-01 07:16:21");
INSERT INTO audit_logs VALUES("1164","1",NULL,NULL,"SETTINGS","Updated primary_color to #65f207","2026-06-01 07:17:18");
INSERT INTO audit_logs VALUES("1165","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-06-01 10:42:40");
INSERT INTO audit_logs VALUES("1166","1",NULL,NULL,"SUBSCRIPTION","Upgraded to ENTERPRISE plan. Ref: UPG-66580D63F","2026-06-01 07:44:44");
INSERT INTO audit_logs VALUES("1167","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-02 12:22:09");
INSERT INTO audit_logs VALUES("1168","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-02 13:10:55");
INSERT INTO audit_logs VALUES("1169","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 04:07:38");
INSERT INTO audit_logs VALUES("1170","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-06-03 04:17:27");
INSERT INTO audit_logs VALUES("1171","2","6",NULL,"AUTH","User Josh Olan (MECHANIC) logged out from EliteDrive Auto Repair","2026-06-03 01:18:25");
INSERT INTO audit_logs VALUES("1172","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 04:18:36");
INSERT INTO audit_logs VALUES("1173","2","6",NULL,"AUTH","Josh Olan (MECHANIC) logged in to EliteDrive Auto Repair","2026-06-03 04:19:24");
INSERT INTO audit_logs VALUES("1174","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 04:31:05");
INSERT INTO audit_logs VALUES("1175","2",NULL,NULL,"SUBSCRIPTION","Upgraded to PRO plan. Ref: UPG-52B337768","2026-06-03 01:42:29");
INSERT INTO audit_logs VALUES("1176","2",NULL,NULL,"SUBSCRIPTION","Upgraded to BASIC plan. Ref: UPG-A843435A9","2026-06-03 01:42:57");
INSERT INTO audit_logs VALUES("1177","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 01:43:30");
INSERT INTO audit_logs VALUES("1178","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 05:12:24");
INSERT INTO audit_logs VALUES("1179","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 05:37:14");
INSERT INTO audit_logs VALUES("1180",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-03 06:15:26");
INSERT INTO audit_logs VALUES("1181",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-03_181527.sql (283.03 KB)","2026-06-03 18:15:27");
INSERT INTO audit_logs VALUES("1182","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:16:54");
INSERT INTO audit_logs VALUES("1183","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:16:56");
INSERT INTO audit_logs VALUES("1184","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:21:41");
INSERT INTO audit_logs VALUES("1185","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:26:21");
INSERT INTO audit_logs VALUES("1186","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:29:20");
INSERT INTO audit_logs VALUES("1187","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:51:24");
INSERT INTO audit_logs VALUES("1188","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:59:15");
INSERT INTO audit_logs VALUES("1189","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 06:59:56");
INSERT INTO audit_logs VALUES("1190","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 07:00:36");
INSERT INTO audit_logs VALUES("1191","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 07:03:06");
INSERT INTO audit_logs VALUES("1192","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 07:12:01");
INSERT INTO audit_logs VALUES("1193","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: UNAVAILABLE","2026-06-03 04:12:34");
INSERT INTO audit_logs VALUES("1194","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: AVAILABLE","2026-06-03 04:14:35");
INSERT INTO audit_logs VALUES("1195","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: UNAVAILABLE","2026-06-03 04:22:00");
INSERT INTO audit_logs VALUES("1196","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: AVAILABLE","2026-06-03 04:24:39");
INSERT INTO audit_logs VALUES("1197","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: UNAVAILABLE","2026-06-03 04:24:48");
INSERT INTO audit_logs VALUES("1198","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: AVAILABLE","2026-06-03 04:50:38");
INSERT INTO audit_logs VALUES("1199","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: UNAVAILABLE","2026-06-03 04:59:41");
INSERT INTO audit_logs VALUES("1200","2","3",NULL,"CRUD","Updated mechanic (Josh Olan) status to: AVAILABLE","2026-06-03 04:59:48");
INSERT INTO audit_logs VALUES("1201","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 08:18:05");
INSERT INTO audit_logs VALUES("1202","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 05:18:25");
INSERT INTO audit_logs VALUES("1203","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 08:19:58");
INSERT INTO audit_logs VALUES("1204","30",NULL,NULL,"REGISTRATION","New Tenant Registered: baliwag Auto Hub","2026-06-03 05:28:11");
INSERT INTO audit_logs VALUES("1205",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-03 08:29:05");
INSERT INTO audit_logs VALUES("1206",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-03_202906.sql (299.56 KB)","2026-06-03 20:29:06");
INSERT INTO audit_logs VALUES("1207",NULL,NULL,NULL,"CRUD","Super Admin APPROVED tenant: baliwag Auto Hub","2026-06-03 20:31:34");
INSERT INTO audit_logs VALUES("1208","30","51",NULL,"AUTH","Jose Manalo (OWNER) logged in to baliwag Auto Hub","2026-06-03 08:32:18");
INSERT INTO audit_logs VALUES("1209","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 09:13:47");
INSERT INTO audit_logs VALUES("1210","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 06:27:17");
INSERT INTO audit_logs VALUES("1211","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 09:31:29");
INSERT INTO audit_logs VALUES("1212","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 09:32:16");
INSERT INTO audit_logs VALUES("1213","2","3",NULL,"CRUD","Updated appt # to CANCELLED","2026-06-03 06:38:56");
INSERT INTO audit_logs VALUES("1214","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 06:40:26");
INSERT INTO audit_logs VALUES("1215","2","3",NULL,"CRUD","Updated appt # to CANCELLED","2026-06-03 06:42:35");
INSERT INTO audit_logs VALUES("1216","2","3",NULL,"CRUD","Updated appt # to CANCELLED","2026-06-03 06:42:42");
INSERT INTO audit_logs VALUES("1217","2","3",NULL,"CRUD","Updated appt # to CANCELLED","2026-06-03 06:42:48");
INSERT INTO audit_logs VALUES("1218","2","3",NULL,"CRUD","Updated appt # to CANCELLED","2026-06-03 06:42:53");
INSERT INTO audit_logs VALUES("1219","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 06:44:16");
INSERT INTO audit_logs VALUES("1220","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 06:48:22");
INSERT INTO audit_logs VALUES("1221","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 09:51:10");
INSERT INTO audit_logs VALUES("1222","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 06:56:41");
INSERT INTO audit_logs VALUES("1223","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 06:58:43");
INSERT INTO audit_logs VALUES("1224","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 07:03:51");
INSERT INTO audit_logs VALUES("1225","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 07:05:53");
INSERT INTO audit_logs VALUES("1226","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 07:15:26");
INSERT INTO audit_logs VALUES("1227","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 10:25:08");
INSERT INTO audit_logs VALUES("1228","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 10:38:13");
INSERT INTO audit_logs VALUES("1229",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-03 10:44:36");
INSERT INTO audit_logs VALUES("1230",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-03_224437.sql (324.3 KB)","2026-06-03 22:44:37");
INSERT INTO audit_logs VALUES("1231","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 10:49:02");
INSERT INTO audit_logs VALUES("1232","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 10:54:32");
INSERT INTO audit_logs VALUES("1233","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 07:55:07");
INSERT INTO audit_logs VALUES("1234","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 07:57:46");
INSERT INTO audit_logs VALUES("1235","2",NULL,NULL,"SUBSCRIPTION","Subscription renewed until 2026-08-02. Ref: RNW-FFD930579","2026-06-03 07:59:29");
INSERT INTO audit_logs VALUES("1236","2","7",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 08:11:04");
INSERT INTO audit_logs VALUES("1237","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 11:11:20");
INSERT INTO audit_logs VALUES("1238","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 11:12:16");
INSERT INTO audit_logs VALUES("1239","2","7",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 08:18:30");
INSERT INTO audit_logs VALUES("1240","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 11:18:46");
INSERT INTO audit_logs VALUES("1241","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 11:19:43");
INSERT INTO audit_logs VALUES("1242","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 11:48:49");
INSERT INTO audit_logs VALUES("1243","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 11:49:01");
INSERT INTO audit_logs VALUES("1244","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 08:50:38");
INSERT INTO audit_logs VALUES("1245","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 11:51:44");
INSERT INTO audit_logs VALUES("1246","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 11:59:04");
INSERT INTO audit_logs VALUES("1247","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 12:00:05");
INSERT INTO audit_logs VALUES("1248","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 12:18:50");
INSERT INTO audit_logs VALUES("1249","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 12:20:47");
INSERT INTO audit_logs VALUES("1250","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 09:35:34");
INSERT INTO audit_logs VALUES("1251","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 12:46:42");
INSERT INTO audit_logs VALUES("1252","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-06-03 10:05:49");
INSERT INTO audit_logs VALUES("1253","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 13:08:43");
INSERT INTO audit_logs VALUES("1254","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 13:40:10");
INSERT INTO audit_logs VALUES("1255","2",NULL,NULL,"SETTINGS","Updated gcash_name to Carlo Hernal","2026-06-03 10:45:18");
INSERT INTO audit_logs VALUES("1256","2",NULL,NULL,"SETTINGS","Updated gcash_number to 09205701379","2026-06-03 10:45:20");
INSERT INTO audit_logs VALUES("1257","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 10:48:36");
INSERT INTO audit_logs VALUES("1258","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 13:51:10");
INSERT INTO audit_logs VALUES("1259","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 13:51:44");
INSERT INTO audit_logs VALUES("1260","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 13:52:53");
INSERT INTO audit_logs VALUES("1261","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-06-03 10:57:14");
INSERT INTO audit_logs VALUES("1262","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 13:57:36");
INSERT INTO audit_logs VALUES("1263","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 14:08:59");
INSERT INTO audit_logs VALUES("1264","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 11:11:45");
INSERT INTO audit_logs VALUES("1265","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 14:18:13");
INSERT INTO audit_logs VALUES("1266","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 14:32:44");
INSERT INTO audit_logs VALUES("1267","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 14:36:58");
INSERT INTO audit_logs VALUES("1268","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 14:50:23");
INSERT INTO audit_logs VALUES("1269","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-06-03 11:50:37");
INSERT INTO audit_logs VALUES("1270","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 14:50:43");
INSERT INTO audit_logs VALUES("1271","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:05:18");
INSERT INTO audit_logs VALUES("1272","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:06:02");
INSERT INTO audit_logs VALUES("1273","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:07:33");
INSERT INTO audit_logs VALUES("1274","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:34:34");
INSERT INTO audit_logs VALUES("1275","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:36:18");
INSERT INTO audit_logs VALUES("1276","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:38:06");
INSERT INTO audit_logs VALUES("1277","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:43:10");
INSERT INTO audit_logs VALUES("1278","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:49:34");
INSERT INTO audit_logs VALUES("1279","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:50:50");
INSERT INTO audit_logs VALUES("1280","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:51:11");
INSERT INTO audit_logs VALUES("1281","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 12:54:39");
INSERT INTO audit_logs VALUES("1282","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:14:28");
INSERT INTO audit_logs VALUES("1283","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:15:14");
INSERT INTO audit_logs VALUES("1284","2","3",NULL,"CRUD","Updated appt # to CANCELLED","2026-06-03 13:16:20");
INSERT INTO audit_logs VALUES("1285","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:17:59");
INSERT INTO audit_logs VALUES("1286","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:19:03");
INSERT INTO audit_logs VALUES("1287","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:19:35");
INSERT INTO audit_logs VALUES("1288","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:26:29");
INSERT INTO audit_logs VALUES("1289","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:27:00");
INSERT INTO audit_logs VALUES("1290","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:29:17");
INSERT INTO audit_logs VALUES("1291","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:29:50");
INSERT INTO audit_logs VALUES("1292","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:30:11");
INSERT INTO audit_logs VALUES("1293","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 16:32:03");
INSERT INTO audit_logs VALUES("1294","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 16:40:51");
INSERT INTO audit_logs VALUES("1295","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 13:41:15");
INSERT INTO audit_logs VALUES("1296","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 16:42:44");
INSERT INTO audit_logs VALUES("1297","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 16:43:02");
INSERT INTO audit_logs VALUES("1298","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 17:05:21");
INSERT INTO audit_logs VALUES("1299","2","3",NULL,"CRUD","Staff Carlo Hernal deleted service ID: 9","2026-06-03 14:06:33");
INSERT INTO audit_logs VALUES("1300","2","3",NULL,"CRUD","Staff Carlo Hernal added new service: Spark Plug Replacement (Set) (₱750)","2026-06-03 14:06:50");
INSERT INTO audit_logs VALUES("1301","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 17:11:00");
INSERT INTO audit_logs VALUES("1302","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 14:11:11");
INSERT INTO audit_logs VALUES("1303","2","3",NULL,"CRUD","Updated mechanic (Matthew) status to: UNAVAILABLE","2026-06-03 14:11:40");
INSERT INTO audit_logs VALUES("1304","2","3",NULL,"CRUD","Updated mechanic (Matthew) status to: AVAILABLE","2026-06-03 14:11:43");
INSERT INTO audit_logs VALUES("1305","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-03 20:47:12");
INSERT INTO audit_logs VALUES("1306","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 17:50:49");
INSERT INTO audit_logs VALUES("1307","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 18:04:07");
INSERT INTO audit_logs VALUES("1308","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-03 21:25:06");
INSERT INTO audit_logs VALUES("1309",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-03 23:43:25");
INSERT INTO audit_logs VALUES("1310",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-04_114326.sql (523.01 KB)","2026-06-04 11:43:26");
INSERT INTO audit_logs VALUES("1311",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-04 00:01:31");
INSERT INTO audit_logs VALUES("1312",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-04_120131.sql (526.42 KB)","2026-06-04 12:01:31");
INSERT INTO audit_logs VALUES("1313",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-04 00:13:05");
INSERT INTO audit_logs VALUES("1314",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-04_121306.sql (526.83 KB)","2026-06-04 12:13:06");
INSERT INTO audit_logs VALUES("1315","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-04 00:17:44");
INSERT INTO audit_logs VALUES("1316",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-04 00:42:52");
INSERT INTO audit_logs VALUES("1317",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-04_124252.sql (527.36 KB)","2026-06-04 12:42:52");
INSERT INTO audit_logs VALUES("1318","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-04 00:44:11");
INSERT INTO audit_logs VALUES("1319","2","3",NULL,"CRUD","Updated appt # to CONFIRMED","2026-06-03 21:49:35");
INSERT INTO audit_logs VALUES("1320","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-04 00:52:52");
INSERT INTO audit_logs VALUES("1321","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-06-03 21:55:03");
INSERT INTO audit_logs VALUES("1322","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-04 00:55:17");
INSERT INTO audit_logs VALUES("1323","2","7",NULL,"AUTH","Brent Campos (CASHIER) logged in to EliteDrive Auto Repair","2026-06-04 00:58:49");
INSERT INTO audit_logs VALUES("1324","2","7",NULL,"AUTH","User Brent Campos (CASHIER) logged out from EliteDrive Auto Repair","2026-06-03 22:03:20");
INSERT INTO audit_logs VALUES("1325",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-12 12:45:43");
INSERT INTO audit_logs VALUES("1326",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-13_004543.sql (546 KB)","2026-06-13 00:45:44");
INSERT INTO audit_logs VALUES("1327","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-12 12:46:58");
INSERT INTO audit_logs VALUES("1328",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-12 12:48:09");
INSERT INTO audit_logs VALUES("1329",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-13_004811.sql (546.55 KB)","2026-06-13 00:48:11");
INSERT INTO audit_logs VALUES("1330","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-12 12:56:38");
INSERT INTO audit_logs VALUES("1331","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-06-12 12:57:39");
INSERT INTO audit_logs VALUES("1332","2",NULL,NULL,"SETTINGS","Updated primary_color to #37a05a","2026-06-12 09:58:23");
INSERT INTO audit_logs VALUES("1333",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-06-12 12:58:54");
INSERT INTO audit_logs VALUES("1334",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-06-13_005854.sql (547.78 KB)","2026-06-13 00:58:54");
INSERT INTO audit_logs VALUES("1335",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-27 07:01:51");
INSERT INTO audit_logs VALUES("1336",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-07-27_190152.sql (548.19 KB)","2026-07-27 19:01:52");
INSERT INTO audit_logs VALUES("1337",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-27 09:31:57");
INSERT INTO audit_logs VALUES("1338",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-07-27_213158.sql (548.59 KB)","2026-07-27 21:31:58");
INSERT INTO audit_logs VALUES("1339","2","3",NULL,"AUTH","Carlo Hernal (OWNER) logged in to EliteDrive Auto Repair","2026-07-27 09:34:37");
INSERT INTO audit_logs VALUES("1340",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-31 03:13:21");
INSERT INTO audit_logs VALUES("1341",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-07-31_151322.sql (549.66 KB)","2026-07-31 15:13:22");
INSERT INTO audit_logs VALUES("1342",NULL,NULL,NULL,"CRUD","Super admin updated tenant: baliwag Auto Hub (ID: 30) status to ACTIVE","2026-07-31 15:14:33");
INSERT INTO audit_logs VALUES("1343",NULL,NULL,NULL,"CRUD","Super admin updated tenant: baliwag Auto Hub (ID: 30) status to ACTIVE","2026-07-31 15:14:47");
INSERT INTO audit_logs VALUES("1344",NULL,NULL,NULL,"CRUD","Super admin updated tenant: baliwag Auto Hub (ID: 30) status to ACTIVE","2026-07-31 15:15:02");
INSERT INTO audit_logs VALUES("1345",NULL,NULL,NULL,"CRUD","Super admin updated tenant: baliwag Auto Hub (ID: 30) status to ACTIVE","2026-07-31 15:16:12");
INSERT INTO audit_logs VALUES("1346",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-31 03:21:48");
INSERT INTO audit_logs VALUES("1347",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-07-31_152148.sql (550.79 KB)","2026-07-31 15:21:48");
INSERT INTO audit_logs VALUES("1348","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-07-31 03:22:40");
INSERT INTO audit_logs VALUES("1349",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-31 04:58:28");
INSERT INTO audit_logs VALUES("1350",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-07-31_165828.sql (551.45 KB)","2026-07-31 16:58:28");
INSERT INTO audit_logs VALUES("1351","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-07-31 04:58:50");
INSERT INTO audit_logs VALUES("1352",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-31 22:18:51");
INSERT INTO audit_logs VALUES("1353",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-08-01_101852.sql (551.97 KB)","2026-08-01 10:18:52");
INSERT INTO audit_logs VALUES("1354","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-07-31 22:19:35");
INSERT INTO audit_logs VALUES("1355",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-31 22:20:05");
INSERT INTO audit_logs VALUES("1356",NULL,NULL,NULL,"SYSTEM","Automatic login snapshot created: backup_login_2026-08-01_102006.sql (552.94 KB)","2026-08-01 10:20:06");
INSERT INTO audit_logs VALUES("1357","1","2",NULL,"AUTH","Jb Jalasco (OWNER) logged in to Kei Cars","2026-07-31 22:21:10");
INSERT INTO audit_logs VALUES("1358",NULL,NULL,NULL,"AUTH","Super Admin logged in (Hardcoded Emergency Account)","2026-07-31 22:46:57");


CREATE TABLE `backups` (
  `backup_id` int(11) NOT NULL AUTO_INCREMENT,
  `filename` varchar(255) NOT NULL,
  `file_size` bigint(20) DEFAULT 0,
  `status` enum('SUCCESS','FAILED') DEFAULT 'SUCCESS',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`backup_id`)
) ENGINE=MyISAM AUTO_INCREMENT=60 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO backups VALUES("1","backup_login_2026-05-05_112102.sql","204434","SUCCESS","2026-05-04 20:21:02");
INSERT INTO backups VALUES("2","backup_login_2026-05-05_112140.sql","204865","SUCCESS","2026-05-04 20:21:40");
INSERT INTO backups VALUES("3","backup_login_2026-05-05_112206.sql","205279","SUCCESS","2026-05-04 20:22:06");
INSERT INTO backups VALUES("4","backup_login_2026-05-05_112911.sql","205678","SUCCESS","2026-05-04 20:29:12");
INSERT INTO backups VALUES("5","backup_login_2026-05-05_123917.sql","208324","SUCCESS","2026-05-04 21:39:18");
INSERT INTO backups VALUES("6","backup_login_2026-05-05_124251.sql","209693","SUCCESS","2026-05-04 21:42:51");
INSERT INTO backups VALUES("7","backup_login_2026-05-05_124847.sql","210224","SUCCESS","2026-05-04 21:48:48");
INSERT INTO backups VALUES("8","backup_login_2026-05-05_153809.sql","217184","SUCCESS","2026-05-05 00:38:08");
INSERT INTO backups VALUES("9","backup_login_2026-05-05_170340.sql","219887","SUCCESS","2026-05-05 02:03:40");
INSERT INTO backups VALUES("10","backup_login_2026-05-05_170804.sql","220826","SUCCESS","2026-05-05 02:08:04");
INSERT INTO backups VALUES("11","backup_login_2026-05-05_174105.sql","223469","SUCCESS","2026-05-05 02:41:05");
INSERT INTO backups VALUES("12","backup_login_2026-05-05_174325.sql","224443","SUCCESS","2026-05-05 02:43:25");
INSERT INTO backups VALUES("13","backup_login_2026-05-05_180112.sql","226293","SUCCESS","2026-05-05 03:01:12");
INSERT INTO backups VALUES("14","backup_login_2026-05-05_181403.sql","228234","SUCCESS","2026-05-05 03:14:03");
INSERT INTO backups VALUES("15","backup_login_2026-05-05_181619.sql","228930","SUCCESS","2026-05-05 03:16:18");
INSERT INTO backups VALUES("16","backup_login_2026-05-05_181838.sql","229610","SUCCESS","2026-05-05 03:18:37");
INSERT INTO backups VALUES("17","backup_login_2026-05-05_182421.sql","230287","SUCCESS","2026-05-05 03:24:20");
INSERT INTO backups VALUES("18","backup_login_2026-05-05_182502.sql","230702","SUCCESS","2026-05-05 03:25:02");
INSERT INTO backups VALUES("19","backup_login_2026-05-05_183028.sql","231395","SUCCESS","2026-05-05 03:30:27");
INSERT INTO backups VALUES("20","backup_login_2026-05-05_185056.sql","232526","SUCCESS","2026-05-05 03:50:55");
INSERT INTO backups VALUES("21","backup_login_2026-05-05_185411.sql","235252","SUCCESS","2026-05-05 03:54:11");
INSERT INTO backups VALUES("22","backup_login_2026-05-10_194445.sql","238833","SUCCESS","2026-05-10 04:44:45");
INSERT INTO backups VALUES("23","backup_login_2026-05-10_194619.sql","239390","SUCCESS","2026-05-10 04:46:19");
INSERT INTO backups VALUES("24","backup_login_2026-05-16_211023.sql","239807","SUCCESS","2026-05-16 06:10:22");
INSERT INTO backups VALUES("25","backup_login_2026-05-16_212652.sql","240364","SUCCESS","2026-05-16 06:26:51");
INSERT INTO backups VALUES("26","backup_2026-05-16_212729.sql","240640","SUCCESS","2026-05-16 06:27:29");
INSERT INTO backups VALUES("27","backup_login_2026-05-16_212853.sql","241046","SUCCESS","2026-05-16 06:28:53");
INSERT INTO backups VALUES("28","backup_login_2026-05-16_213629.sql","242014","SUCCESS","2026-05-16 21:36:29");
INSERT INTO backups VALUES("29","backup_login_2026-05-16_214038.sql","242523","SUCCESS","2026-05-16 21:40:38");
INSERT INTO backups VALUES("30","backup_login_2026-05-17_153757.sql","243226","SUCCESS","2026-05-17 15:37:57");
INSERT INTO backups VALUES("31","backup_login_2026-05-18_013027.sql","243643","SUCCESS","2026-05-18 01:30:27");
INSERT INTO backups VALUES("32","backup_login_2026-05-18_014355.sql","244336","SUCCESS","2026-05-18 01:43:55");
INSERT INTO backups VALUES("33","backup_login_2026-05-18_073947.sql","244753","SUCCESS","2026-05-18 07:39:47");
INSERT INTO backups VALUES("34","backup_login_2026-05-18_104725.sql","245310","SUCCESS","2026-05-18 10:47:25");
INSERT INTO backups VALUES("35","backup_login_2026-05-20_224330.sql","246274","SUCCESS","2026-05-20 22:43:30");
INSERT INTO backups VALUES("36","backup_login_2026-05-20_224604.sql","246690","SUCCESS","2026-05-20 22:46:04");
INSERT INTO backups VALUES("37","backup_login_2026-05-26_181936.sql","248812","SUCCESS","2026-05-26 18:19:36");
INSERT INTO backups VALUES("38","backup_login_2026-05-26_191035.sql","251996","SUCCESS","2026-05-26 19:10:35");
INSERT INTO backups VALUES("39","backup_login_2026-05-26_193519.sql","253183","SUCCESS","2026-05-26 19:35:19");
INSERT INTO backups VALUES("40","backup_login_2026-05-26_193925.sql","253740","SUCCESS","2026-05-26 19:39:25");
INSERT INTO backups VALUES("41","backup_login_2026-05-28_205945.sql","254730","SUCCESS","2026-05-28 20:59:45");
INSERT INTO backups VALUES("42","backup_login_2026-05-29_163255.sql","259162","SUCCESS","2026-05-29 16:32:55");
INSERT INTO backups VALUES("43","backup_login_2026-06-03_181527.sql","289826","SUCCESS","2026-06-03 18:15:27");
INSERT INTO backups VALUES("44","backup_login_2026-06-03_202906.sql","306748","SUCCESS","2026-06-03 20:29:06");
INSERT INTO backups VALUES("45","backup_login_2026-06-03_224437.sql","332087","SUCCESS","2026-06-03 22:44:37");
INSERT INTO backups VALUES("46","backup_login_2026-06-04_114326.sql","535564","SUCCESS","2026-06-04 11:43:26");
INSERT INTO backups VALUES("47","backup_login_2026-06-04_120131.sql","539053","SUCCESS","2026-06-04 12:01:31");
INSERT INTO backups VALUES("48","backup_login_2026-06-04_121306.sql","539470","SUCCESS","2026-06-04 12:13:06");
INSERT INTO backups VALUES("49","backup_login_2026-06-04_124252.sql","540016","SUCCESS","2026-06-04 12:42:52");
INSERT INTO backups VALUES("50","backup_login_2026-06-13_004543.sql","559109","SUCCESS","2026-06-13 00:45:44");
INSERT INTO backups VALUES("51","backup_login_2026-06-13_004811.sql","559663","SUCCESS","2026-06-13 00:48:11");
INSERT INTO backups VALUES("52","backup_login_2026-06-13_005854.sql","560927","SUCCESS","2026-06-13 00:58:54");
INSERT INTO backups VALUES("53","backup_login_2026-07-27_190152.sql","561344","SUCCESS","2026-07-27 19:01:52");
INSERT INTO backups VALUES("54","backup_login_2026-07-27_213158.sql","561761","SUCCESS","2026-07-27 21:31:58");
INSERT INTO backups VALUES("55","backup_login_2026-07-31_151322.sql","562850","SUCCESS","2026-07-31 15:13:22");
INSERT INTO backups VALUES("56","backup_login_2026-07-31_152148.sql","564007","SUCCESS","2026-07-31 15:21:48");
INSERT INTO backups VALUES("57","backup_login_2026-07-31_165828.sql","564681","SUCCESS","2026-07-31 16:58:28");
INSERT INTO backups VALUES("58","backup_login_2026-08-01_101852.sql","565222","SUCCESS","2026-08-01 10:18:52");
INSERT INTO backups VALUES("59","backup_login_2026-08-01_102006.sql","566206","SUCCESS","2026-08-01 10:20:06");


CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'ACTIVE',
  `user_id` int(11) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `total_visits` int(11) DEFAULT 0,
  `points` int(11) DEFAULT 0,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `unique_customer_tenant` (`tenant_id`,`email`),
  KEY `fk_customers_user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=45 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO customers VALUES("1","1","Rhianne Angeles","jbjalasco56@gmail.com","09205701379","$2y$10$ExpReuyG014aAs5U7ITrfuzVp1lwL67MXqQX0GDcDc6Ez81akMflS","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("2","1","John Benedict Jalasco","jbjalasco5@gmail.com","09205701379","$2y$10$tS/d0XWfQ7sz4TnXDf42GexCZd1nDpkOf/cb3Yk9V7EE2dujBI.H2","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("3","1","Hershey","hersheydong05@gmail.com","09205701379","$2y$10$YEaWQTvQwD11v5ulOEpBO.oIuQgpjal5izbUsBzTYNxogoA/GNvZ.","ACTIVE",NULL,NULL,"2","0");
INSERT INTO customers VALUES("4","1","Kahit Ano","jbjalasco05@gmail.com","09205701379","$2y$10$4WcFj21FwnHDDMGvvwC.lOCbIsWOdaTie6Zpgops3dEWNxX1fTKXS","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("5","1","Carlo Pogi","josephhernal48@gmail.com","09205701379","$2y$10$ScQgDpWsV8bgxPt0t89jK.xBpftDmWLjuB5rY3IOhH5p211eCARdS","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("6","1","Harvey The Man","arguillesharvey29@gmail.com","09205701379","$2y$10$SS6jMDDWuvRT3Q96wZPwk.uAx5edrPxy1CbajrKMhvT01JAZfp60u","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("7","2","Kyle Jio Bagon","kylejiobagon@gmail.com","09205701379","$2y$10$kAp88GLBbW3Jy/Esv0t0W.492qMM.J38a3KJNimm2J1gIqbX/A2Em","ACTIVE",NULL,NULL,"22","0");
INSERT INTO customers VALUES("8","4","jio bagon","kylejiobagon@gmail.com","09205701379","$2y$10$mqlFGc.HhMxEItpK6R./quYXUN4WCTyVQFMuLDDbYBg9BKPCmOUcW","ACTIVE",NULL,NULL,"1","0");
INSERT INTO customers VALUES("9","1","pogi ni olan","kylejiobagon@gmail.com","09205701379","$2y$10$9/AYTxxo/8a.EqRt.4/J6.3LcAj2R/fVY6BCCgaljT.Bf4Zszvw8K","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("10","3","pogi ni zhem","kylejiobagon@gmail.com","09205701379","$2y$10$ebE.4aRqYeJ/B0cDnky/hejlHi5Kti4/LNsUgZky3k2wAKymwub/G","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("11","3","Argemmm","boyargem@gmail.com","09205701379","$2y$10$69B1Xtc0JijfgvnMxUDa6usYmbNQdCcDYx1LOYkXe66qriugEjxI.","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("12","1","Keane","nevernagingsayo@gmail.com","09205701379","$2y$10$6Z.0YTa0BsweweGpLrMNXel6M7rJhOMhcBEfgDhPbLfsJypFMpf8e","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("13","6","kc lab","hernaljc25@gmail.com","06281232312","$2y$10$9mhO9ZP7ADzljGituw0dQ.z.q9W1t3wU2IMbGOP1BMv1wDvObBfyy","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("14","1","Test Customer","test@example.com","0917-1234-567",NULL,"ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("15","2","Test Customer","test@example.com","0917-1234-567",NULL,"ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("16","3","Test Customer","test@example.com","0917-1234-567",NULL,"ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("17","4","Test Customer","test@example.com","0917-1234-567",NULL,"ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("18","5","Test Customer","test@example.com","0917-1234-567",NULL,"ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("19","6","Test Customer","test@example.com","0917-1234-567",NULL,"ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("20","6","Pogi Ako","vitec24267@paylaar.com","09205701379","$2y$10$uZkjUc1QhqxzKb0yXLcNKOo2RSojP4rzKDKETX7a.c2QzoQFrjcw6","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("21","9","Olanders","dinokan697@pazard.com","09205701379","$2y$10$ESwVoWJfXMCNmz/K3YrhmeRDkMzq5Rdcz2fbJPhrAa1aUw/omwoHC","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("22","2","Kahit Ano","powixi6257@jsncos.com","09205701379","$2y$10$bBrhUUqCzlateyv8PftR9OOvQFk2JTpseY2YrPIm8u8OALQwZs7I2","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("23","15","John Benedict Jalasco","hacit56350@lealking.com","09205701379","$2y$10$ADFfXVN2FDS86DaQQ/GLB.zZSIiVV30ji4iQXM54rbkoWfN7nVvzy","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("24","1","Justine Laurenz","wovofo4945@nazisat.com","09081988547","$2y$10$Rj8tsbugqHK3oViBynF.WO0Egio4k1Hh4zPhGbEFyZsHWJLKGyR0i","ACTIVE",NULL,NULL,"1","0");
INSERT INTO customers VALUES("25","2","HAHAHAHAHAHA","wovofo4945@nazisat.com","09205701379","$2y$10$oUe4Y0G6E5drezizq7yjTObBQmNPTVL1ckHWydMl5Y5ebHHHDrLXO","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("26","1","bwiset","kimamaf483@lealking.com","3423857923","$2y$10$NkakEif1wUFTdfhKF02VN.lVbwlt4xR3i14kDuzAiSFmAtpCPribm","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("27","2","antok na","caxej33118@lealking.com","5345345","$2y$10$/UZm9WGdl5THxsoSTPa3.enrqGoiFXwQGJr.XEsm7PCnd/ylAWjvW","ACTIVE",NULL,NULL,"4","0");
INSERT INTO customers VALUES("28","16","final muna","dowag87043@lealking.com","5345234534","$2y$10$L95NCdmf.zVrNMaH41wXa.866Z0UcQ6LRsCAw9KMGbpbP/w/ualVu","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("29","1","pagod na","xakete1306@nazisat.com","09205701379","$2y$10$u/7xOAUEi1TkjHja1H0J4.snH2WpbGZrhlF5vcmORLToeETTz4oIa","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("30","2","carlo takbo","satow31119@nazisat.com","8490848932","$2y$10$kVkDpOECjgDqpdtjQgbzm.880BGuVpV.Sonz75rwqF3XuApPHD2iK","ACTIVE",NULL,NULL,"5","0");
INSERT INTO customers VALUES("33","2","Joseph Carlo Hernal","nikep76047@lohinja.com","09205701379","$2y$10$qVtNuVsvRhCvo55WJJTbkez/1971Z0uil11ABjqgbQEQAK0M3ooTu","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("34","1","Rhianne Mae Angeles","nikep76047@lohinja.com","09205701379","$2y$10$a5pRO5ndxRaEND0TVqygcu3s75l4USKF.lENd2KxTl5FqM0EjgWr6","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("35","2","haroldd","xogiya5242@lohinja.com","09205701379","$2y$10$pkSWkyoByb2saxfIIrHuz.7dcPwAXDmb5KLJTFWKmGESFpxIAPVhW","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("36","2","harolddddd","lawov98027@kynninc.com","09205701379","$2y$10$M1EpZ1U1Aglia9a4xxmUvOflLnrZ1mpT56MdD/z36AQgxu1AI.y9K","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("37","2","Jape","bariho2826@kynninc.com","09205701379","$2y$10$llVzK.j.ZDr8NygaGdqBduwliq5ModxsqS3Dl5npsef61NHIexm8e","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("38","25","Keane Axel","lobatod278@lohinja.com","09205701379","$2y$10$OcWqyATescG0BtdesoXQAOottlNIniPiOr9Agd8Eg0fFiEhxIcsyq","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("39","25","Sherwin","yamit13002@lohinja.com","09205701379","$2y$10$nkpREbIPVJFp3zNxOOwvE.0NwSO0.hN2R5iHESoSmtm/FG6eH52jC","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("40","25","Justine Laurenz","dajani6556@kynninc.com","09081988547","$2y$10$CYF66Om/MfK8O/RSSQqToeEkurD/ciYx00kTLMpLRGXZfGqxEVrOG","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("41","2","jose manalo","hernaljc25@gmail.com","0993638392124","$2y$10$hZtwAhG3.zZwN.2twbYSoO.OCYl.5PfGs/iSyqUSzafWbr7.3/9eC","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("42","2","ge","sexad65363@dosbee.com","09205701379","$2y$10$srg3UBE5ddU1WTJLhEMyReCZhLFCZfzmfg/IbNLuhH3Dtcz.FSwGu","ACTIVE",NULL,NULL,"2","0");
INSERT INTO customers VALUES("43","2","jose rizal","vasagi9519@fanchatu.com","09205701379","$2y$10$Pb2x0WdHEy5jgl55Z7TiW.m1j7JqEWrppE.60NC4CgXIEKAa8JmIy","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("44","2","Jb asukal","juiceorolfo@gmail.com","0948362842321","$2y$10$qAWd.ZCfcZHgwvXJ9WDdT.9NOofim2qn2H3fRmHa2./GI6ThfkYm6","ACTIVE",NULL,NULL,"3","0");


CREATE TABLE `inventory` (
  `item_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `item_code` varchar(50) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `price` decimal(10,2) NOT NULL,
  `status` enum('IN_STOCK','LOW_STOCK','OUT_OF_STOCK') DEFAULT 'IN_STOCK',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `cost_price` decimal(10,2) DEFAULT 0.00,
  `retail_price` decimal(10,2) DEFAULT 0.00,
  `stock_threshold` int(11) DEFAULT 5,
  `min_price` decimal(10,2) DEFAULT 0.00,
  `max_price` decimal(10,2) DEFAULT 0.00,
  PRIMARY KEY (`item_id`),
  KEY `tenant_id` (`tenant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO inventory VALUES("1","2","01","Ceramic Brake Pads","Brembo","5","1081.00","IN_STOCK","2026-05-03 02:00:46","0.00","0.00","3","0.00","0.00");
INSERT INTO inventory VALUES("2","2","02","Europa Horn","Bosch","12","4000.00","IN_STOCK","2026-05-03 02:50:32","0.00","0.00","5","0.00","0.00");
INSERT INTO inventory VALUES("3","22","01","Brake Pads","Brembo","20","800.00","IN_STOCK","2026-05-04 14:40:55","0.00","0.00","5","0.00","0.00");
INSERT INTO inventory VALUES("4","2","03","Original","Shock Absorber","16","5000.00","IN_STOCK","2026-05-26 03:38:01","0.00","0.00","5","4500.00","6000.00");


CREATE TABLE `inventory_history` (
  `history_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `transaction_type` varchar(20) NOT NULL,
  `quantity_changed` int(11) NOT NULL,
  `new_quantity` int(11) NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`history_id`)
) ENGINE=MyISAM AUTO_INCREMENT=29 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO inventory_history VALUES("1","2","4","Original","ADD","10","10","Initial stock","2026-05-26 03:38:01");
INSERT INTO inventory_history VALUES("2","2","4","Original","ADD","5","15","Stock level modified","2026-05-26 03:39:16");
INSERT INTO inventory_history VALUES("3","2","2","Europa Horn","ADD","10","10","Stock level modified","2026-05-26 03:57:19");
INSERT INTO inventory_history VALUES("4","2","4","Original","SUBTRACT","1","14","Stock level modified","2026-05-28 08:04:30");
INSERT INTO inventory_history VALUES("5","2","4","Original","SUBTRACT","1","13","Stock level modified","2026-05-28 08:04:30");
INSERT INTO inventory_history VALUES("6","2","4","Original","ADD","1","14","Stock level modified","2026-05-28 08:04:35");
INSERT INTO inventory_history VALUES("7","2","4","Original","ADD","1","15","Stock level modified","2026-05-28 08:04:38");
INSERT INTO inventory_history VALUES("8","2","1","Ceramic Brake Pads","SUBTRACT","1","4","Stock level modified","2026-05-28 08:05:07");
INSERT INTO inventory_history VALUES("9","2","1","Ceramic Brake Pads","ADD","1","5","Stock level modified","2026-05-28 08:05:13");
INSERT INTO inventory_history VALUES("10","2","4","Original","SUBTRACT","1","14","Stock level modified","2026-05-28 08:05:19");
INSERT INTO inventory_history VALUES("11","2","4","Original","ADD","1","15","Stock level modified","2026-05-28 08:05:28");
INSERT INTO inventory_history VALUES("12","2","2","Europa Horn","SUBTRACT","1","9","Stock level modified","2026-05-28 11:15:37");
INSERT INTO inventory_history VALUES("13","2","2","Europa Horn","ADD","1","10","Stock level modified","2026-05-28 11:15:45");
INSERT INTO inventory_history VALUES("14","2","4","Original","SUBTRACT","1","14","Stock level modified","2026-05-28 11:29:06");
INSERT INTO inventory_history VALUES("15","2","4","Original","SUBTRACT","1","13","Stock level modified","2026-05-29 02:33:30");
INSERT INTO inventory_history VALUES("16","2","1","Ceramic Brake Pads","SUBTRACT","1","4","Stock level modified","2026-05-29 02:39:00");
INSERT INTO inventory_history VALUES("17","2","4","Original","ADD","1","14","Stock level modified","2026-05-29 02:39:06");
INSERT INTO inventory_history VALUES("18","2","1","Ceramic Brake Pads","ADD","1","5","Stock level modified","2026-05-29 02:39:08");
INSERT INTO inventory_history VALUES("19","2","2","Europa Horn","SUBTRACT","1","9","Stock level modified","2026-05-29 06:18:20");
INSERT INTO inventory_history VALUES("20","2","2","Europa Horn","ADD","1","10","Stock level modified","2026-05-29 06:30:12");
INSERT INTO inventory_history VALUES("21","2","4","Original","SUBTRACT","1","13","Stock level modified","2026-05-29 07:50:00");
INSERT INTO inventory_history VALUES("22","2","1","Ceramic Brake Pads","SUBTRACT","1","4","Stock level modified","2026-06-03 01:18:06");
INSERT INTO inventory_history VALUES("23","2","4","Original","ADD","1","14","Stock level modified","2026-06-03 04:12:53");
INSERT INTO inventory_history VALUES("24","2","4","Original","ADD","1","15","Stock level modified","2026-06-03 09:54:39");
INSERT INTO inventory_history VALUES("25","2","4","Original","ADD","1","16","Stock level modified","2026-06-03 09:59:46");
INSERT INTO inventory_history VALUES("26","2","2","Europa Horn","ADD","1","11","Stock level modified","2026-06-03 10:01:55");
INSERT INTO inventory_history VALUES("27","2","2","Europa Horn","ADD","1","12","Stock level modified","2026-06-03 10:04:14");
INSERT INTO inventory_history VALUES("28","2","1","Ceramic Brake Pads","ADD","1","5","Stock level modified","2026-06-03 17:53:07");


CREATE TABLE `inventory_transactions` (
  `transaction_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `part_id` int(11) NOT NULL,
  `transaction_type` enum('STOCK_IN','STOCK_OUT') NOT NULL,
  `quantity` int(11) NOT NULL,
  `transaction_date` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`transaction_id`),
  KEY `fk_inventory_transactions_tenant_id` (`tenant_id`),
  KEY `fk_inventory_transactions_part_id` (`part_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;



CREATE TABLE `job_order_parts` (
  `job_part_id` int(11) NOT NULL AUTO_INCREMENT,
  `job_order_id` int(11) NOT NULL,
  `part_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`job_part_id`),
  KEY `fk_job_order_parts_job_order_id` (`job_order_id`),
  KEY `fk_job_order_parts_part_id` (`part_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;



CREATE TABLE `job_order_services` (
  `job_service_id` int(11) NOT NULL AUTO_INCREMENT,
  `job_order_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`job_service_id`),
  KEY `fk_job_order_services_job_order_id` (`job_order_id`),
  KEY `fk_job_order_services_service_id` (`service_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;



CREATE TABLE `job_orders` (
  `job_order_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) NOT NULL,
  `mechanic_id` int(11) DEFAULT NULL,
  `bay_id` int(11) DEFAULT NULL,
  `job_status` enum('PENDING','IN_PROGRESS','COMPLETED') DEFAULT 'PENDING',
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  PRIMARY KEY (`job_order_id`),
  KEY `bay_id` (`bay_id`),
  KEY `fk_job_orders_tenant_id` (`tenant_id`),
  KEY `fk_job_orders_vehicle_id` (`vehicle_id`),
  KEY `fk_job_orders_mechanic_id` (`mechanic_id`),
  KEY `fk_job_orders_appointment_id` (`appointment_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;



CREATE TABLE `master_services` (
  `master_id` int(11) NOT NULL AUTO_INCREMENT,
  `service_name` varchar(100) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `min_price` decimal(10,2) DEFAULT 0.00,
  `max_price` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`master_id`),
  UNIQUE KEY `service_name` (`service_name`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO master_services VALUES("1","Engine Oil Change (Synthetic)","Maintenance","2500.00","6500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("2","Engine Oil Change (Mineral)","Maintenance","1200.00","2500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("3","Brake Pad Replacement (Front)","Repairs","1500.00","4500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("4","Brake Pad Replacement (Rear)","Repairs","1500.00","4500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("5","Brake Disc Resurfacing","Repairs","800.00","2500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("6","Engine Overhaul (General)","Major Repairs","35000.00","150000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("7","Engine Overhaul (Top)","Major Repairs","15000.00","45000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("8","Transmission Fluid Replacement","Maintenance","3500.00","8500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("9","Wheel Alignment & Balancing","Maintenance","1200.00","3500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("10","Aircon General Cleaning","Aircon","2500.00","6000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("11","Freon Charging","Aircon","800.00","2000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("12","OBD2 Scanning & Diagnostics","Electrical","500.00","2500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("13","Alternator Repair/Replacement","Electrical","3500.00","10000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("14","Starter Motor Replacement","Electrical","2500.00","8500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("15","Radiator Repair/Cleaning","Cooling System","1200.00","4000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("16","Suspension Bushing Replacement","Suspension","3500.00","15000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("17","Shock Absorber Replacement","Suspension","4500.00","25000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("18","Clutch Lining Replacement","Major Repairs","8500.00","25000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("19","Timing Belt Replacement","Maintenance","6500.00","18000.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("20","Spark Plug Replacement (Set)","Maintenance","800.00","4500.00","2026-05-03 00:15:00");
INSERT INTO master_services VALUES("21","Change Oil","yes","2999.00","10000000.00","2026-07-31 00:13:56");


CREATE TABLE `mechanics` (
  `mechanic_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'AVAILABLE',
  `shift_start` time DEFAULT '08:00:00',
  `shift_end` time DEFAULT '17:00:00',
  `shift_days` varchar(255) DEFAULT 'Mon,Tue,Wed,Thu,Fri,Sat',
  PRIMARY KEY (`mechanic_id`),
  KEY `user_id` (`user_id`),
  KEY `fk_mechanics_tenant_id` (`tenant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=23 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO mechanics VALUES("1","1","Zhem Santos","5","General Mechanic","BUSY","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");
INSERT INTO mechanics VALUES("2","2","Josh Olan","6","General Mechanic","AVAILABLE","08:00:00","16:30:00","Mon,Wed,Fri");
INSERT INTO mechanics VALUES("3","4","Jerome Alcantara","10","General Mechanic","BUSY","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");
INSERT INTO mechanics VALUES("9","22","Default Mechanic","0","General Service","AVAILABLE","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");
INSERT INTO mechanics VALUES("10","24","Default Mechanic","0","General Service","AVAILABLE","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");
INSERT INTO mechanics VALUES("11","24","Olan","43","Suspension & Underchassis","AVAILABLE","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");
INSERT INTO mechanics VALUES("12","2","Matthew","44","General Mechanic","AVAILABLE","08:00:00","14:30:00","Mon,Tue,Thu,Sat");
INSERT INTO mechanics VALUES("13","28","Default Mechanic","0","General Service","AVAILABLE","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");
INSERT INTO mechanics VALUES("14","29","Default Mechanic","0","General Service","AVAILABLE","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");
INSERT INTO mechanics VALUES("22","30","Default Mechanic","0","General Service","AVAILABLE","08:00:00","17:00:00","Mon,Tue,Wed,Thu,Fri,Sat");


CREATE TABLE `parts` (
  `part_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `part_name` varchar(150) NOT NULL,
  `stock_quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `reorder_level` int(11) DEFAULT NULL,
  PRIMARY KEY (`part_id`),
  KEY `fk_parts_tenant_id` (`tenant_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;



CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `job_order_id` int(11) NOT NULL,
  `payment_type` enum('DOWNPAYMENT','FULL_PAYMENT','BALANCE') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `amount_tendered` decimal(15,2) DEFAULT NULL,
  `payment_method` enum('PAYMONGO','GCASH','CARD','CASH') NOT NULL,
  `transaction_reference` varchar(150) DEFAULT NULL,
  `payment_status` enum('PENDING','SUCCESS','FAILED') DEFAULT 'SUCCESS',
  `payment_date` timestamp NULL DEFAULT current_timestamp(),
  `customer_id` int(11) DEFAULT NULL,
  `walkin_name` varchar(100) DEFAULT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `job_id` int(11) DEFAULT NULL,
  `reference_no` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `transaction_ref` varchar(100) DEFAULT NULL,
  `proof_image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `job_order_id` (`job_order_id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `tenant_id_2` (`tenant_id`),
  KEY `tenant_id_3` (`tenant_id`),
  KEY `tenant_id_4` (`tenant_id`),
  KEY `tenant_id_5` (`tenant_id`),
  KEY `tenant_id_6` (`tenant_id`),
  KEY `tenant_id_7` (`tenant_id`),
  KEY `tenant_id_8` (`tenant_id`),
  KEY `tenant_id_9` (`tenant_id`),
  KEY `tenant_id_10` (`tenant_id`),
  KEY `tenant_id_11` (`tenant_id`),
  KEY `tenant_id_12` (`tenant_id`),
  KEY `tenant_id_13` (`tenant_id`),
  KEY `tenant_id_14` (`tenant_id`),
  KEY `tenant_id_15` (`tenant_id`),
  KEY `tenant_id_16` (`tenant_id`),
  KEY `tenant_id_17` (`tenant_id`),
  KEY `tenant_id_18` (`tenant_id`),
  KEY `tenant_id_19` (`tenant_id`),
  KEY `tenant_id_20` (`tenant_id`),
  KEY `tenant_id_21` (`tenant_id`),
  KEY `tenant_id_22` (`tenant_id`),
  KEY `tenant_id_23` (`tenant_id`),
  KEY `tenant_id_24` (`tenant_id`),
  KEY `tenant_id_25` (`tenant_id`),
  KEY `tenant_id_26` (`tenant_id`),
  KEY `tenant_id_27` (`tenant_id`),
  KEY `tenant_id_28` (`tenant_id`),
  KEY `tenant_id_29` (`tenant_id`),
  KEY `tenant_id_30` (`tenant_id`),
  KEY `tenant_id_31` (`tenant_id`),
  KEY `tenant_id_32` (`tenant_id`),
  KEY `tenant_id_33` (`tenant_id`),
  KEY `tenant_id_34` (`tenant_id`),
  KEY `tenant_id_35` (`tenant_id`),
  KEY `tenant_id_36` (`tenant_id`),
  KEY `tenant_id_37` (`tenant_id`),
  KEY `tenant_id_38` (`tenant_id`),
  KEY `tenant_id_39` (`tenant_id`),
  KEY `tenant_id_40` (`tenant_id`),
  KEY `tenant_id_41` (`tenant_id`),
  KEY `tenant_id_42` (`tenant_id`),
  KEY `tenant_id_43` (`tenant_id`),
  KEY `tenant_id_44` (`tenant_id`),
  KEY `tenant_id_45` (`tenant_id`),
  KEY `tenant_id_46` (`tenant_id`),
  KEY `tenant_id_47` (`tenant_id`),
  KEY `tenant_id_48` (`tenant_id`),
  KEY `tenant_id_49` (`tenant_id`),
  KEY `tenant_id_50` (`tenant_id`),
  KEY `tenant_id_51` (`tenant_id`),
  KEY `tenant_id_52` (`tenant_id`),
  KEY `tenant_id_53` (`tenant_id`),
  KEY `tenant_id_54` (`tenant_id`),
  KEY `tenant_id_55` (`tenant_id`),
  KEY `tenant_id_56` (`tenant_id`),
  KEY `tenant_id_57` (`tenant_id`),
  KEY `tenant_id_58` (`tenant_id`),
  KEY `tenant_id_59` (`tenant_id`),
  KEY `tenant_id_60` (`tenant_id`),
  KEY `tenant_id_61` (`tenant_id`),
  KEY `tenant_id_62` (`tenant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=113 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO payments VALUES("1","2","0","DOWNPAYMENT","3500.00",NULL,"CASH",NULL,"SUCCESS","2026-03-28 23:33:56","7",NULL,NULL,"84","123456789","COMPLETED","2026-04-06 15:45:02",NULL,NULL);
INSERT INTO payments VALUES("2","2","0","DOWNPAYMENT","5000.00",NULL,"CASH",NULL,"SUCCESS","2026-03-28 23:35:21","7",NULL,NULL,"84","123456","COMPLETED","2026-04-06 15:45:02",NULL,NULL);
INSERT INTO payments VALUES("4","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 15:56:51","27",NULL,"8",NULL,NULL,"SUCCESS","2026-04-06 15:56:51",NULL,NULL);
INSERT INTO payments VALUES("6","1","0","DOWNPAYMENT","1300.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 16:56:19","3",NULL,"25",NULL,NULL,"SUCCESS","2026-04-06 16:56:19",NULL,NULL);
INSERT INTO payments VALUES("7","1","0","FULL_PAYMENT","5200.00",NULL,"CARD",NULL,"SUCCESS","2026-04-06 17:35:07","3",NULL,NULL,"11",NULL,"SUCCESS","2026-04-06 17:35:07",NULL,NULL);
INSERT INTO payments VALUES("8","2","0","FULL_PAYMENT","350.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 18:56:56","7",NULL,NULL,"26",NULL,"SUCCESS","2026-04-06 18:56:56",NULL,NULL);
INSERT INTO payments VALUES("9","2","0","FULL_PAYMENT","350.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 19:00:58","7",NULL,NULL,"27",NULL,"SUCCESS","2026-04-06 19:00:58",NULL,NULL);
INSERT INTO payments VALUES("10","2","0","DOWNPAYMENT","400.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 21:06:49","7",NULL,"28",NULL,NULL,"SUCCESS","2026-04-06 21:06:49",NULL,NULL);
INSERT INTO payments VALUES("11","2","0","DOWNPAYMENT","1300.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 21:57:58","30",NULL,NULL,NULL,NULL,"PENDING","2026-04-06 21:57:58","PAY-69D48ED624DEF",NULL);
INSERT INTO payments VALUES("12","2","0","DOWNPAYMENT","920.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 22:46:03","30",NULL,"29",NULL,NULL,"SUCCESS","2026-04-06 22:46:03",NULL,NULL);
INSERT INTO payments VALUES("13","2","0","FULL_PAYMENT","3680.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 23:02:30","30",NULL,NULL,"15",NULL,"SUCCESS","2026-04-06 23:02:30",NULL,NULL);
INSERT INTO payments VALUES("15","2","0","FULL_PAYMENT","0.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-29 22:11:08","7",NULL,NULL,"31",NULL,"SUCCESS","2026-04-29 22:11:08",NULL,NULL);
INSERT INTO payments VALUES("16","2","0","DOWNPAYMENT","140.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-29 22:42:41","7",NULL,"32",NULL,NULL,"SUCCESS","2026-04-29 22:42:41",NULL,NULL);
INSERT INTO payments VALUES("17","2","0","DOWNPAYMENT","120.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-02 10:42:39","7",NULL,"33",NULL,NULL,"SUCCESS","2026-05-02 10:42:39",NULL,NULL);
INSERT INTO payments VALUES("18","2","0","DOWNPAYMENT","520.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-02 22:05:18","7",NULL,"34",NULL,NULL,"SUCCESS","2026-05-02 22:05:18",NULL,NULL);
INSERT INTO payments VALUES("21","4","0","DOWNPAYMENT","100.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-02 23:09:20","8",NULL,"35","22",NULL,"SUCCESS","2026-05-02 23:09:20",NULL,NULL);
INSERT INTO payments VALUES("23","2","0","DOWNPAYMENT","120.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-03 01:25:25","7",NULL,NULL,"84",NULL,"SUCCESS","2026-05-03 01:25:25",NULL,NULL);
INSERT INTO payments VALUES("24","2","0","DOWNPAYMENT","800.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-03 01:32:28","7",NULL,"37",NULL,NULL,"PENDING_VERIFICATION","2026-05-03 01:32:28",NULL,NULL);
INSERT INTO payments VALUES("25","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-03 02:24:16","7",NULL,"38",NULL,NULL,"PENDING_VERIFICATION","2026-05-03 02:24:16",NULL,NULL);
INSERT INTO payments VALUES("26","2","0","DOWNPAYMENT","3000.00",NULL,"CASH",NULL,"SUCCESS","2026-05-03 06:26:58",NULL,"Robert",NULL,NULL,"","COMPLETED","2026-05-03 06:26:58",NULL,NULL);
INSERT INTO payments VALUES("27","2","0","DOWNPAYMENT","8000.00",NULL,"CASH",NULL,"SUCCESS","2026-05-03 06:33:50",NULL,"Junjun",NULL,NULL,"","COMPLETED","2026-05-03 06:33:50",NULL,NULL);
INSERT INTO payments VALUES("28","2","0","DOWNPAYMENT","10662.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:10:30","30",NULL,NULL,"31","","COMPLETED","2026-05-04 12:10:30",NULL,NULL);
INSERT INTO payments VALUES("29","2","0","DOWNPAYMENT","6281.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:12:38",NULL,"Zhem Kalaban",NULL,"29","","COMPLETED","2026-05-04 12:12:38",NULL,NULL);
INSERT INTO payments VALUES("30","2","0","DOWNPAYMENT","8500.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:16:44","7",NULL,NULL,"27","","COMPLETED","2026-05-04 12:16:44",NULL,NULL);
INSERT INTO payments VALUES("31","2","0","DOWNPAYMENT","9981.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:19:08","7",NULL,NULL,"23","","COMPLETED","2026-05-04 12:19:08",NULL,NULL);
INSERT INTO payments VALUES("33","2","0","DOWNPAYMENT","4500.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:22:42","30",NULL,NULL,"15","","COMPLETED","2026-05-04 12:22:42",NULL,NULL);
INSERT INTO payments VALUES("34","2","0","DOWNPAYMENT","9350.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:23:06","27",NULL,NULL,"8","","COMPLETED","2026-05-04 12:23:06",NULL,NULL);
INSERT INTO payments VALUES("36","2","0","DOWNPAYMENT","5350.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:35:26","7",NULL,NULL,"13","","COMPLETED","2026-05-04 12:35:26",NULL,NULL);
INSERT INTO payments VALUES("39","2","0","DOWNPAYMENT","9581.00",NULL,"",NULL,"SUCCESS","2026-05-04 19:23:08","7",NULL,NULL,"33","","COMPLETED","2026-05-04 19:23:08",NULL,NULL);
INSERT INTO payments VALUES("40","2","0","BALANCE","2500.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-04 22:56:50","7",NULL,"45",NULL,NULL,"SUCCESS","2026-05-04 22:56:50",NULL,NULL);
INSERT INTO payments VALUES("41","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 00:22:10","7",NULL,"46",NULL,NULL,"SUCCESS","2026-05-05 00:22:10",NULL,NULL);
INSERT INTO payments VALUES("42","2","0","BALANCE","7080.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 00:25:30","7",NULL,"46",NULL,NULL,"SUCCESS","2026-05-05 00:25:30",NULL,NULL);
INSERT INTO payments VALUES("43","2","0","DOWNPAYMENT","9081.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 01:20:34",NULL,"hihi",NULL,NULL,"","COMPLETED","2026-05-05 01:20:34",NULL,NULL);
INSERT INTO payments VALUES("44","4","0","DOWNPAYMENT","300.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 03:58:03","8",NULL,"47","22",NULL,"SUCCESS","2026-05-05 03:58:03",NULL,NULL);
INSERT INTO payments VALUES("45","2","0","DOWNPAYMENT","26212.00",NULL,"CASH",NULL,"SUCCESS","2026-05-05 04:14:55","7",NULL,NULL,"37","","COMPLETED","2026-05-05 04:14:55",NULL,NULL);
INSERT INTO payments VALUES("46","2","0","DOWNPAYMENT","1681.00","2000.00","CASH",NULL,"SUCCESS","2026-05-29 07:33:43","30",NULL,NULL,"15","","COMPLETED","2026-05-29 07:33:43",NULL,NULL);
INSERT INTO payments VALUES("47","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-02 10:02:21","7",NULL,"49",NULL,NULL,"SUCCESS","2026-06-02 10:02:21",NULL,NULL);
INSERT INTO payments VALUES("48","2","0","DOWNPAYMENT","500.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-02 10:03:03","7",NULL,"50",NULL,NULL,"SUCCESS","2026-06-02 10:03:03",NULL,NULL);
INSERT INTO payments VALUES("49","2","0","DOWNPAYMENT","5431.00","5500.00","CASH",NULL,"SUCCESS","2026-06-03 02:13:21","7",NULL,NULL,"38","","COMPLETED","2026-06-03 02:13:21",NULL,NULL);
INSERT INTO payments VALUES("50","2","0","FULL_PAYMENT","211.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 04:27:50","7",NULL,"51",NULL,NULL,"SUCCESS","2026-06-03 04:27:50",NULL,NULL);
INSERT INTO payments VALUES("51","2","0","","139.00",NULL,"",NULL,"SUCCESS","2026-06-03 04:27:50","7",NULL,"51",NULL,NULL,"SUCCESS","2026-06-03 04:27:50",NULL,NULL);
INSERT INTO payments VALUES("52","2","0","DOWNPAYMENT","2350.00","2300.00","CASH",NULL,"SUCCESS","2026-06-03 05:21:05","7",NULL,NULL,"43","","COMPLETED","2026-06-03 05:21:05",NULL,NULL);
INSERT INTO payments VALUES("53","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:26:36","42",NULL,"52","70",NULL,"SUCCESS","2026-06-03 06:26:36",NULL,NULL);
INSERT INTO payments VALUES("54","2","0","DOWNPAYMENT","1520.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:28:43","42",NULL,"53","70",NULL,"SUCCESS","2026-06-03 06:28:43",NULL,NULL);
INSERT INTO payments VALUES("55","2","0","BALANCE","8500.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:31:09","42",NULL,"52","70",NULL,"SUCCESS","2026-06-03 06:31:09",NULL,NULL);
INSERT INTO payments VALUES("56","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:40:12","42",NULL,"54","70",NULL,"SUCCESS","2026-06-03 06:40:12",NULL,NULL);
INSERT INTO payments VALUES("57","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:44:04","42",NULL,"55","70",NULL,"SUCCESS","2026-06-03 06:44:04",NULL,NULL);
INSERT INTO payments VALUES("58","2","0","DOWNPAYMENT","1400.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:48:01","42",NULL,"56","70",NULL,"SUCCESS","2026-06-03 06:48:01",NULL,NULL);
INSERT INTO payments VALUES("59","2","0","DOWNPAYMENT","1540.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:56:30","42",NULL,"57","70",NULL,"SUCCESS","2026-06-03 06:56:30",NULL,NULL);
INSERT INTO payments VALUES("60","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:58:16","42",NULL,"58","70",NULL,"SUCCESS","2026-06-03 06:58:16",NULL,NULL);
INSERT INTO payments VALUES("61","2","0","DOWNPAYMENT","1580.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:03:29","42",NULL,"59","70",NULL,"SUCCESS","2026-06-03 07:03:29",NULL,NULL);
INSERT INTO payments VALUES("62","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:05:37","42",NULL,"63","70",NULL,"SUCCESS","2026-06-03 07:05:37",NULL,NULL);
INSERT INTO payments VALUES("63","2","0","DOWNPAYMENT","1560.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:15:16","42",NULL,"67","70",NULL,"SUCCESS","2026-06-03 07:15:16",NULL,NULL);
INSERT INTO payments VALUES("64","2","0","DOWNPAYMENT","180.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:53:46","7",NULL,"71",NULL,NULL,"SUCCESS","2026-06-03 07:53:46",NULL,NULL);
INSERT INTO payments VALUES("65","2","0","DOWNPAYMENT","970.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:55:14","7",NULL,"72",NULL,NULL,"SUCCESS","2026-06-03 07:55:14",NULL,NULL);
INSERT INTO payments VALUES("66","2","0","DOWNPAYMENT","640.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 08:10:51","7",NULL,"75",NULL,NULL,"SUCCESS","2026-06-03 08:10:51",NULL,NULL);
INSERT INTO payments VALUES("67","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 08:18:19","7",NULL,"79",NULL,NULL,"SUCCESS","2026-06-03 08:18:19",NULL,NULL);
INSERT INTO payments VALUES("68","2","0","DOWNPAYMENT","7080.00","7100.00","CASH",NULL,"SUCCESS","2026-06-03 08:24:18","7",NULL,NULL,"56","","COMPLETED","2026-06-03 08:24:18",NULL,NULL);
INSERT INTO payments VALUES("69","2","0","DOWNPAYMENT","2560.00","2600.00","CASH",NULL,"SUCCESS","2026-06-03 08:34:28","7",NULL,NULL,"55","","COMPLETED","2026-06-03 08:34:28",NULL,NULL);
INSERT INTO payments VALUES("70","2","0","DOWNPAYMENT","7080.00","8000.00","CASH",NULL,"SUCCESS","2026-06-03 08:43:24","42",NULL,NULL,"51","","COMPLETED","2026-06-03 08:43:24",NULL,NULL);
INSERT INTO payments VALUES("71","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 08:50:17","42",NULL,"83","70",NULL,"SUCCESS","2026-06-03 08:50:17",NULL,NULL);
INSERT INTO payments VALUES("72","2","0","DOWNPAYMENT","970.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 09:35:21","44",NULL,"86","71",NULL,"SUCCESS","2026-06-03 09:35:21",NULL,NULL);
INSERT INTO payments VALUES("73","2","0","DOWNPAYMENT","640.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 10:48:24","44",NULL,"89","71",NULL,"SUCCESS","2026-06-03 10:48:24",NULL,NULL);
INSERT INTO payments VALUES("74","2","0","DOWNPAYMENT","11641.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 10:50:45","44",NULL,NULL,"59","","COMPLETED","2026-06-03 10:50:45",NULL,"uploads/receipt_59_1780509045.png");
INSERT INTO payments VALUES("75","2","0","DOWNPAYMENT","1890.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 10:59:04","44",NULL,"93","71",NULL,"SUCCESS","2026-06-03 10:59:04",NULL,NULL);
INSERT INTO payments VALUES("76","2","0","DOWNPAYMENT","970.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 10:59:44","44",NULL,"98","71",NULL,"SUCCESS","2026-06-03 10:59:44",NULL,NULL);
INSERT INTO payments VALUES("77","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 11:00:07","44",NULL,"101","71",NULL,"SUCCESS","2026-06-03 11:00:07",NULL,NULL);
INSERT INTO payments VALUES("78","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 11:00:26","44",NULL,"105","71",NULL,"SUCCESS","2026-06-03 11:00:26",NULL,NULL);
INSERT INTO payments VALUES("79","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 11:01:27","44",NULL,"109","71",NULL,"SUCCESS","2026-06-03 11:01:27",NULL,NULL);
INSERT INTO payments VALUES("80","2","0","DOWNPAYMENT","970.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:07:22","42",NULL,"113","70",NULL,"SUCCESS","2026-06-03 12:07:22",NULL,NULL);
INSERT INTO payments VALUES("81","2","0","DOWNPAYMENT","1200.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:34:19","42",NULL,"116","70",NULL,"SUCCESS","2026-06-03 12:34:19",NULL,NULL);
INSERT INTO payments VALUES("82","2","0","DOWNPAYMENT","320.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:35:36","42",NULL,"118","70",NULL,"SUCCESS","2026-06-03 12:35:36",NULL,NULL);
INSERT INTO payments VALUES("83","2","0","DOWNPAYMENT","200.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:35:55","42",NULL,"120","70",NULL,"SUCCESS","2026-06-03 12:35:55",NULL,NULL);
INSERT INTO payments VALUES("84","2","0","DOWNPAYMENT","1200.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:42:16","42",NULL,"121","70",NULL,"SUCCESS","2026-06-03 12:42:16",NULL,NULL);
INSERT INTO payments VALUES("85","2","0","DOWNPAYMENT","1160.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:42:52","42",NULL,"123","70",NULL,"SUCCESS","2026-06-03 12:42:52",NULL,NULL);
INSERT INTO payments VALUES("86","2","0","DOWNPAYMENT","1200.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:50:10","42",NULL,"125","70",NULL,"SUCCESS","2026-06-03 12:50:10",NULL,NULL);
INSERT INTO payments VALUES("87","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:50:30","42",NULL,"127","70",NULL,"SUCCESS","2026-06-03 12:50:30",NULL,NULL);
INSERT INTO payments VALUES("88","2","0","DOWNPAYMENT","800.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:54:12","42",NULL,"128","70",NULL,"SUCCESS","2026-06-03 12:54:12",NULL,NULL);
INSERT INTO payments VALUES("89","2","0","DOWNPAYMENT","400.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 12:54:26","42",NULL,"129","70",NULL,"SUCCESS","2026-06-03 12:54:26",NULL,NULL);
INSERT INTO payments VALUES("90","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:13:57","42",NULL,"130",NULL,NULL,"SUCCESS","2026-06-03 13:13:57",NULL,NULL);
INSERT INTO payments VALUES("91","2","0","DOWNPAYMENT","800.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:14:14","42",NULL,"131",NULL,NULL,"SUCCESS","2026-06-03 13:14:14",NULL,NULL);
INSERT INTO payments VALUES("92","2","0","DOWNPAYMENT","1220.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:16:33","42",NULL,"132",NULL,NULL,"SUCCESS","2026-06-03 13:16:33",NULL,NULL);
INSERT INTO payments VALUES("93","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:17:15","42",NULL,"134",NULL,NULL,"SUCCESS","2026-06-03 13:17:15",NULL,NULL);
INSERT INTO payments VALUES("94","2","0","DOWNPAYMENT","340.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:17:31","42",NULL,"137",NULL,NULL,"SUCCESS","2026-06-03 13:17:31",NULL,NULL);
INSERT INTO payments VALUES("95","2","0","DOWNPAYMENT","800.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:25:45","42",NULL,"139","77",NULL,"SUCCESS","2026-06-03 13:25:45",NULL,NULL);
INSERT INTO payments VALUES("96","2","0","DOWNPAYMENT","500.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:26:08","42",NULL,"140","78",NULL,"SUCCESS","2026-06-03 13:26:08",NULL,NULL);
INSERT INTO payments VALUES("97","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:27:53","42",NULL,"141","81",NULL,"SUCCESS","2026-06-03 13:27:53",NULL,NULL);
INSERT INTO payments VALUES("98","2","0","DOWNPAYMENT","200.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:28:11","42",NULL,"144","79",NULL,"SUCCESS","2026-06-03 13:28:11",NULL,NULL);
INSERT INTO payments VALUES("99","2","0","DOWNPAYMENT","180.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:28:28","42",NULL,"145","80",NULL,"SUCCESS","2026-06-03 13:28:28",NULL,NULL);
INSERT INTO payments VALUES("100","2","0","DOWNPAYMENT","720.00","730.00","CASH",NULL,"SUCCESS","2026-06-03 13:32:49","42",NULL,NULL,"80","","COMPLETED","2026-06-03 13:32:49",NULL,NULL);
INSERT INTO payments VALUES("101","2","0","DOWNPAYMENT","4000.00","7000.00","CASH",NULL,"SUCCESS","2026-06-03 13:39:12",NULL,"erish",NULL,NULL,"","COMPLETED","2026-06-03 13:39:12",NULL,NULL);
INSERT INTO payments VALUES("102","2","0","DOWNPAYMENT","3450.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 13:40:46","42",NULL,"146","82",NULL,"SUCCESS","2026-06-03 13:40:46",NULL,NULL);
INSERT INTO payments VALUES("103","2","0","DOWNPAYMENT","400.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 14:11:01","42",NULL,"155","83",NULL,"SUCCESS","2026-06-03 14:11:01",NULL,NULL);
INSERT INTO payments VALUES("104","2","0","DOWNPAYMENT","1560.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 17:49:33","7",NULL,"156","84",NULL,"SUCCESS","2026-06-03 17:49:33",NULL,NULL);
INSERT INTO payments VALUES("105","2","0","DOWNPAYMENT","1850.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 18:03:48","44",NULL,"160","85",NULL,"SUCCESS","2026-06-03 18:03:48",NULL,NULL);
INSERT INTO payments VALUES("106","2","0","DOWNPAYMENT","10481.00","10500.00","CASH",NULL,"SUCCESS","2026-06-03 18:25:30","44",NULL,NULL,"85","","COMPLETED","2026-06-03 18:25:30",NULL,NULL);
INSERT INTO payments VALUES("107","2","0","DOWNPAYMENT","1850.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 20:55:48","44",NULL,"164",NULL,NULL,"SUCCESS","2026-06-03 20:55:48",NULL,NULL);
INSERT INTO payments VALUES("108","2","0","DOWNPAYMENT","1820.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 20:56:10","44",NULL,"168",NULL,NULL,"SUCCESS","2026-06-03 20:56:10",NULL,NULL);
INSERT INTO payments VALUES("109","2","0","DOWNPAYMENT","1560.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 20:56:36","44",NULL,"172",NULL,NULL,"SUCCESS","2026-06-03 20:56:36",NULL,NULL);
INSERT INTO payments VALUES("110","2","0","DOWNPAYMENT","520.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 20:56:56","44",NULL,"176",NULL,NULL,"SUCCESS","2026-06-03 20:56:56",NULL,NULL);
INSERT INTO payments VALUES("111","2","0","DOWNPAYMENT","1850.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 21:45:58","44",NULL,"179","86",NULL,"SUCCESS","2026-06-03 21:45:58",NULL,NULL);
INSERT INTO payments VALUES("112","2","0","DOWNPAYMENT","8300.00","9000.00","CASH",NULL,"SUCCESS","2026-06-03 21:53:44","44",NULL,NULL,"86","","COMPLETED","2026-06-03 21:53:44",NULL,NULL);


CREATE TABLE `repair_job_services` (
  `job_service_id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  PRIMARY KEY (`job_service_id`),
  KEY `job_id` (`job_id`),
  KEY `service_id` (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO repair_job_services VALUES("1","3","1");
INSERT INTO repair_job_services VALUES("2","4","1");
INSERT INTO repair_job_services VALUES("3","11","1");
INSERT INTO repair_job_services VALUES("4","5","2");
INSERT INTO repair_job_services VALUES("8","8","9");
INSERT INTO repair_job_services VALUES("9","10","9");
INSERT INTO repair_job_services VALUES("11","13","9");
INSERT INTO repair_job_services VALUES("17","29","18");
INSERT INTO repair_job_services VALUES("18","23","19");
INSERT INTO repair_job_services VALUES("19","26","19");
INSERT INTO repair_job_services VALUES("20","15","20");
INSERT INTO repair_job_services VALUES("22","27","20");
INSERT INTO repair_job_services VALUES("24","31","20");
INSERT INTO repair_job_services VALUES("25","19","22");
INSERT INTO repair_job_services VALUES("26","22","25");


CREATE TABLE `repair_jobs` (
  `job_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `bay_id` int(11) DEFAULT NULL,
  `mechanic_id` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'PENDING',
  `total_amount` decimal(10,2) DEFAULT 0.00,
  `payment_status` varchar(20) DEFAULT 'UNPAID',
  `notes` text DEFAULT NULL,
  `walkin_name` varchar(100) DEFAULT NULL,
  `walkin_plate` varchar(20) DEFAULT NULL,
  `walkin_model` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `checklist` text DEFAULT NULL,
  `agreement_signature` longtext DEFAULT NULL,
  `agreement_proof_file` varchar(255) DEFAULT NULL,
  `payment_token` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`job_id`),
  KEY `service_id` (`service_id`),
  KEY `fk_repair_jobs_tenant_id` (`tenant_id`),
  KEY `fk_repair_jobs_customer_id` (`customer_id`),
  KEY `fk_repair_jobs_vehicle_id` (`vehicle_id`),
  KEY `fk_repair_jobs_mechanic_id` (`mechanic_id`),
  KEY `fk_repair_jobs_bay_id` (`bay_id`)
) ENGINE=MyISAM AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO repair_jobs VALUES("3","1","4","6","1","5","1","1","COMPLETED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-03-30 10:42:34","2026-05-04 11:20:53",NULL,"2026-04-07 08:10:18","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("4","1","6","7","1","8",NULL,NULL,"CANCELLED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-03-30 11:18:01","2026-06-01 07:33:10","2026-06-01 07:28:44",NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("5","1","6","7","2","17",NULL,NULL,"CANCELLED","6500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-06 14:42:55","2026-06-01 07:28:09","2026-06-01 07:26:53",NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("8","2","27","14","9","22","3","2","SETTLED","350.00","PAID",NULL,NULL,NULL,NULL,"2026-04-06 15:36:06","2026-05-04 12:23:07","2026-04-07 06:47:52","2026-04-07 06:50:13","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("10","2","27","14","9","24",NULL,NULL,"CANCELLED","0.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-06 15:59:36","2026-06-03 14:11:00",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("11","1","3","16","1","25","1","1","COMPLETED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-06 16:56:18","2026-05-04 11:20:53","2026-04-07 08:10:49","2026-04-07 08:31:52","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("13","2","7","18","9","27","4","2","SETTLED","350.00","PAID",NULL,NULL,NULL,NULL,"2026-04-06 19:00:58","2026-05-04 12:35:27","2026-04-07 10:36:00","2026-04-07 11:28:39","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("15","2","30","21","20","29","4","2","SETTLED","1681.00","PAID",NULL,NULL,NULL,NULL,"2026-04-06 22:46:03","2026-05-29 07:33:43","2026-04-07 13:48:11","2026-05-05 06:35:05","Brake System",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("19","2","7","18","22","32",NULL,NULL,"CANCELLED","700.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-29 22:42:41","2026-06-03 06:42:12",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("22","4","8","20","25","35",NULL,"3","PENDING","500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-02 23:09:20","2026-05-02 23:09:20",NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("23","2","7","18","19","37","3","8","SETTLED","9081.00","PAID",NULL,NULL,NULL,NULL,"2026-05-03 01:37:01","2026-05-04 12:19:09","2026-05-03 18:19:12","2026-05-03 19:37:03","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("26","2","7","18","19","37",NULL,NULL,"CANCELLED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-03 03:50:40","2026-06-03 06:42:16",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("27","2","7","18","20","36","3","8","SETTLED","500.00","PAID",NULL,NULL,NULL,NULL,"2026-05-03 03:51:21","2026-05-04 12:16:45","2026-05-03 19:38:00","2026-05-03 19:38:11","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("29","2",NULL,NULL,"18",NULL,"3","8","COMPLETED","3081.00","PAID",NULL,"Zhem Kalaban","ABE9215","Civic FD","2026-05-03 05:34:45","2026-05-04 15:40:35","2026-05-03 21:25:54","2026-05-05 06:40:35","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("31","2","30","21","20","29","26","2","SETTLED","5581.00","PAID",NULL,NULL,NULL,NULL,"2026-05-03 21:35:09","2026-05-04 12:10:30","2026-05-04 23:22:05","2026-05-05 02:15:46","Engine Fluid, Tire Pressure, Battery Level, Brake System, Headlights, Suspension",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("33","2","7","18","18","28","26","2","SETTLED","9581.00","PAID",NULL,NULL,NULL,NULL,"2026-05-04 19:19:11","2026-05-04 19:23:08","2026-05-05 10:21:01","2026-05-05 10:22:17","Engine Fluid, Tire Pressure, Battery Level, Brake System, Headlights, Suspension",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("34","2","7","31","14","45","4","8","COMPLETED","2500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-04 22:45:15","2026-05-04 22:59:56","2026-05-05 13:46:37","2026-05-05 13:59:56","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("35","2","7","31","9","46","27","8","COMPLETED","0.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-05 00:23:46","2026-06-03 14:11:00","2026-05-05 15:24:04","2026-05-05 15:25:12","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("36","2","7","18","19","43",NULL,NULL,"CANCELLED","6500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-05 04:08:34","2026-06-03 06:56:09","2026-05-28 08:05:41",NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("37","2","7","18","9","40","25","8","SETTLED","26212.00","PAID",NULL,NULL,NULL,NULL,"2026-05-05 04:09:15","2026-05-05 04:14:55","2026-05-05 19:13:43","2026-05-05 19:13:54","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("38","2","7","18","9","27","4","2","SETTLED","5431.00","PAID",NULL,NULL,NULL,NULL,"2026-05-17 19:51:26","2026-06-03 02:13:21","2026-05-29 06:35:02","2026-06-03 02:12:11","","data:image/png;base64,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",NULL,NULL);
INSERT INTO repair_jobs VALUES("39","1","1","2","3","1","1","1","COMPLETED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:29:43","2026-06-01 07:41:47","2026-06-01 07:31:37","2026-06-01 07:41:47","","data:image/png;base64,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",NULL,NULL);
INSERT INTO repair_jobs VALUES("40","1","1","5","1","14",NULL,NULL,"CANCELLED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:33:24","2026-06-01 07:38:13","2026-06-01 07:33:42",NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("41","1","2","3","1","3","2","1","IN_PROGRESS","5500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:38:29","2026-06-03 06:56:09","2026-06-01 07:43:50",NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("42","1","4","6","1","5",NULL,NULL,"PENDING","4500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:44:04","2026-06-01 07:48:16",NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("43","2","7","18","9","51","4","12","SETTLED","2350.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 05:18:36","2026-06-03 05:21:05","2026-06-03 05:19:17","2026-06-03 05:19:35","","data:image/png;base64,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",NULL,NULL);
INSERT INTO repair_jobs VALUES("44","2","42","35","18","52","3","2","COMPLETED","2000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:27:57","2026-06-03 06:30:46",NULL,"2026-06-03 06:30:46","",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("45","2","42","35","14","54",NULL,NULL,"CANCELLED","2500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:40:40","2026-06-03 06:42:36",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("46","2","42","35","19","55",NULL,NULL,"CANCELLED","11800.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:44:23","2026-06-03 07:15:30",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("47","2","42","35","19","56",NULL,NULL,"CANCELLED","11900.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:48:34","2026-06-03 07:03:42",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("48","2","42","35","19","57",NULL,NULL,"CANCELLED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:56:51","2026-06-03 06:59:58",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("49","2","42","35","9","58",NULL,NULL,"CANCELLED","0.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:59:27","2026-06-03 14:11:00",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("50","2","42","35","19","59",NULL,NULL,"CANCELLED","11900.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 07:03:58","2026-06-03 07:06:29",NULL,NULL,"","data:image/png;base64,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",NULL,NULL);
INSERT INTO repair_jobs VALUES("51","2","42","35","9","63","3","2","SETTLED","7080.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 07:06:01","2026-06-03 08:43:24","2026-06-03 07:37:33","2026-06-03 07:38:01","","data:image/png;base64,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",NULL,NULL);
INSERT INTO repair_jobs VALUES("52","2","42","35","29","67",NULL,NULL,"CANCELLED","11800.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 07:15:36","2026-06-03 08:10:50",NULL,NULL,"",NULL,"1780498707_ezymes_with_no_text_202605132335.jpeg",NULL);
INSERT INTO repair_jobs VALUES("53","2","7","18","28","71",NULL,NULL,"CANCELLED","900.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 07:55:29","2026-06-03 08:10:57",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("54","2","7","18","14","72",NULL,NULL,"CANCELLED","4850.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 08:00:24","2026-06-03 08:10:39",NULL,NULL,"","data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAV4AAACWCAYAAACW5+B3AAAQAElEQVR4AeydB7AsRRWGrxktFQNgFgOoCGYQzFnQMqBixACiQBnKnANgwoBCGcGMYkRUzGCOYBZRFLOIAUFFEXPg/+qxxb4bd+/uzHTPfFQfemZ2QvfXr/7b0336zPkX/E8CEpCABFoloPC2ituHSUACElhYUHj9VyABCUgAAi2awtsibB8lAQlIAAIKLxQ0CUhAAi0SUHhbhO2jJCCBaQn083yFt5/taq0kIIGCCSi8BTeORZOABPpJQOHtZ7taKwk0ScB7z0hA4Z0RoJdLQAISmJaAwjstMc+XgAQkMCMBhXdGgF4ugVIIWI56CCi89bSVJZWABHpCQOHtSUNaDQlIoB4CCm89bWVJayRgmSWwDAGFdxkoHpKABCTQJAGFt0m63lsCEpDAMgQU3mWgeKjvBKyfBLoloPB2y9+nS0ACAySg8A6w0a2yBCTQLQGFt1v+Pv08Am5JYDAEFN7BNLUVlYAESiGg8JbSEpZDAhIYDAGFdzBNvb6KepUEJDB/Agrv/Jl6RwlIQAKrElB4V8XjjxKQgATmT0DhnT/T5u/oEyQggaoJKLxVN5+Fl4AEaiSg8NbYapZZAhKomoDCO7fm80YSkIAEJiOg8E7GybMkIAEJzI2Awjs3lN5IAhKQwGQE+i68k1HwLAlIQAItElB4W4TtoyQgAQlAQOGFgiYBCUigRQKdCG+L9fNREpCABIojoPAW1yQWSAIS6DsBhbfvLWz9JCCB4gicJ7zFFc0CSUACEugnAYW3n+1qrSQggYIJKLwFN45Fk4AEOiHQ+EMV3sYR+wAJSEACGxNQeDfm4Z4EJCCBxgkovI0j9gESkMA8CPTpHgpvn1rTukhgdQLb5OdXxb4cM3VIQOHtEL6PlkDDBBDavfOMI2KnxE6KPSZ289hjY6aOCCi8HYH3sRJogMAmuefLYt+LjYT2sGzvHrtK7DexY2PvidHzTTZj8vJ1EVB414XNiyRQFIFdUxp6tWcmf3Js2xhC+9vkiOyjk18vdqXYzrEHxEwdElB4O4TvoyUwA4E75tpDY2fEPhCjV3uR5N+MIbYI7RWzjci+Njm94GSmEggovCW0gmWQwGQEdsppB8V+EftkbJ/YZWPfiD09tlVs+4WFBcRWoQ2MUpPCW2rLWC4JbCCwXbL9YwjpccmfFNsydnLsBbEbxnaIvST205ipAgIKbwWNZBEHR+BqqTFjtccnPzG2X4xx21OTHxK7Zew6sefEToiZKiOg8FbWYBa3WgJrFXyznLBv7FOxn8fwTtgx+Z9jb4ztEmPC7AnJ9cMNhJqTwltz61n22glcKhV4eYxhg9OTvy52h9h/Y++O7RbjnEcmPyZm6gkBhbcnDWk1qiFwhZSUSbGPJv9T7Imxa8VIH8n/9ohtGntg7KiYqYcEFN4eNqpVmpxAS2deI895fOwzMRYx4AZ212yTGMfF/evy2bl77PDY2TFTjwkovD1uXKvWKYHr5um4eH0lOd4GBye/Xez/saNje8U2j90shvvXaclNAyGg8A6koa1mKwRukqccEPt27PuxA2MI69+SM2b7oOSXiLHS7M3JWfyQzDQ0Agrv0Fq8hvrWVUZcu/Ch/WGKzUKG5ybHt/aPyd8au3fskjHGbN+V3GGEQBh6UniH/i/A+q+HAMt1X5kLWUH2xeRPjV079usYngl3Sc6Ksj2Ts5wXL4VsmiSwgYDCu4GD/5+eAD27r+Yy3KHG7YU51sfExNcbUjHGYlmuS1hFVpD9JMdeEbtt7MqxR8U+ETNJYEUCCu+KaPxhYwIb7RGM5Zk5ctMY7lDjxvHb5HjtiRCL90sl3h77S+xDsUfEtoixfPdFyYmdsHVylvF+PrlJAhMRUHgnwuRJiwg8P/uIL709RGfcCEFYswi9OHX7QeysGG5eD07OhNjXk7NE9wbJifz1rOT0+JOZJDAdAYV3Ol6evbDAzP1TzgXxsOS8Zo8bIQhzuKqE5wGBwf+QUj8tRhyECyb/QoyYCSxwoHdPUJrv5phJAjMRUHhnwtf5xV0UgN4uz0Wo8FFlu0ZjwQJDJHgiUA8+iXOZVISgNEcmv2qMIRPGr3+cbZME5kZA4Z0bykHciB4uM/a/T22fHasx3SuFfl+MrzMgqvTgmTCj1759jl8/xtjur5KbJNAIAYW3Eay9vCljuqPeLmOdTDjVUlH8aon2hbvX+1Po+8RIuHrdNxv0fhmn5usN2TVJoFkCCm8DfHt6S0SXsITEG3h9BXUkqheuXV9KWVlJxlgtn8L5Tvbxu+X7YyxuoPebQyYJtEdA4W2Pdc1P4nV8NKFGb7fkujAUggsYK8dek4LeIkZMWxY2sMrsRtmn90uwmmyaJNA+AYW3feY1PpHeLuVmtRYTUWyXZHghPC8FIhjNx5LjAna+5CxkeEjyS8fo/RpAPCBM3RMYjvB2z7rWEjDpRC+SCbWSeruMOT88UPliA363lI3wi8RMYFXdNfMb5T4iORHBkpkkUAYBhbeMdii1FMQa4FMzlI/X9xIm1AityNJdgoi/KQXjiw3/TP6WGDEUtklOD/1nyU0SKJKAwltksxRRKCagCF1IYehVMjnFdhfGxx9ZikyoRSb3WLp70RTkczE+i4P/Lb3fT2ffJIHiCXQsvMXzGWoBmXwi1CH1ZyXXndho2Ri3ZUyZxQt8/JHgOwQXJyIYcRK2S3no/fIhSOLdZtckgToIKLx1tFObpSSG7Kh3Sy/ypS09nCGCvfMsxmRPSc64LRHAtso2iVi2RAi7enaIk0DvN5smCdRHQOGtr82aKvHFc2M+wMjqNHqQiBzjpjncSFostCflKYfFdo/hL8zKsmOzTaAaYtvy9QY+BplDJgnUTWA54a27RpZ+PQToRTJ2ygcYf5kb8Ao/b5FbS2jxq+XzOEQ3I/oXix12Tln4Hhk+udk0SaAfBBTefrTjLLUg6haiu0NuQsAYRPdr2Z41TSu0rCTj8zhENyPe7azP93oJFEtA4S22adZVMHxbWSzAlxAIZcgqLVZr3Tl3IzgMr/GMo/KpccZJeY1nSS1eAx/POYguE1nZnDoptFMj84LiCTRUwDaF9wKpA2N1OLazBPX22WetPBM4hOd7Z/YJLE3EqK6NQCollIUgLvQ+8VuFz9FhxGdnWD1GzAFm/An8cmaO/zv2jxiv5UTWOjnb34rxTbBjklMnJq4YRz04+8SWJQrXhbLNCi+GGf6a7UnTJEKLsI+GDuzRTkrW83pPYBrhXUs4WbKJ+8/bQo3PpPAVghOyzZgha+X/k+0zYny1gFdafC6Pyj5O8Agtr5m89iLCXRu9wxLKsmv4MASA3yp87pF9FgkQuJsvITDjz1jopjlO4O5/JWdhAWL8o2wTHIZlskxSfTD774gR4OaQ5LhnEcsAcWSFVw6tmtYSWibDuNe40DI+69DBqlj9cYgExoV3vwDg8yYj4ST6PtH2JxVOlmzi/sPaeGbEb537EduUgNJ83vp/2ac3xqssgvDZ7NOjY+acHhg9MXplhOfr2igPfxRKKAfRs1gkwDABQoxPLYFfCHXIcAI9SSJxXTg8GWpgMQFDDXz19sY5xlADk1T8MSGGwT45xmo04ukS/BtxzKElCaHlXHrJuHct53UwLrT8AeBeCu0SlB6YL4H67zYuvIgMgaBHwnmrVI/Z5cXCyVJMXmEXCyfC/bhcgzvSPZMTvZ9e2ZbZpkc26jGznh5BWDzUsG/OI04qsQG6Nnrcu6U8JZSDeLEsEhgNNbCKjKEG3iYYasAbgDcKhhpS5HWn5YT20NwNwR+5dym0AWKSwKwERsK7eW7EB/3olTLmuppwrjRGu3ioYdRjprdUwhr/VNF0LoHLJSfGAW8ZeBDQRvRoFdqAMUmgaQIj4WU2m2cx7sqrP2O0CidE6jaGH5jI5C3koFSFSTTGf3+XbXrOeDhsm217tIFgmomAF09BYCS8vPZzGf6c5Fp9BBjC4U0FNzEWItCTJWoXE5ksA2YoibFexmIZmsCNjHFshg8YUuK4Y7T1tbslrpCAwltfo+Gny8Qlgb35qgICijsZQcDxXMBN7P6pFj3ZZAvENECImUxDmBFoJuMYw2ccG7FFpDlXk4AEWiCA8G6d52C4euEzml1TIQToiRKjgGhcH06Z8AjBMwRXPVzBmJDEw4HJSybZ8NdlSGGPnMsQA14ORPHCFQ33MYaQuEd+Ng2BgHUskwDC6zBD922D+xe+tMTAxZ0Pdzu8FHDnw/f2GSni3WKsMPt7cv5A4v+MWxh+vUyW4Va2S37j22iHJ8fzBL/ebJokIIGSCIwLL+5hJZWtj2UhAthOqRh+uSw2YUz99Oyz0oxvhREDF3c+fHRZEIG7GL7NB+Qc3MqIUXuxbO8YY1EFCyGYEOWzPDlkkoAEaiCA8I48GhCBGspcSxkRScZQEU0msVhJdlYKf1yM1WMsNoH9ZtlHfPnDhxgjyqxMQ6RZIIFv8/45h4UULAPOpqlqAhZ+8AQQXnx4WcaLMAweyBQAtsi59EwZItgr2wwRED+BGA/EsyWQ95E5zocXiUnBODrLphlG4PtlDCtwLa5c3IshHxagsFji+Fx3dswkAQn0kADCS7Xs7UJhgyGC44KKNwATWSxvRhBZQs3462k5HRFliACxZIiAlXrEeOB7YHyihgmxA3MeE2QsnyYgDav2HppjfF4Hv9pTs22SgAQGRGBIwjsuqKzOm1RQ+WItrlvESWBslSXUjL/iBXJi/q0QgAY/WQyfWFy9iJdAcHGC2vCRRj5bw7k53VQmAUslgfYI9EF4EVR6mry2jwsqk1Ir9VDxCFhLUHHNQkzpsTIey3gtrlsI6iZpIoZo6MWyKGHP7GP4xBKGkQhhOWSSgAQksJQAwktEMiZ3lv7a7ZFJBBV3KV75GVvllX9cUInGtVwPdVJBxTULMaXH+uqgYIKM4DQMIbAiLIdMEpCABKYngPByFfFwuzJ6pixrJR/1UCcVVMZMR6/8Ciot2S+zNhLoJQGEl0DbhEHsyuiZssqKfNRDVVB7+c/NSklAAhBAeAme0qURdPy9KcxKY6i+8geOSQIS6A8BhLeEYN8EdXEMtZJ/VxZTAhKYjQDCO9sdvFoCEpCABKYioPBOhcuTJSABCcxOQOGdnWEZd7AUEpBANQQU3mqayoJKQAJ9IaDw9qUlrYcEJFANAYW30aby5hKQgASWElB4lzLxiAQkIIFGCSi8jeL15hKQgASWEhii8C6l4BEJSEACLRJQeFuE7aMkIAEJQEDhhYImAQlIoEUCxQhvi3X2URKQgAQ6JaDwdorfh0tAAkMkoPAOsdWtswQk0CmB1YW306L5cAlIQAL9JKDw9rNdrZUEJFAwAYW34MaxaBKQQDEE5loQhXeuOL2ZBCQggbUJKLxrM/IMCUhAAnMloPDOFac3k4AE2iRQ67MU3lpbznJLQALVElB4q206Cy4BCdRKQOGtteUstwRKJWC51iSg8K6JyBMkIAEJzJeAwjtfnt5NF9b4mAAAATxJREFUAhKQwJoEFN41EXmCBPpAwDqUREDhLak1LIsEJDAIAgrvIJrZSkpAAiURUHhLag3LMjQC1negBBTegTa81ZaABLojoPB2x94nS0ACAyWg8A604a32ygT8RQJNE1B4mybs/SUgAQksIqDwLgLirgQkIIGmCSi8TRP2/vMh4F0k0CMCCm+PGtOqSEACdRBQeOtoJ0spAQn0iIDC26PGbL8qPlECElgPAYV3PdS8RgISkMAMBBTeGeB5qQQkIIH1EFB410Ot7GssnQQkUDgBhbfwBrJ4EpBA/wgovP1rU2skAQkUTkDhbamBfIwEJCCBEQGFd0TCXAISkEBLBBTelkD7GAlIQAIjAsMW3hEFcwlIQAItElB4W4TtoyQgAQlAQOGFgiYBCUigRQIFCm+LtfdREpCABDogcA4AAAD//4ho+aYAAAAGSURBVAMAqMA/WnxyXhIAAAAASUVORK5CYII=",NULL,NULL);
INSERT INTO repair_jobs VALUES("55","2","7","18","22","75","3","12","SETTLED","2560.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 08:11:35","2026-06-03 08:34:28",NULL,"2026-06-03 08:12:00","","data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAV4AAACWCAYAAACW5+B3AAAQAElEQVR4AezdCbx1ez0G8ENpMpVKSTQIUYRQlKmSigypqCRFhZQmRRqoUEklSpOuiBAiShSRRBlCqBCFoqJBmq5Uz/fed9273/2+5z377Hmv/ZzP/3fWsNf4rLWe9fv/pvWhB/0rAkWgCBSBtSJQ4l0r3N1ZESgCReDgoMTbu6AIFIEiAIE1Sol3jWB3V0WgCBQBCJR4oVApAkWgCKwRgRLvGsHuropAETguAuNcvsQ7zuvasyoCRWCLESjxbvHF6aEVgSIwTgRKvOO8rj2rIrBKBLrtBREo8S4IYFcvAkWgCBwXgRLvcRHr8kWgCBSBBREo8S4IYFcvAtuCQI9jdxCYh3gflNN7aeTHtlCelWP6k8j3RG4fuWnkCyKfHLlEpK0IFIEisHEE5iHee+WoPz9yzy2Ur80xXTvyiMhTI8+OvCTyD5G3RP4v8h+RV0ReGHlm5KciD4l8d+Q2kRtGPifyiZGLRdqKQBEoAktFYB7ivXuO4L0RjeaLiLdBvAgelYP6jQht/GkZPifiGF+T4dsjF4xcNnL1yJdGbh759sj9I4+JPD3yO5G/iLwu8s7I/0ZeG/nzyPMilrGsdaxrG7Zlm7Z9gSzTVgTORaD/i8BpEJiHeGmSN8m2aI/XyvBKEYS3aXl0jsMLgNZ774x/S+SrIjTgq2R48ciFIx8fuUbk+pFviNwlwnzyExk+I/L8yMsj/xZ5d+TDI1eIXDPyFRFaMe2YlkxbpjXTnmnRtOn3ZRnaNS37jzPuRfC7GdK8vyND2CHpj8x4WxEoAnuIwDzEC6bfz7+viWjflX+PjOxCOzsH+YbI30Scwy9n+PjIgyN3i9w6Mm1qQJBeLp+X324cuW3kHpEfijwx8quRF0X+PvKmyPsj7Mnsyl+Y8a+OfHmErdm+aOFI+n8y780R2vWvZejFYbs3yziSv3SGbUWgCIwQgXmJFxS/nX9fF9FomojI+NhkFlPDl+Skrxa5TISp4VIZXjVy3QgNHLH/ZsafFGHKeFWGtGnLsSfDkQlHrwGRM2sg8Xdkub+NPDdCu/6+DL0crpPh5SNtcyHQlYrAZhFYhHgd+a/n360i2v3y7wGRtoOD/w4Ir44MpgamDJrvnTPvRpFPi3DcsQkz19wy08wjzB0cgn+V6bdGPiKC0Gna7Mk/nOmfj7w4whTC3PNPGae9n5XhD0TuEGFGYV65UMbbikAR2DIEFiVep/OL+ceemsEBze4+RiozIfDGLPWyCDsxhyBzBxPOZ2fex0SYLNijkfZdM/2jEeYRDkP2ZM7CT8q8L4u4Bgj+pzP+gsg/RjhB/z1DL4A/zJCd2XLMHrafWW1FoAisG4FlEK9jFkFAmzP+8PzjfMqgbUEE3pb12aOZKX4y415qHIIchpfL9EUjTBrs0nfM+EMjPxtBsiIxPpBxzkS25i/OOMKlGSNgWjny/oPMZwJhLuKM/JRMb6J1n0VgbxBYFvECzMM7EK5wq4GI/VZZDQLvyWaZNERiPCXjTD23y1B4G4eg63vFTLNBPzBDjr1fyJBDj+2aqcNvSJuDFMHbHhMG2zJ7M/NGteSA1lYEloWAB3NZ27Kdx+YfrSyDgyfknwc2g7YNIiAeWdSF8DcarXC4z83xiNYQJifiQmQK+7KwN5oyEwbbsggLDr1pLZlG7UVbLTlAthWB4yKwbOK1f3ZI2pVxD+zgfDNd2S4E/jWHwx78uAzZl8Up05TFLou2uFXmsxtPa8nMFodpyezJTBnInL1aaJxoj2yqrQgUAQisgnhtl3Y1hJd5aIVLmV/ZDQTelcOURMJxymE6qSVLpZ7UkoXHTWrJ7MlsyTRoUS9C4/4z22MWEYHBpiz772GZh5yF25WcA0bb/iCwKuKFoJRadkPjEgRkbBmv7DYCwtgmtWThcZNaMtMEW7G4Y0MELlFE1qAIDDZlRH7fwICcFTYayFkUhvRu5CxEjvYscSWLthWB8SCwSuKFkiphvPHGpc6KLzVeWQSB7Vx30JJpssLfvjOHachk8bEZF7csYsI9wAH4/Zk3Sc7/lWlxx1fOEDkLkaM9C7d7ZeZx8pWEA0Tb7iOwauKFkPjTJ2eEw0bXU9ZVJtv2DAGZemKLabJC3hDpJDlLkUbOnxpckDM/ASfe6zMtZI4mXRIOGG27j8A6iBdKd8o/D5tMLJovr3pmtRWBkxBAzooLIWd+AmFxUqNvkKX0nKZJmNlDMonkE+Yspoks2lYEthuBdREvFHQvZV1dMhM038/IcEStp7JCBH4v29ZzQsK04YGETQ+1oTlwmSaGWPKs0lYEthOBdRIvBGRd0XhlUyFfFbzMrxSBWRGgDQ8krMymJA8JJLOu3+WKwMYRWDfxOmHhQwqKc6IgYeFJ5leKwHERUJdC2rPwNusqLvTjRipFYJsR2ATxwgP5ChlSpYvmy+tt/rKl2xsvAhI7xAeLBXaWQtcUFzJeKQJbjcCmiFe8pqwmH6b0sNB8P3qrkerBbRsCQhVVWFNEiJ1X6Nq2HWOPpwicFoFNEa+D8QUG5PuXmVBtC/leJONtReAoBPgIpDUr5uPF/WdHrdDfi8A2IbAR4p0AQEYTs4PP5giaZ3aY+LmjReC0CCiD6QdfQfGpJeOVIrAzCGyaeAElFpPmK1VUkRaar/mVInAYAgPxqqZ22DKdXwS2FoFtIF7gKJ5C8/W1BLY6GrCYTL9VisA0AiXeaUQ6vVMInE+8mz9shbeR7/tyKKIdZCEpWyif/yszr60IQEBJSk61v8uEFOQM2orAbiGwTcQLOV9GUDz9hZmgBX9Chj7y+FsZ+mKCMoW3zbgHL4O2PURAfQenXTMDFCo7icC2ES8QfUX3ehmR1aYalS/n8lrzYst8U/PB98I8eIp3KzWYxdv2AAH3wy1OnKfEiROjHRSBpSKw8o1tI/FOnrQ6rT+YGeI0ESyiRbiZdSBbSZYSzRgxC6hv8R3IjFM+Lqflpeye/dOM+9JJBm1FYPcQcBPvylH/cw5U4WyRD0wNTA5MD0wQCHfQjBExQh4cMFmtbQQI+JKJXpC6DL5wMYJT6insKwK7RLyT1+itmfD5GN9z89FGH3HkhOOMGzRjn6R5S5ZjmmCiUJIyk207iMDP5ZiViFQQ/dYZb9tDBMZ0yrtKvNPX4DmZwelyhQyFoSmy/dcZv0Rk0IzfkXFOOs46TrtMti0JgYtmO8p8Ks2ocM2rMi0qJYOF249kC98Ucf2Qri9VZLKtCOwuAmMh3skroP6Dz8p8VmYKS7t3hgryZHAgLG3QjBHD/TLzMyNtsyHg0z16F0/J4lK91cl9XcZ99kfNBMXI75BpX5HwAly0Nq4CON+b7WlIV/Ux45UisNMIjJF4Jy8IzcvXCXy/67L54VsjyOHsDBGDLyHTjCVscNbozuanvW7s52yowvr0HNS7FWOtLsKrg4wqYHBUI0H0ibKeYq9h7esRWeScBle29nMm5vjnCxRs+lbVS9FbMV7ZJgR6LHMhMHbinQTljZl4auTrI+y9N8tQt1hpwUEzFj9smkan2+zji1lstO3COTMvnJdn6PtmQrSE6r0k02dFfOcMTlfLuG/mvTZDUSW/lKGvidwow6tEmG6QLo04kwfPzT89jgzmarfPWvePaOy7TzRSKQJjQWCfiHfymtHenpUZ3xYRpkTTRUCcN5fJPBodzZhd0VD32fz8NIp205wFp+PbMmSKQZIywvQKRIlIZBFFIESPA9OXgsVRXynLiyr5xgw5LDkwacZIV6q3l5a6G0w6WWSudp+s5QWZwcEL8u+bI21FYFQI7CvxTl9E2p4H/tPzwzUibL9swDRemu+gGdOIERUNOYvtVFP9zbfKaP7PzpFzOirDyVZLexUXzWwgSkR43m2yzIMjQvZoxOy4mTyvXStjzA40U+uwrVvPtvPTXM3L7+En1rxvho4pg7bjIdCltx2BEu+pV4iTiCf9uvlJF9p3vQb74qAZswmLK0bOCCiLbmVjh2WnVdOAg/EuOUpf+0CkHJBMA9fMPNor7VKluEyesSHnJ2UJSQwcbTRkvQc289dn/rztZ7Kil1oGB3oYjzBSKQJjRKDEe+arqlraE7KIrjm7MIJicxQfrNuNbBAQYntkltNdz2CjTRyzSADmAtosOy07rBcFbZJWynQwEPKsB/thWVAW4b9keMeI9qj8Q8TswBmdq8FVOODtsjatGtbsy5lsKwLjRKDEO/t1fWcW1SVnc7xkxsUN0yIlbSC2e2Uek4VpXfp1dpMvnX07Hl/glblHY0euYl6Fz4k+mCTkLH6sJqoA4T4wa7lnnpEhh5tzlsySybmal5djvknWFpYm+mToXWTWqFpPpgich4CH6LyJjhwLAYSGKCRt0HRpvDRf5gldet5/9tQnZ6u65BkstbGr2qcQrzdly4+LOB6hcmoaKLE5EDLbdH4+dhPS9Yas5Vx9bseL5gaZFlPL3JLRuZv6G0hX4Rs1ORz7y+beWlcsAjuEQIl3ORfrj7IZH19kM0Uo4oNfkXnsqSInOKFEEIgkuHnm67ZncOyGbGncIi18s47GaZ82ZB9+89FQmV6LfMnDi8RndTjORH3Q4jnjkKOkCftbRJgsXpwNXDFiP7ZLo85kWxEYPwIl3uVfY5XSEJaMOBESuuc0OoSIvJ6ZXQpTEwsrcoCNM7MObdNk+7QsKdIigwMaou0IdRPOxf78Hj/MKdJ+hZExmYjRfXu2g+Rp9WpjZHKh5oUjKQImxp+XrTEzcNBldP2teywCm0CgxLta1EVI6K7rTl81uxIiJRJC4sItM43MkLCPfPLksx1n9sGZyJbGKZVW119EhZhapgbrzSuXz4pMFY5X3O4HMs35Zr6Ek0wu3JhbZMA5dhujod/YSKUI7BsCJd71XXG2WCFSwtQ4le6eXbNxZnAg6UCsMGeYJARmhEnNdpJs2ViRJNurdReRi2VlLwYZaZxzmTxgz6XhCjdbhiZKs6XlIlpmEWYZLyIauv1VxoMA/8ZjcjrudQpGRttOh0CJ93SorH4eolPHgANMIZnJ4i/MBsMRcNapM3ynzFgW2WZT57R75r9IAmaRC2RcogTTCAKeJZ43qxzZprVc+2I/Zno5fOX+sksISMzh02Bi4wtwP3vBCrU0vkvnsrZjLfGuDeqTdiTci1ZAs0XAUnYtwLbK/MD2+f7MUPgb8b4m4+onMFUsmjWnDoIUX8WDLpXtSvuVGMLEwNSQWQs3Wu5js5VJLXdwOmZ22w4iwMl67Rw305aUbh8bFc8u0kWmp/jw/Hxeo0y4t8+b0ZHzESjxno/Fqsd035EoLVOCA63APmWMsXuy2SJADji2T3ZeYVs00XdnQRXDHpahMC7JEeooDISd2Uc2yRMyyzw0CJ1jTuIDJxrCP3IDMy4gYoG55K4nlh+0XBrRiVkdbCECk8Tq/mRyEnHifpPYwrQlLVwMt5e39Hr1rqdPxX3F4Strcvq3Tp9AoMR7AogVDpCoxAvmBWQp04u2K7oB2Uq0dYzsaAAAEABJREFUOJ0Zwc3uJqeJImFOLnZfYWmSI5C41F9EThtmItC1Zy4YHgg3P82W800tisvlPGXjKQLEMSfVN7NmaUcu41wcn4gFpSVpz9Vyj4Rt7Qt4WUvw8fJGrApDudcmiVWPTNKMl7IelkL37jvV606XMDPpg3Bf0YrXfmK7tMMS72quFuIRY8uLr0TiLU7sRqgWohXhIKrBzX7ipzMO/j+/CutSCQypIlj1EmiWiJw2jLx17XXxdAFVYJMyzJYrkUIyx0uzHVq0B2Weay/0iz0vmzmpseV5mYgjFhEhhtgLoFruSTCtfUIIo2pyXvjMV8IDvawl+Hh5I1b3ImJ9c47O9fqVDCXm6LFQGKSaI92LZz6t2P2nB6aXRLP1wl2mwze7GX+b5+EbPyrzn6GIBbV83cRuXmm17LO6225QcbtMC/Pv4dw11Ta4c0Y9CIr4IFzCKYb48tOB+rmGg3Da0UZelBm0b2ROWxZlILMNKdOOpwXhD7+pi8uexySSzRx8Uf7ZHk+2spG0eCYUTsP81LZmBJiQvPwen/0iWISJcPWOEPBHZb6UcsoAUlUXQ+y2+ZJ99FAoCciWQ5dycOWsg3QpEWpzIGvX2j1As51Vechm2gYESrwDEvMPEZyiMbr7SEw3Hq5qDjAPqONAS1zFDYpMPQTCeDxEhh+SU6HRshurPCZUjfYilI292HEyN2SxA9qyl4WHyENHO54WyRrDb+J6rSccDNkiXeTr5aKAkAfVg22ZymoREIni2qno5ish7Pecpsw9XsZMChy0wrq8TGVMun7IWb1k18s9ilDFknO0MhMxJyBuhOzFTAO2jmm9OM7Y4eW+2jMc8dYRxIhPb6WnJjPt0dmD2Fvdft19mi6CYxdDhLTFLLL05sFBokwNNGsPGTLlfLt69jZ0/Zga1Mdl0xMRwV58nfyOoL0waDNI1wPn4fVgTYtzHH4zTvu9W7bBvJDBAaedb6zRoExXVoMA+zxnqJrFXvDvzW4MTZvvd6TJbs+eL2xPos40OWe1k5p7VZw1UxTHqGL40rn1zqR004D7Mj0JssUnSrzHwxBZIVYanm+KSYJgR2Pv4unVXUNwvj92vC0fvTTNWZfRvmkqNBZryXqjWSNTJSCF+Zh/lDA1qI/g2CVR0Ih0JaeFBuw3RX9UOGOuoDk9PzugCfOA21Ym25aIAC1TSB4nJU2WRusFSMNFpjRe96CypWz/Xn7IFwkjY6TsW3iHHRJi9vIWtaB3hAuQ9g2zgl4Mf0RG21aBALBXsd2xbZNDjO2WR1cxHJoi55WbHhHRGhXyPue8l/yPFkvjkEzBSWLfPNEyy5gKmAJWpVkPp2K/iv7INuO44/H2gHLGDMt0uBgCXmaKG8lgdL2RLRORLj4SZg7w8qOVipTh5NLTYVZgXrD8LEfgWrLxe+EOL289NhEwSNsLdZbtdJkFECjxHg6em1q9Ao4GNzzbrYI2ogZ0q0UuuOnFLR6+lfl+0f0T0sMuTIOmabKrqW6G8MRQOjbOtPn2MNtazAhC0Wja1vCAcp5xspmuzI+Auhx6Krr5XmqupSJHana43sxWHLEiB9jqOcA4yFwLDjOOs+Pu/aFZwfpiyhE53wPC56h1X+fntnUgUOI9GWVdtXtklq9K8ArruqurQJvw/TFRCjQDmsIy6hhkVyc1XmKxlbp/uvCiFmi3ogUQva80rFojcX6cMQiXrVAoGtMJwveA+grxSQfdiZkQUBdDOB5TlZc13wDHlW4+u7z7iQmJKUEWGLOVnpZ7gq1+pp0cspCXJRLXS7KIqBjONNE2TBjmVdaIwP4Q75lBpQUgVzchGyfzAY2CKUGtWPYzXTSEeOYtHf/XSe1WwoRwHbY5XU558LRb0QKO5/hbn20NcZzCh0QpeMjZdREujzfSd4yrJvzZjnS3lmKCYhrQrfcFE4THVCUqhF1c9MkDckpsqpJkOGS99CQ3ZPZSmvAy1/T62Zrem/tLHLiC+ZnVtgkE9p141RTQ1UOq7GiuAXspjZYNjSlBLrr5yxaazLR264ETMaAbqoA6Ilz2fie3x8HiCxnstswHCED9CMkYojTYF5H+5DodPxwBL2ymIddVkoH4aBEjcLaWUD4mIr0HLzvRJ7r/ogj8vmwRFsb+K+TQV0n0ZoSDLXs/3d4xEdhn4vXWp9Hp6oFNAoLuHbsbG655yxaaI2cZ2+3ptFtdTC8C5LfsfQ/bE/srZIwphSaG4C+SH2lfvONMGjBhbsnstjMgIKTQi9LL2ssLZq4vrRKmMBaCJ6FEEoJQPt19vQfO2TNseqGfFLOh5VIcbIiTjuNulfeV/VRmRGDDxDvjUS53MVquMB1Ey/Yl7EbXj8eeQ2O5ezt3a5xUwsCYKmhEbLeDdsvWhvxWrd3OEvtLO9IFPveo+1+vh5lJT4DHXzQHB5gXNrOUcC4VuESWWFbatJ6DeGnXWFous40Uaum660CUj0IxG9qtqBP3tjjudey7+5gRgX0jXiYFSQc0ABBxLugGrqI+LO1Vdhcy56QSBobUVAdju/U77XaVD+SyY39htsvCwSUpABl5EYm99iKUhCJiRLQATVGEgQQFWizHopeiGFoVu2iOnKwcserPWk8kguur7gFyFh/rPlsnVsxTIiD4KOzXvSXOehX3tu1XFkBg34hXpICuNE3FTSmcZgH4TllVd1IBEhoHbUN2F42WhsRJ5eEQluZBPmXlJc4QiiYWdJOxv0s8nUM3JYlAppUuP3upAkAwd13Zrmma7Kqw0M3m4JI0IqpABIGXINMA04tynMK1aIpCrC6UvXopwlDareQC4XScnggO+QrLEmlyVpa13Qw20pwvxxl7vGOWdcYEspGD6U6PRuB0xHv0Wru5BNMCuxttRowuYlzWmXhgaT40JN06NjbjTBocLoOTykOxrH1ObwcJiM6QX+8FIxZ0E7G/08c1yzQC9VJyzGJWr5eVdO1pkrrqsqhobmzvHFay8/QkRH9Ik/UiZTflQNLLUMiH+Yb5iJPQdkUNvCfbpaXaFgcY04osL5EG7NvCvfREJKa4V7xImaNkijke4XS2yzHKbJTNbbQ5Jo455yvO1wvFiwNeGz2w7vzMCOwT8cr2gQZvMq1Td1/FMPPmEV1LHmt2PV1UGpMCNR5oGgcioX15GObZ/qzrOC+EJBuJKQVpOCYaNu2eRoaUZt3ePMsdRZxioL2EvJzUjuDUQ5ZeEl5GCFRcK80UKXL06drTLoVXsZkiZHUDhGgJsdOT8GJRY0CPwvfrdPHtR4gWkmR75dASsYJEXXsvKKYGJItsmYGYGpCwa8f27uXM1DAPFutYZyBcGDk/GBj3kt+k5r2Ocx/FPvaJeIXteFA9sNJ/hYkpLCODh/eZ5sBEQHtQVFy31cPp21G6lUhaWA6tUveTs0yMJo3ItPlsqtaZReOwLREGCJxGTEsWa0lLQzQqnqkFwQuua6s4DRIiwr2QF7JS4g8huSHZIz2A4kWRBwKy/KLCa6+HMBAnU4kaArMSp+NgV/dyEqvKrs484CVBU1NFSw8BabgWtFpde114UQEcVl4kNE3aMLxg5/5lajANO7h52bnWzALqWAymBgQPo12WacJ1/+oRwEA9jV0+t+089hUdlRt3RZveus0iRo4Rtj0E4oGUnSUNmOmB5oD82MsQm24rAmPfo1G5yWUX0SoRrBOUxcUZI93SukLE2BYRL82O5ibESEooGxzNxDa8AAw5YBA4EkP6sovYJa2POJAOEmG7Y5P2kBEvBuRFq3Ycg3DuCIezzDKF5qgLPhAnLz+ymyZO5wiPaeKEGUKkfStTqbehUDrtU5GhQWP2EhIJgFyRzGBq4LCCgReQbbsert1w3mMfwoJi4KXqPnUvur4KI7lHxn7+ozu/fSJeFw+h0bgQgBuY1qQ7jtRoljQkjineaySq64kQhQ6JSLCNSUF8iILGKXZTF5YNkOZlPwhE909KqNRjccI0Xdvg6EEetDxEgqARNcK2b1q5UCXOH9o5jdB6g7AxKszDMbRq8XDTOOF2JuJkS2UScN7IYiDOaVPDoDGzt3J6DefU4ckIwLCEezImo5jaN+I93UVTcUw3WkYRzW7S1CAAHTkwM9DK2HIRC8IW34lUOdZkullf7j0TATMFgtL9pQnTDmlz1qNhswUbmjbf75xAPPPWs75wIJqxY2DX9ILgUJLrLxGD+UM4lPChVQvtisapp+DFUOI83Z20vHkl3DNiufs/lngPv4bCwmiVSJV2apojS1eapqq2A8eZymWcWzRmmi9NlcaKoDh82GZptDRb69nWYXtlq6NdMj9wPrHx6oqz5yJZGrO4U7bcw7bR+buHgJe6l7gUX7b5mhR27xoe64hLvKfCxelDsxUWJuCeXZEX3UNx6tKLz2FfVgWNFik0CtnSgqWUKtLjgaTxMissvrduYRsQcD8x2+jVMGWJoGBq0rsRQ6xno5dRG+42XK0VHEOJ92RQmRlomswH6ilwxvGkMzecvORiU+zBwp5EQ/DiM1NwWPHus+khe6YFDyKterG9de1NIoA8mbBcY70jpi1xyF6kamIwRdF49Yr0koTE6dno+WzyuI+77y5/DARKvOeChfRoHiIazBG+RCsR2WB6UWFCYCpgkhC+xmknvEp0BIJnnhCNwO7rWJC9qIdF99v114sAsxA7vR4Mc4EXNhGOZ576uuKJheHxB0h04QewHjs/+z7H7HqPuntbOwIl3oMDzirdfJoHm65oBOFLi8Z9TpsQpKeyASNXQfrCxERWcNxxyHk4lRJc+03QHS6EgAJIwgFprGomS1ah3XKQ0XZFo9B0vdRVKWNKUC/CvWBdfoBGdix0CXZv5X0mXg+CBATpoq4cAhYpIM7X9DxyJhOCmGAOOvZbMbGSCsQSz7OfrrNZBKTlSkrhLJX5Rlt177DL6zkxIylALvpEyCHTlYJMYrSFJq7t6Luj7URgH4mXJsKOyp7roWBv070XLXDcq+TB8pDRlKdNCB6wSROC+r8cdKIbjrufLr95BKQbn+4rHe4fMc5iwS+cw5TpKFlE+chGnwSQtlMR2CfiHQiX7U0XXxaZcckNiPhUdE6dg2g9fE/PT2x3CJet1vzBhPCQ/Obh06WsCSFg7HiTISgbkcmA7d9LmmlAdqPYa/ePGGex4OKud/x0e/jrQGAfiHeacId0Sw6vo/LbEeo00Xr4FMFhv+MYY7/jiR5MCArn6G6u4/p1H6tBQGKLbEARJ2KoZSOqViazUGEdESciEoSAHf8IusbeIzBm4j2McBHmYaE6iFZVq0mNdppokSxbLbsexxj7HU90TQi7/zgpju76qqGhYhkHqRe1tG2arYgFVcxOlz6++2ffM1gbAmMkXhrnrNk/0n8lSvBID6YDSQuDRiuhQUztJNEiWbZa66ztQnVHK0NASJ8CSrIFOVZlKtqZuh1C/LyohYKx5ZpfKQILIzA24tXdFy3Avjqd/aP7qOSiaAZdRnGyar8iVR5pD/qRVZkAAARSSURBVNg00fq8i5jaEu3Ct9rWbUDFNPV/JbE86ODgwL3zyhyl1G9V1yQ9CPHLrLYisFwExka8zAIXDETqKSg9qCKYGEveZd1H4TyiGVTPUiVMvQX1bGm1TAcl2oC3B00FOlquamocYor/3DDnLWlGDK4eUybbisBqEBgT8bLDscGdHahot0PEAUJVSUxxGsHqHjqB7Jxr5rPr0WprOghwI2/qcEiWkTHmVMVWc5SpmyDxwbxKEVg5AmMhXlrKEIfrI4WcXkPEAW1WwoJwL+mZNF6ar3CylQPcHSyEwDJXVvdClIJwMD0gL2mx1bLNlrmfbqsIHInAWIhXLK2TZbcVm0vLRb4iDmizUnT9Xtk/BNRGEKXCTu9+9x03mWfs/PuHRs94KxBwI27FgSx4ELQZYUC+JCs2t2aDBQEdweruBWm9PgIqSuVdOSdfxBCT62vDmWwrAptBYCzES6MR5rUZFPdsr1t+ujfJ8YlGkF2mpq3KX7LKaLln5be2IrBxBMZCvBsHsgewNQiw4QsFc0BqGSvFqY6CCBbzKkVg4wiUeDd+CXoAS0ZAgRqx2Wz8vt4xJEQseTfdXBGYH4ES7/zYbdeaPZoBAY5UjjRRLcO8DovAViFQ4t2qy9GDKQJFYB8QKPHuw1XuORaBIrBVCJR4V3o5uvEiUASKwKkIlHhPxaRzikARKAIrRaDEu1J4u/EiUASKwKkI7CPxnopC5xSBIlAE1ohAiXeNYHdXRaAIFAEIlHihUCkCRaAIrBGBrSHeNZ5zd1UEikAR2CgCJd6Nwt+dF4EisI8IlHj38ar3nItAEdgoAmcm3o0eWndeBIpAERgnAiXecV7XnlURKAJbjECJd4svTg+tCBSBrUFgqQdS4l0qnN1YESgCReBoBEq8R2PUJYpAESgCS0WgxLtUOLuxIlAE1onAru6rxLurV67HXQSKwM4iUOLd2UvXAy8CRWBXESjx7uqV63EXgW1FoMd1JAIl3iMh6gJFoAgUgeUiUOJdLp7dWhEoAkXgSARKvEdC1AWKwBgQ6DlsEwIl3m26Gj2WIlAE9gKBEu9eXOaeZBEoAtuEQIl3m65Gj2XfEOj57ikCJd49vfA97SJQBDaHQIl3c9h3z0WgCOwpAiXePb3wPe3DEegvRWDVCJR4V41wt18EikARmEKgxDsFSCeLQBEoAqtGoMS7aoS7/eUg0K0UgREhUOId0cXsqRSBIrAbCJR4d+M69SiLQBEYEQIl3hFdzPWfSvdYBIrAPAiUeOdBresUgSJQBBZAoMS7AHhdtQgUgSIwDwIl3nlQ2+51enRFoAhsOQIl3i2/QD28IlAExodAiXd817RnVASKwJYjUOJd0wXqbopAESgCAwIl3gGJDotAESgCa0KgxLsmoLubIlAEisCAwH4T74BCh0WgCBSBNSJQ4l0j2N1VESgCRQACJV4oVIpAESgCa0RgC4l3jWffXRWBIlAENoDABwEAAP//IUjXVQAAAAZJREFUAwBpkxeWE/ZnqQAAAABJRU5ErkJggg==",NULL,NULL);
INSERT INTO repair_jobs VALUES("56","2","7","36","9","79","3","12","SETTLED","7080.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 08:18:52","2026-06-03 08:24:18","2026-06-03 08:19:20","2026-06-03 08:19:31","","data:image/png;base64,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",NULL,NULL);
INSERT INTO repair_jobs VALUES("57","2","42","35","14","83","3","2","COMPLETED","8500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 08:50:55","2026-06-03 11:09:18",NULL,"2026-06-03 11:09:18","",NULL,NULL,"543f0fbea75941e412e8328cda490e91");
INSERT INTO repair_jobs VALUES("58","2","44","37","9","86","3","2","COMPLETED","10181.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 09:36:00","2026-06-03 14:11:00",NULL,"2026-06-03 10:46:22","",NULL,NULL,"0efe50f133befdf1925316692576f1fe");
INSERT INTO repair_jobs VALUES("59","2","44","37","20","89","3","2","SETTLED","11641.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 10:48:58","2026-06-03 10:51:54",NULL,"2026-06-03 10:50:27","",NULL,NULL,"22ca550ab0869b1bc1a1c93c72ef9d7e");
INSERT INTO repair_jobs VALUES("60","2","44","37","19","112",NULL,NULL,"CANCELLED","8850.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 11:11:56","2026-06-03 12:05:56",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("61","2","44","37","14","105","3","12","PENDING","8850.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:05:27","2026-06-03 12:05:27",NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("62","2","44","37","9","101","3","12","PENDING","8500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:06:09","2026-06-03 14:11:00",NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("63","2","42","35","18","115",NULL,NULL,"CANCELLED","4850.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:07:45","2026-06-03 12:49:25",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("64","2","42","35","19","117",NULL,NULL,"CANCELLED","6000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:34:42","2026-06-03 12:49:20",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("65","2","42","35","20","119",NULL,NULL,"CANCELLED","1600.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:36:26","2026-06-03 12:49:15",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("66","2","42","35","32","120",NULL,NULL,"CANCELLED","1000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:38:12","2026-06-03 12:49:09",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("67","2","42","35","19","122",NULL,NULL,"CANCELLED","6000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:43:19","2026-06-03 12:49:03",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("68","2","42","35","29","124",NULL,NULL,"CANCELLED","5800.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:49:45","2026-06-03 12:50:42",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("69","2","42","35","19","126",NULL,NULL,"CANCELLED","6000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:50:56","2026-06-03 12:51:32",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("70","2","42","35","9","127",NULL,NULL,"CANCELLED","0.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:51:17","2026-06-03 14:11:00",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("71","2","44","37","14","99","4","2","PENDING","4850.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 12:54:47","2026-06-03 12:54:47",NULL,NULL,NULL,NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("72","2","42","35","9","130",NULL,NULL,"CANCELLED","0.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:14:39","2026-06-03 14:11:00",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("73","2","42","35","19","131",NULL,NULL,"CANCELLED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:15:31","2026-06-03 13:16:21",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("74","2","42","35","14","136",NULL,NULL,"CANCELLED","8500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:18:11","2026-06-03 13:18:49",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("75","2","42","35","29","132",NULL,NULL,"CANCELLED","6100.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:19:10","2026-06-03 13:20:26",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("76","2","42","35","32","137",NULL,NULL,"CANCELLED","1700.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:19:45","2026-06-03 13:20:19",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("77","2","42","35","19","139",NULL,NULL,"CANCELLED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:26:37","2026-06-03 13:27:29",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("78","2","42","35","14","140",NULL,NULL,"CANCELLED","2500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:27:06","2026-06-03 13:29:17",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("79","2","42","35","32","144",NULL,NULL,"CANCELLED","1000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:29:25","2026-06-03 13:41:31",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("80","2","42","35","28","145","3","12","SETTLED","720.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 13:30:24","2026-06-03 13:32:49",NULL,"2026-06-03 13:32:28","",NULL,NULL,"0c614cfa0a381f64b315159e3d169fdd");
INSERT INTO repair_jobs VALUES("81","2","42","35","14","141","3","12","COMPLETED","8500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:30:37","2026-06-03 13:31:50",NULL,"2026-06-03 13:31:50","",NULL,NULL,"b1da355aa7333c98326ae7b6e14b3f8c");
INSERT INTO repair_jobs VALUES("82","2","42","35","29","154",NULL,NULL,"CANCELLED","17250.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 13:41:23","2026-06-03 17:48:02",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("83","2","42","35","18","155",NULL,NULL,"CANCELLED","2000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 14:11:19","2026-06-03 17:47:51",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("84","2","7","36","28","156",NULL,NULL,"CANCELLED","7800.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 17:50:58","2026-06-03 18:02:42",NULL,NULL,"",NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("85","2","44","37","18","160","3","2","SETTLED","10481.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 18:04:18","2026-06-03 18:25:30",NULL,"2026-06-03 18:24:52","",NULL,NULL,"b1f471c0d056ca86293c83e20ccd110e");
INSERT INTO repair_jobs VALUES("86","2","44","37","33","179","3","2","SETTLED","8300.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 21:49:59","2026-06-03 21:53:44",NULL,"2026-06-03 21:52:09","",NULL,NULL,"07325fd9f97a408d1f4f5ae5d54e46c2");


CREATE TABLE `repair_parts` (
  `rp_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `unit_price` decimal(10,2) DEFAULT 0.00,
  `total_price` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `approval_status` varchar(50) DEFAULT 'APPROVED',
  `approval_token` varchar(64) DEFAULT NULL,
  `customer_signature` longtext DEFAULT NULL,
  PRIMARY KEY (`rp_id`),
  KEY `tenant_id` (`tenant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=153 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO repair_parts VALUES("10","2","29","1",NULL,"1","1081.00","1081.00","2026-05-03 06:25:40","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("14","2","31","1",NULL,"1","1081.00","1081.00","2026-05-04 08:19:11","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("16","2","31","2",NULL,"1","4000.00","4000.00","2026-05-04 11:15:29","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("17","2","20","2",NULL,"1","4000.00","4000.00","2026-05-04 12:22:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("18","2","7","1",NULL,"1","1081.00","1081.00","2026-05-04 12:36:38","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("22","2","30","1",NULL,"1","1081.00","1081.00","2026-05-04 13:08:13","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("23","2","30",NULL,"29","1","5000.00","5000.00","2026-05-04 13:08:16","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("24","2","30",NULL,"19","1","4000.00","4000.00","2026-05-04 13:13:53","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("25","2","30","2",NULL,"1","4000.00","4000.00","2026-05-04 13:17:55","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("26","2","15","1",NULL,"1","1081.00","1081.00","2026-05-04 15:26:18","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("27","2","33","1",NULL,"1","1081.00","1081.00","2026-05-04 19:20:54","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("28","2","33",NULL,"19","1","4000.00","4000.00","2026-05-04 19:20:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("29","2","33",NULL,"14","1","2500.00","2500.00","2026-05-04 19:22:14","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("30","2","37","1",NULL,"1","1081.00","1081.00","2026-05-05 04:09:34","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("31","2","37",NULL,"29","1","5200.00","5200.00","2026-05-05 04:09:44","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("32","2","37",NULL,"14","1","2500.00","2500.00","2026-05-05 04:09:48","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("33","2","37","2",NULL,"1","4000.00","4000.00","2026-05-05 04:09:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("34","2","37","2",NULL,"3","4000.00","12000.00","2026-05-05 04:10:05","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("35","2","37","1",NULL,"1","1081.00","1081.00","2026-05-05 04:14:55","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("43","2","38","4",NULL,"1","4000.00","4000.00","2026-05-29 02:33:30","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("49","1","5",NULL,"4","1","2500.00","2500.00","2026-06-01 07:26:38","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("55","2","43",NULL,"18","1","2000.00","2000.00","2026-06-03 05:19:01","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("53","1","42",NULL,"3","1","3000.00","3000.00","2026-06-01 07:48:16","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("52","1","39",NULL,"13","1","1000.00","1000.00","2026-06-01 07:41:35","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("54","2","38","1",NULL,"1","1081.00","1081.00","2026-06-03 01:18:06","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("56","2","36",NULL,"14","1","2500.00","2500.00","2026-06-03 06:56:09","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("57","1","41",NULL,"2","1","4000.00","4000.00","2026-06-03 06:56:09","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("58","2","47",NULL,"19","1","4000.00","4000.00","2026-06-03 07:03:42","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("59","2","47",NULL,"18","1","2000.00","2000.00","2026-06-03 07:03:42","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("60","2","47",NULL,"32","1","1000.00","1000.00","2026-06-03 07:03:42","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("61","2","47",NULL,"28","1","900.00","900.00","2026-06-03 07:03:42","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("62","2","50",NULL,"18","1","2000.00","2000.00","2026-06-03 07:03:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("63","2","50",NULL,"32","1","1000.00","1000.00","2026-06-03 07:03:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("64","2","50",NULL,"28","1","900.00","900.00","2026-06-03 07:03:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("65","2","50",NULL,"19","1","4000.00","4000.00","2026-06-03 07:03:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("66","2","51",NULL,"14","1","2500.00","2500.00","2026-06-03 07:06:01","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("67","2","51",NULL,"18","1","2000.00","2000.00","2026-06-03 07:06:01","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("68","2","51",NULL,"19","1","4000.00","4000.00","2026-06-03 07:06:01","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("71","2","46",NULL,"29","1","5200.00","5200.00","2026-06-03 07:15:30","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("79","2","54",NULL,"9","1","350.00","350.00","2026-06-03 08:00:24","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("72","2","46",NULL,"32","1","1000.00","1000.00","2026-06-03 07:15:30","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("73","2","46",NULL,"22","1","700.00","700.00","2026-06-03 07:15:30","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("74","2","46",NULL,"28","1","900.00","900.00","2026-06-03 07:15:30","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("75","2","52",NULL,"32","1","1000.00","1000.00","2026-06-03 07:15:36","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("76","2","52",NULL,"22","1","700.00","700.00","2026-06-03 07:15:36","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("77","2","52",NULL,"28","1","900.00","900.00","2026-06-03 07:15:36","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("78","2","52",NULL,"19","1","4000.00","4000.00","2026-06-03 07:15:37","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("80","2","54",NULL,"18","1","2000.00","2000.00","2026-06-03 08:00:24","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("81","2","55",NULL,"28","1","900.00","900.00","2026-06-03 08:11:35","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("82","2","55",NULL,"32","1","1000.00","1000.00","2026-06-03 08:11:35","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("83","2","55",NULL,"20","1","600.00","600.00","2026-06-03 08:11:35","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("84","2","56",NULL,"14","1","2500.00","2500.00","2026-06-03 08:18:52","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("85","2","56",NULL,"18","1","2000.00","2000.00","2026-06-03 08:18:52","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("86","2","56",NULL,"19","1","4000.00","4000.00","2026-06-03 08:18:52","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("87","2","57",NULL,"18","1","2000.00","2000.00","2026-06-03 08:50:55","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("88","2","57",NULL,"19","1","4000.00","4000.00","2026-06-03 08:50:55","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("89","2","58",NULL,"14","1","2500.00","2500.00","2026-06-03 09:36:00","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("90","2","58",NULL,"18","1","2000.00","2000.00","2026-06-03 09:36:00","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("100","2","58",NULL,"20","1","600.00","600.00","2026-06-03 10:05:21","APPROVED","65f0f1469b924de37e814f4a9b53a16b4ac9a2379bd342f857afe99acadabd1c","data:image/png;base64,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");
INSERT INTO repair_parts VALUES("99","2","58","2",NULL,"1","4000.00","4000.00","2026-06-03 10:05:21","APPROVED","65f0f1469b924de37e814f4a9b53a16b4ac9a2379bd342f857afe99acadabd1c","data:image/png;base64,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");
INSERT INTO repair_parts VALUES("101","2","58","1",NULL,"1","1081.00","1081.00","2026-06-03 10:06:20","DENIED","c930ae88d0e2cc1c9270776e27dae537997b5734f7aee8b1b78ae359c0e39e07",NULL);
INSERT INTO repair_parts VALUES("102","2","59",NULL,"32","1","1000.00","1000.00","2026-06-03 10:48:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("103","2","59",NULL,"22","1","700.00","700.00","2026-06-03 10:48:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("104","2","59",NULL,"28","1","900.00","900.00","2026-06-03 10:48:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("105","2","59","2",NULL,"1","4000.00","4000.00","2026-06-03 10:49:20","APPROVED","e5578642acad567b7c6eb67b392b8e1ab6f111dcfd78148cfb146c5bc321a524","data:image/png;base64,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");
INSERT INTO repair_parts VALUES("106","2","59",NULL,"19","1","4000.00","4000.00","2026-06-03 10:49:20","APPROVED","e5578642acad567b7c6eb67b392b8e1ab6f111dcfd78148cfb146c5bc321a524","data:image/png;base64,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");
INSERT INTO repair_parts VALUES("107","2","59","1",NULL,"1","1081.00","1081.00","2026-06-03 10:49:55","DENIED","adca772f6fa3f0a248da1155f13715b23268aedf2ea55aa46198905e39eb2f30",NULL);
INSERT INTO repair_parts VALUES("108","2","60",NULL,"9","1","350.00","350.00","2026-06-03 11:11:56","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("109","2","60",NULL,"14","1","2500.00","2500.00","2026-06-03 11:11:56","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("110","2","60",NULL,"18","1","2000.00","2000.00","2026-06-03 11:11:56","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("111","2","61",NULL,"18","1","2000.00","2000.00","2026-06-03 12:05:27","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("112","2","61",NULL,"9","1","350.00","350.00","2026-06-03 12:05:27","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("113","2","61",NULL,"19","1","4000.00","4000.00","2026-06-03 12:05:27","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("114","2","62",NULL,"14","1","2500.00","2500.00","2026-06-03 12:06:09","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("115","2","62",NULL,"18","1","2000.00","2000.00","2026-06-03 12:06:09","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("116","2","62",NULL,"19","1","4000.00","4000.00","2026-06-03 12:06:09","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("117","2","63",NULL,"9","1","350.00","350.00","2026-06-03 12:07:45","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("118","2","63",NULL,"14","1","2500.00","2500.00","2026-06-03 12:07:45","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("119","2","64",NULL,"18","1","2000.00","2000.00","2026-06-03 12:34:42","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("120","2","65",NULL,"32","1","1000.00","1000.00","2026-06-03 12:36:26","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("121","2","67",NULL,"18","1","2000.00","2000.00","2026-06-03 12:43:19","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("122","2","68",NULL,"20","1","600.00","600.00","2026-06-03 12:49:45","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("123","2","69",NULL,"18","1","2000.00","2000.00","2026-06-03 12:50:56","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("124","2","71",NULL,"9","1","350.00","350.00","2026-06-03 12:54:47","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("125","2","71",NULL,"18","1","2000.00","2000.00","2026-06-03 12:54:47","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("126","2","74",NULL,"19","1","4000.00","4000.00","2026-06-03 13:18:11","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("127","2","74",NULL,"18","1","2000.00","2000.00","2026-06-03 13:18:11","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("128","2","75",NULL,"28","1","900.00","900.00","2026-06-03 13:19:10","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("129","2","76",NULL,"22","1","700.00","700.00","2026-06-03 13:19:45","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("130","2","81",NULL,"18","1","2000.00","2000.00","2026-06-03 13:30:37","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("131","2","81",NULL,"19","1","4000.00","4000.00","2026-06-03 13:30:37","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("132","2","82",NULL,"9","1","350.00","350.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("133","2","82",NULL,"14","1","2500.00","2500.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("134","2","82",NULL,"18","1","2000.00","2000.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("135","2","82",NULL,"19","1","4000.00","4000.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("136","2","82",NULL,"20","1","600.00","600.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("137","2","82",NULL,"32","1","1000.00","1000.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("138","2","82",NULL,"22","1","700.00","700.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("139","2","82",NULL,"28","1","900.00","900.00","2026-06-03 13:41:23","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("140","2","84",NULL,"29","1","5200.00","5200.00","2026-06-03 17:50:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("141","2","84",NULL,"32","1","1000.00","1000.00","2026-06-03 17:50:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("142","2","84",NULL,"22","1","700.00","700.00","2026-06-03 17:50:58","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("144","2","85",NULL,"19","1","4000.00","4000.00","2026-06-03 18:04:18","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("145","2","85",NULL,"14","1","2500.00","2500.00","2026-06-03 18:04:18","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("146","2","85",NULL,"33","1","750.00","750.00","2026-06-03 18:04:18","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("147","2","85","1",NULL,"1","1081.00","1081.00","2026-06-03 18:05:00","APPROVED","53021c5f44ce008424eae54b846c9a8e76e8dec83b758b0e925f821759a7d488","data:image/png;base64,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");
INSERT INTO repair_parts VALUES("148","2","85",NULL,"18","1","2000.00","2000.00","2026-06-03 18:05:00","APPROVED","53021c5f44ce008424eae54b846c9a8e76e8dec83b758b0e925f821759a7d488","data:image/png;base64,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");
INSERT INTO repair_parts VALUES("149","2","86",NULL,"14","1","2500.00","2500.00","2026-06-03 21:49:59","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("150","2","86",NULL,"18","1","2000.00","2000.00","2026-06-03 21:49:59","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("151","2","86",NULL,"19","1","4000.00","4000.00","2026-06-03 21:49:59","APPROVED",NULL,NULL);
INSERT INTO repair_parts VALUES("152","2","86",NULL,"28","1","900.00","900.00","2026-06-03 21:50:49","APPROVED","a500ce85d8b51ecee4c604850e16c09175ee6541ecda82b8cad2122e90fc28b9","data:image/png;base64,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");


CREATE TABLE `repair_status_logs` (
  `status_log_id` int(11) NOT NULL AUTO_INCREMENT,
  `job_order_id` int(11) NOT NULL,
  `status` enum('RECEIVED','DIAGNOSIS','REPAIRING','TESTING','COMPLETED') NOT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`status_log_id`),
  KEY `fk_repair_status_logs_job_order_id` (`job_order_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;



CREATE TABLE `repair_timeline` (
  `timeline_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `job_id` int(11) NOT NULL,
  `status_update` varchar(50) NOT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`timeline_id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `tenant_id_2` (`tenant_id`),
  KEY `tenant_id_3` (`tenant_id`),
  KEY `tenant_id_4` (`tenant_id`),
  KEY `tenant_id_5` (`tenant_id`),
  KEY `tenant_id_6` (`tenant_id`),
  KEY `tenant_id_7` (`tenant_id`),
  KEY `tenant_id_8` (`tenant_id`),
  KEY `tenant_id_9` (`tenant_id`),
  KEY `tenant_id_10` (`tenant_id`),
  KEY `tenant_id_11` (`tenant_id`),
  KEY `tenant_id_12` (`tenant_id`),
  KEY `tenant_id_13` (`tenant_id`),
  KEY `tenant_id_14` (`tenant_id`),
  KEY `tenant_id_15` (`tenant_id`),
  KEY `tenant_id_16` (`tenant_id`),
  KEY `tenant_id_17` (`tenant_id`),
  KEY `tenant_id_18` (`tenant_id`),
  KEY `tenant_id_19` (`tenant_id`),
  KEY `tenant_id_20` (`tenant_id`),
  KEY `tenant_id_21` (`tenant_id`),
  KEY `tenant_id_22` (`tenant_id`),
  KEY `tenant_id_23` (`tenant_id`),
  KEY `tenant_id_24` (`tenant_id`),
  KEY `tenant_id_25` (`tenant_id`),
  KEY `tenant_id_26` (`tenant_id`),
  KEY `tenant_id_27` (`tenant_id`),
  KEY `tenant_id_28` (`tenant_id`),
  KEY `tenant_id_29` (`tenant_id`),
  KEY `tenant_id_30` (`tenant_id`),
  KEY `tenant_id_31` (`tenant_id`),
  KEY `tenant_id_32` (`tenant_id`),
  KEY `tenant_id_33` (`tenant_id`),
  KEY `tenant_id_34` (`tenant_id`),
  KEY `tenant_id_35` (`tenant_id`),
  KEY `tenant_id_36` (`tenant_id`),
  KEY `tenant_id_37` (`tenant_id`),
  KEY `tenant_id_38` (`tenant_id`),
  KEY `tenant_id_39` (`tenant_id`),
  KEY `tenant_id_40` (`tenant_id`),
  KEY `tenant_id_41` (`tenant_id`),
  KEY `tenant_id_42` (`tenant_id`),
  KEY `tenant_id_43` (`tenant_id`),
  KEY `tenant_id_44` (`tenant_id`),
  KEY `tenant_id_45` (`tenant_id`),
  KEY `tenant_id_46` (`tenant_id`),
  KEY `tenant_id_47` (`tenant_id`),
  KEY `tenant_id_48` (`tenant_id`),
  KEY `tenant_id_49` (`tenant_id`),
  KEY `tenant_id_50` (`tenant_id`),
  KEY `tenant_id_51` (`tenant_id`),
  KEY `tenant_id_52` (`tenant_id`),
  KEY `tenant_id_53` (`tenant_id`),
  KEY `tenant_id_54` (`tenant_id`),
  KEY `tenant_id_55` (`tenant_id`),
  KEY `tenant_id_56` (`tenant_id`),
  KEY `tenant_id_57` (`tenant_id`),
  KEY `tenant_id_58` (`tenant_id`),
  KEY `tenant_id_59` (`tenant_id`),
  KEY `tenant_id_60` (`tenant_id`),
  KEY `tenant_id_61` (`tenant_id`),
  KEY `tenant_id_62` (`tenant_id`),
  KEY `fk_repair_timeline_job_id` (`job_id`)
) ENGINE=MyISAM AUTO_INCREMENT=340 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO repair_timeline VALUES("1","0","0","3","PENDING","Job order created from appointment confirmation","2026-03-30 10:42:34");
INSERT INTO repair_timeline VALUES("2","0","0","4","PENDING","Repairs initialized from confirmed booking.","2026-03-30 11:18:01");
INSERT INTO repair_timeline VALUES("3","1","0","4","PENDING","","2026-04-05 03:05:33");
INSERT INTO repair_timeline VALUES("4","1","0","4","PENDING","","2026-04-05 03:05:34");
INSERT INTO repair_timeline VALUES("5","1","0","4","PENDING","","2026-04-05 03:06:30");
INSERT INTO repair_timeline VALUES("6","1","0","4","PENDING","","2026-04-05 03:06:30");
INSERT INTO repair_timeline VALUES("7","1","0","4","PENDING","","2026-04-05 03:06:30");
INSERT INTO repair_timeline VALUES("8","1","0","4","PENDING","","2026-04-05 03:06:30");
INSERT INTO repair_timeline VALUES("9","1","0","4","PENDING","hahahahhaa","2026-04-05 03:06:50");
INSERT INTO repair_timeline VALUES("10","1","0","4","PENDING","hahahahhaa","2026-04-05 03:06:50");
INSERT INTO repair_timeline VALUES("11","1","0","3","PENDING","ok","2026-04-05 03:09:48");
INSERT INTO repair_timeline VALUES("12","1","0","3","PENDING","ok","2026-04-05 03:09:48");
INSERT INTO repair_timeline VALUES("13","1","0","3","PENDING","ok","2026-04-05 04:01:09");
INSERT INTO repair_timeline VALUES("14","1","0","3","PENDING","ok","2026-04-05 04:01:09");
INSERT INTO repair_timeline VALUES("15","1","0","3","PENDING","ok","2026-04-05 04:01:46");
INSERT INTO repair_timeline VALUES("16","1","0","3","PENDING","ok","2026-04-05 04:01:46");
INSERT INTO repair_timeline VALUES("17","1","0","3","PENDING","ok","2026-04-05 04:02:56");
INSERT INTO repair_timeline VALUES("18","1","0","3","PENDING","ok","2026-04-05 04:02:56");
INSERT INTO repair_timeline VALUES("19","1","0","3","PENDING","ok","2026-04-05 04:03:14");
INSERT INTO repair_timeline VALUES("20","1","0","3","PENDING","ok","2026-04-05 04:03:14");
INSERT INTO repair_timeline VALUES("21","1","0","3","PENDING","ok","2026-04-05 04:03:14");
INSERT INTO repair_timeline VALUES("22","1","0","3","PENDING","ok","2026-04-05 04:03:14");
INSERT INTO repair_timeline VALUES("23","1","0","3","PENDING","ok","2026-04-05 04:08:08");
INSERT INTO repair_timeline VALUES("24","1","0","3","PENDING","ok","2026-04-05 04:08:08");
INSERT INTO repair_timeline VALUES("25","1","0","3","PENDING","ok","2026-04-05 04:08:25");
INSERT INTO repair_timeline VALUES("26","1","0","3","PENDING","ok","2026-04-05 04:08:25");
INSERT INTO repair_timeline VALUES("27","1","0","3","PENDING","ok","2026-04-05 04:11:17");
INSERT INTO repair_timeline VALUES("28","1","0","3","PENDING","ok","2026-04-05 04:11:17");
INSERT INTO repair_timeline VALUES("29","1","0","3","PENDING","ok","2026-04-05 04:11:32");
INSERT INTO repair_timeline VALUES("30","1","0","3","PENDING","ok","2026-04-05 04:11:32");
INSERT INTO repair_timeline VALUES("31","1","0","3","PENDING","ok","2026-04-05 04:12:47");
INSERT INTO repair_timeline VALUES("32","1","0","3","PENDING","ok","2026-04-05 04:12:47");
INSERT INTO repair_timeline VALUES("33","1","0","3","PENDING","ok","2026-04-05 04:13:01");
INSERT INTO repair_timeline VALUES("34","1","0","3","PENDING","ok","2026-04-05 04:13:01");
INSERT INTO repair_timeline VALUES("35","1","0","4","PENDING","hahahahhaa","2026-04-05 08:22:27");
INSERT INTO repair_timeline VALUES("36","1","0","4","PENDING","hahahahhaa","2026-04-05 08:22:27");
INSERT INTO repair_timeline VALUES("37","1","0","4","PENDING","hahahahhaa","2026-04-05 08:22:27");
INSERT INTO repair_timeline VALUES("38","1","0","4","PENDING","ok","2026-04-05 08:42:30");
INSERT INTO repair_timeline VALUES("39","1","0","4","PENDING","ok","2026-04-05 08:42:30");
INSERT INTO repair_timeline VALUES("40","1","0","4","PENDING","ok","2026-04-05 08:42:31");
INSERT INTO repair_timeline VALUES("41","1","0","4","PENDING","ok","2026-04-05 08:44:36");
INSERT INTO repair_timeline VALUES("42","1","0","4","PENDING","ok","2026-04-05 08:44:36");
INSERT INTO repair_timeline VALUES("43","1","0","4","PENDING","ok","2026-04-05 08:44:36");
INSERT INTO repair_timeline VALUES("44","1","0","4","PENDING","ok","2026-04-05 08:46:16");
INSERT INTO repair_timeline VALUES("45","1","0","4","PENDING","ok","2026-04-05 08:46:16");
INSERT INTO repair_timeline VALUES("46","1","0","4","PENDING","ok","2026-04-05 08:46:17");
INSERT INTO repair_timeline VALUES("47","1","0","4","PENDING","ok","2026-04-05 08:46:52");
INSERT INTO repair_timeline VALUES("48","1","0","4","PENDING","ok","2026-04-05 08:46:52");
INSERT INTO repair_timeline VALUES("49","1","0","4","PENDING","ok","2026-04-05 08:46:52");
INSERT INTO repair_timeline VALUES("50","1","0","4","PENDING","ok","2026-04-05 08:49:19");
INSERT INTO repair_timeline VALUES("51","1","0","4","PENDING","ok","2026-04-05 08:49:19");
INSERT INTO repair_timeline VALUES("52","1","0","4","PENDING","ok","2026-04-05 08:49:19");
INSERT INTO repair_timeline VALUES("53","1","0","4","PENDING","ok","2026-04-05 08:49:30");
INSERT INTO repair_timeline VALUES("54","1","0","4","PENDING","ok","2026-04-05 08:49:31");
INSERT INTO repair_timeline VALUES("55","1","0","4","PENDING","ok","2026-04-05 08:49:31");
INSERT INTO repair_timeline VALUES("56","1","0","4","PENDING","olanders","2026-04-05 08:53:06");
INSERT INTO repair_timeline VALUES("57","1","0","4","PENDING","olanders","2026-04-05 08:53:06");
INSERT INTO repair_timeline VALUES("58","1","0","4","PENDING","olanders","2026-04-05 08:53:06");
INSERT INTO repair_timeline VALUES("59","1","0","4","PENDING","olanders","2026-04-05 08:53:39");
INSERT INTO repair_timeline VALUES("60","1","0","4","PENDING","olanders","2026-04-05 08:53:39");
INSERT INTO repair_timeline VALUES("61","1","0","4","PENDING","olanders","2026-04-05 08:53:39");
INSERT INTO repair_timeline VALUES("62","1","0","4","PENDING","olanders","2026-04-05 08:54:13");
INSERT INTO repair_timeline VALUES("63","1","0","4","PENDING","olanders","2026-04-05 08:54:13");
INSERT INTO repair_timeline VALUES("64","1","0","4","PENDING","olanders","2026-04-05 08:54:13");
INSERT INTO repair_timeline VALUES("65","1","0","4","PENDING","olanders","2026-04-05 08:59:55");
INSERT INTO repair_timeline VALUES("66","1","0","4","PENDING","olanders","2026-04-05 08:59:55");
INSERT INTO repair_timeline VALUES("67","1","0","4","PENDING","olanders","2026-04-05 08:59:56");
INSERT INTO repair_timeline VALUES("68","1","0","4","PENDING","aray mooo","2026-04-05 09:00:33");
INSERT INTO repair_timeline VALUES("69","1","0","4","PENDING","aray mooo","2026-04-05 09:00:33");
INSERT INTO repair_timeline VALUES("70","1","0","4","PENDING","aray mooo","2026-04-05 09:00:33");
INSERT INTO repair_timeline VALUES("71","1","0","4","PENDING","aray mooo","2026-04-05 09:04:29");
INSERT INTO repair_timeline VALUES("72","1","0","4","PENDING","aray mooo","2026-04-05 09:04:29");
INSERT INTO repair_timeline VALUES("73","1","0","4","PENDING","aray mooo","2026-04-05 09:04:29");
INSERT INTO repair_timeline VALUES("74","1","0","3","PENDING","ok","2026-04-05 09:04:39");
INSERT INTO repair_timeline VALUES("75","1","0","3","PENDING","ok","2026-04-05 09:04:39");
INSERT INTO repair_timeline VALUES("76","1","0","3","PENDING","ok","2026-04-05 09:04:39");
INSERT INTO repair_timeline VALUES("77","1","0","3","PENDING","junjun","2026-04-05 09:04:46");
INSERT INTO repair_timeline VALUES("78","1","0","3","PENDING","junjun","2026-04-05 09:04:46");
INSERT INTO repair_timeline VALUES("79","1","0","3","PENDING","junjun","2026-04-05 09:04:46");
INSERT INTO repair_timeline VALUES("80","1","0","3","PENDING","AHHAAHAAHHAHAAH","2026-04-05 09:05:16");
INSERT INTO repair_timeline VALUES("81","1","0","3","PENDING","AHHAAHAAHHAHAAH","2026-04-05 09:05:16");
INSERT INTO repair_timeline VALUES("82","1","0","3","PENDING","AHHAAHAAHHAHAAH","2026-04-05 09:05:16");
INSERT INTO repair_timeline VALUES("83","1","0","3","PENDING","AHHAAHAAHHAHAAH","2026-04-05 09:11:46");
INSERT INTO repair_timeline VALUES("84","1","0","3","PENDING","AHHAAHAAHHAHAAH","2026-04-05 09:11:46");
INSERT INTO repair_timeline VALUES("85","1","0","3","PENDING","AHHAAHAAHHAHAAH","2026-04-05 09:11:46");
INSERT INTO repair_timeline VALUES("86","1","0","3","PENDING","the alchemy","2026-04-05 09:12:11");
INSERT INTO repair_timeline VALUES("87","1","0","3","PENDING","the alchemy","2026-04-05 09:12:11");
INSERT INTO repair_timeline VALUES("88","1","0","3","PENDING","the alchemy","2026-04-05 09:12:11");
INSERT INTO repair_timeline VALUES("89","1","0","3","PENDING","the alchemy","2026-04-05 09:12:47");
INSERT INTO repair_timeline VALUES("90","1","0","3","PENDING","the alchemy","2026-04-05 09:12:47");
INSERT INTO repair_timeline VALUES("91","1","0","3","PENDING","the alchemy","2026-04-05 09:12:48");
INSERT INTO repair_timeline VALUES("92","1","0","3","PENDING","the alchemy","2026-04-06 14:32:45");
INSERT INTO repair_timeline VALUES("93","1","0","3","PENDING","the alchemy","2026-04-06 14:32:46");
INSERT INTO repair_timeline VALUES("94","1","0","3","PENDING","the alchemy","2026-04-06 14:32:46");
INSERT INTO repair_timeline VALUES("95","0","0","5","PENDING","Auto-Approved Booking from Mobile","2026-04-06 14:42:55");
INSERT INTO repair_timeline VALUES("97","1","0","3","PENDING","the alchemy","2026-04-06 14:57:57");
INSERT INTO repair_timeline VALUES("98","1","0","3","PENDING","the alchemy","2026-04-06 14:57:57");
INSERT INTO repair_timeline VALUES("99","1","0","3","PENDING","the alchemy","2026-04-06 14:57:57");
INSERT INTO repair_timeline VALUES("100","1","0","3","PENDING","the alchemy","2026-04-06 14:58:03");
INSERT INTO repair_timeline VALUES("101","1","0","3","PENDING","the alchemy","2026-04-06 14:58:03");
INSERT INTO repair_timeline VALUES("102","1","0","3","PENDING","the alchemy","2026-04-06 14:58:03");
INSERT INTO repair_timeline VALUES("103","1","0","3","PENDING","the alchemy","2026-04-06 14:58:14");
INSERT INTO repair_timeline VALUES("104","1","0","3","PENDING","the alchemy","2026-04-06 14:58:14");
INSERT INTO repair_timeline VALUES("105","1","0","3","PENDING","the alchemy","2026-04-06 14:58:14");
INSERT INTO repair_timeline VALUES("106","1","0","3","PENDING","the alchemy","2026-04-06 14:58:32");
INSERT INTO repair_timeline VALUES("107","1","0","3","PENDING","the alchemy","2026-04-06 14:58:32");
INSERT INTO repair_timeline VALUES("108","1","0","3","PENDING","the alchemy","2026-04-06 14:58:32");
INSERT INTO repair_timeline VALUES("119","0","0","8","PENDING","Auto-Approved Booking from Mobile","2026-04-06 15:36:06");
INSERT INTO repair_timeline VALUES("120","2","0","8","PENDING","Auto-Approved Booking from Mobile","2026-04-06 15:46:54");
INSERT INTO repair_timeline VALUES("121","2","0","8","PENDING","Auto-Approved Booking from Mobile","2026-04-06 15:46:54");
INSERT INTO repair_timeline VALUES("122","2","0","8","PENDING","Auto-Approved Booking from Mobile","2026-04-06 15:46:55");
INSERT INTO repair_timeline VALUES("123","2","0","8","IN_PROGRESS","Auto-Approved Booking from Mobile","2026-04-06 15:47:52");
INSERT INTO repair_timeline VALUES("124","2","0","8","IN_PROGRESS","Auto-Approved Booking from Mobile","2026-04-06 15:47:52");
INSERT INTO repair_timeline VALUES("125","2","0","8","IN_PROGRESS","Auto-Approved Booking from Mobile","2026-04-06 15:47:52");
INSERT INTO repair_timeline VALUES("126","2","0","8","COMPLETED","Auto-Approved Booking from Mobile","2026-04-06 15:50:13");
INSERT INTO repair_timeline VALUES("127","2","0","8","COMPLETED","Auto-Approved Booking from Mobile","2026-04-06 15:50:13");
INSERT INTO repair_timeline VALUES("128","2","0","8","COMPLETED","Auto-Approved Booking from Mobile","2026-04-06 15:50:13");
INSERT INTO repair_timeline VALUES("131","0","0","10","PENDING","Auto-Approved Booking from Mobile","2026-04-06 15:59:36");
INSERT INTO repair_timeline VALUES("132","0","0","11","PENDING","Auto-Approved Booking from Mobile","2026-04-06 16:56:18");
INSERT INTO repair_timeline VALUES("133","0","0","11","PAID","Downpayment successful through mobile.","2026-04-06 16:56:19");
INSERT INTO repair_timeline VALUES("134","1","0","3","COMPLETED","the alchemy","2026-04-06 17:10:18");
INSERT INTO repair_timeline VALUES("135","1","0","11","IN_PROGRESS","Downpayment successful through mobile.","2026-04-06 17:10:49");
INSERT INTO repair_timeline VALUES("136","1","0","11","PENDING","Downpayment successful through mobile.","2026-04-06 17:13:01");
INSERT INTO repair_timeline VALUES("137","1","0","11","IN_PROGRESS","Downpayment successful through mobile.","2026-04-06 17:13:06");
INSERT INTO repair_timeline VALUES("138","1","0","11","PENDING","Downpayment successful through mobile.","2026-04-06 17:15:13");
INSERT INTO repair_timeline VALUES("139","1","0","11","IN_PROGRESS","Downpayment successful through mobile.","2026-04-06 17:15:32");
INSERT INTO repair_timeline VALUES("140","1","0","11","IN_PROGRESS","Downpayment successful through mobile.","2026-04-06 17:22:35");
INSERT INTO repair_timeline VALUES("141","1","0","11","COMPLETED","Downpayment successful through mobile.","2026-04-06 17:23:09");
INSERT INTO repair_timeline VALUES("142","1","0","11","IN_PROGRESS","Downpayment successful through mobile.","2026-04-06 17:24:39");
INSERT INTO repair_timeline VALUES("143","1","0","11","PENDING","Downpayment successful through mobile.","2026-04-06 17:26:55");
INSERT INTO repair_timeline VALUES("144","1","0","11","IN_PROGRESS","Downpayment successful through mobile.","2026-04-06 17:29:33");
INSERT INTO repair_timeline VALUES("145","1","0","11","IN_PROGRESS","Downpayment successful through mobile.","2026-04-06 17:31:25");
INSERT INTO repair_timeline VALUES("146","1","0","11","COMPLETED","Downpayment successful through mobile.","2026-04-06 17:31:52");
INSERT INTO repair_timeline VALUES("148","0","0","13","PENDING","Auto-Approved Booking from Mobile","2026-04-06 19:00:58");
INSERT INTO repair_timeline VALUES("149","2","0","13","IN_PROGRESS","Auto-Approved Booking from Mobile","2026-04-06 19:36:00");
INSERT INTO repair_timeline VALUES("150","2","0","13","COMPLETED","Auto-Approved Booking from Mobile","2026-04-06 20:28:39");
INSERT INTO repair_timeline VALUES("153","0","0","15","PENDING","Auto-Approved Booking from Mobile","2026-04-06 22:46:03");
INSERT INTO repair_timeline VALUES("154","0","0","15","PAID","Downpayment successful through mobile.","2026-04-06 22:46:03");
INSERT INTO repair_timeline VALUES("155","2","0","15","PENDING","Auto-Approved Booking from Mobile","2026-04-06 22:47:33");
INSERT INTO repair_timeline VALUES("156","2","0","15","IN_PROGRESS","Auto-Approved Booking from Mobile","2026-04-06 22:48:11");
INSERT INTO repair_timeline VALUES("157","2","0","15","COMPLETED","Auto-Approved Booking from Mobile","2026-04-06 22:48:50");
INSERT INTO repair_timeline VALUES("164","0","0","19","PENDING","Auto-Approved Booking from Mobile","2026-04-29 22:42:41");
INSERT INTO repair_timeline VALUES("165","0","0","19","PAID","Downpayment successful through mobile.","2026-04-29 22:42:41");
INSERT INTO repair_timeline VALUES("171","0","0","22","PENDING","Auto-Approved Booking from Mobile","2026-05-02 23:09:20");
INSERT INTO repair_timeline VALUES("172","0","0","22","PAID","Downpayment successful through mobile.","2026-05-02 23:09:20");
INSERT INTO repair_timeline VALUES("174","0","0","23","PENDING","Repairs initialized from confirmed booking.","2026-05-03 01:37:01");
INSERT INTO repair_timeline VALUES("175","2","0","23","IN_PROGRESS","","2026-05-03 03:19:12");
INSERT INTO repair_timeline VALUES("176","2","0","23","IN_PROGRESS","","2026-05-03 03:19:25");
INSERT INTO repair_timeline VALUES("177","2","0","23","IN_PROGRESS","","2026-05-03 03:24:55");
INSERT INTO repair_timeline VALUES("180","2","0","26","PENDING","Repairs initialized from manual check-in.","2026-05-03 03:50:40");
INSERT INTO repair_timeline VALUES("181","2","0","27","PENDING","Repairs initialized from manual check-in.","2026-05-03 03:51:21");
INSERT INTO repair_timeline VALUES("185","2","0","23","COMPLETED","","2026-05-03 04:37:03");
INSERT INTO repair_timeline VALUES("186","2","0","27","PENDING","","2026-05-03 04:37:49");
INSERT INTO repair_timeline VALUES("187","2","0","27","IN_PROGRESS","","2026-05-03 04:38:00");
INSERT INTO repair_timeline VALUES("188","2","0","27","COMPLETED","","2026-05-03 04:38:11");
INSERT INTO repair_timeline VALUES("189","2","0","29","IN_PROGRESS","","2026-05-03 06:25:54");
INSERT INTO repair_timeline VALUES("191","2","13","31","PENDING","Repairs initialized from manual check-in.","2026-05-03 21:35:09");
INSERT INTO repair_timeline VALUES("192","2","13","29","COMPLETED","","2026-05-04 01:28:46");
INSERT INTO repair_timeline VALUES("193","2","13","29","COMPLETED","","2026-05-04 01:28:48");
INSERT INTO repair_timeline VALUES("194","2","3","31","IN_PROGRESS","","2026-05-04 08:22:05");
INSERT INTO repair_timeline VALUES("195","2","6","31","COMPLETED","","2026-05-04 11:15:46");
INSERT INTO repair_timeline VALUES("198","2","3","15","IN_PROGRESS","","2026-05-04 15:25:08");
INSERT INTO repair_timeline VALUES("199","2","3","15","COMPLETED","","2026-05-04 15:35:05");
INSERT INTO repair_timeline VALUES("200","2","3","29","COMPLETED","","2026-05-04 15:40:35");
INSERT INTO repair_timeline VALUES("201","2","3","33","PENDING","Repairs initialized from manual check-in.","2026-05-04 19:19:11");
INSERT INTO repair_timeline VALUES("202","2","6","33","IN_PROGRESS","","2026-05-04 19:21:01");
INSERT INTO repair_timeline VALUES("203","2","7","33","COMPLETED","","2026-05-04 19:22:17");
INSERT INTO repair_timeline VALUES("204","2","3","34","PENDING","Repairs initialized from manual check-in.","2026-05-04 22:45:15");
INSERT INTO repair_timeline VALUES("205","2","3","34","IN_PROGRESS","","2026-05-04 22:46:37");
INSERT INTO repair_timeline VALUES("206","2","3","34","COMPLETED","","2026-05-04 22:59:56");
INSERT INTO repair_timeline VALUES("207","2","3","35","PENDING","Repairs initialized from manual check-in.","2026-05-05 00:23:46");
INSERT INTO repair_timeline VALUES("208","2","3","35","IN_PROGRESS","","2026-05-05 00:24:04");
INSERT INTO repair_timeline VALUES("209","2","3","35","COMPLETED","","2026-05-05 00:25:12");
INSERT INTO repair_timeline VALUES("210","2","3","36","PENDING","Repairs initialized from manual check-in.","2026-05-05 04:08:34");
INSERT INTO repair_timeline VALUES("211","2","3","37","PENDING","Repairs initialized from manual check-in.","2026-05-05 04:09:15");
INSERT INTO repair_timeline VALUES("212","2","3","37","IN_PROGRESS","","2026-05-05 04:13:43");
INSERT INTO repair_timeline VALUES("213","2","3","37","COMPLETED","","2026-05-05 04:13:54");
INSERT INTO repair_timeline VALUES("214","2","3","38","PENDING","Repairs initialized from manual check-in.","2026-05-17 19:51:26");
INSERT INTO repair_timeline VALUES("215","2","3","36","IN_PROGRESS","","2026-05-28 08:05:41");
INSERT INTO repair_timeline VALUES("216","2","3","36","IN_PROGRESS","","2026-05-28 08:05:47");
INSERT INTO repair_timeline VALUES("217","2","3","38","IN_PROGRESS","","2026-05-29 06:35:02");
INSERT INTO repair_timeline VALUES("218","2","3","36","CANCELLED","","2026-05-29 06:49:54");
INSERT INTO repair_timeline VALUES("219","1","2","5","IN_PROGRESS","","2026-06-01 07:26:53");
INSERT INTO repair_timeline VALUES("220","1","2","5","CANCELLED","","2026-06-01 07:28:09");
INSERT INTO repair_timeline VALUES("221","1","2","4","IN_PROGRESS","","2026-06-01 07:28:44");
INSERT INTO repair_timeline VALUES("222","1","2","39","PENDING","Repairs initialized from manual check-in.","2026-06-01 07:29:43");
INSERT INTO repair_timeline VALUES("223","1","2","39","IN_PROGRESS","","2026-06-01 07:31:37");
INSERT INTO repair_timeline VALUES("224","1","2","4","CANCELLED","","2026-06-01 07:32:26");
INSERT INTO repair_timeline VALUES("225","1","2","39","IN_PROGRESS","","2026-06-01 07:32:39");
INSERT INTO repair_timeline VALUES("226","1","2","40","PENDING","Repairs initialized from manual check-in.","2026-06-01 07:33:24");
INSERT INTO repair_timeline VALUES("227","1","2","40","IN_PROGRESS","","2026-06-01 07:33:42");
INSERT INTO repair_timeline VALUES("228","1","2","40","IN_PROGRESS","","2026-06-01 07:34:16");
INSERT INTO repair_timeline VALUES("229","1","2","40","IN_PROGRESS","","2026-06-01 07:37:05");
INSERT INTO repair_timeline VALUES("230","1","2","40","IN_PROGRESS","","2026-06-01 07:37:23");
INSERT INTO repair_timeline VALUES("231","1","2","40","CANCELLED","","2026-06-01 07:37:39");
INSERT INTO repair_timeline VALUES("232","1","2","40","CANCELLED","","2026-06-01 07:38:13");
INSERT INTO repair_timeline VALUES("233","1","2","41","PENDING","Repairs initialized from manual check-in.","2026-06-01 07:38:29");
INSERT INTO repair_timeline VALUES("234","1","2","39","IN_PROGRESS","","2026-06-01 07:38:34");
INSERT INTO repair_timeline VALUES("235","1","2","39","IN_PROGRESS","","2026-06-01 07:40:37");
INSERT INTO repair_timeline VALUES("236","1","2","39","COMPLETED","","2026-06-01 07:41:47");
INSERT INTO repair_timeline VALUES("237","1","2","41","PENDING","","2026-06-01 07:43:34");
INSERT INTO repair_timeline VALUES("238","1","2","41","IN_PROGRESS","","2026-06-01 07:43:50");
INSERT INTO repair_timeline VALUES("239","1","2","42","PENDING","Repairs initialized from manual check-in.","2026-06-01 07:44:04");
INSERT INTO repair_timeline VALUES("240","2","6","38","IN_PROGRESS","","2026-06-03 01:18:18");
INSERT INTO repair_timeline VALUES("241","2","3","19","PENDING","","2026-06-03 01:19:10");
INSERT INTO repair_timeline VALUES("242","2","3","38","COMPLETED","","2026-06-03 02:12:11");
INSERT INTO repair_timeline VALUES("243","2","3","43","PENDING","Repairs initialized from manual check-in.","2026-06-03 05:18:36");
INSERT INTO repair_timeline VALUES("244","2","3","43","IN_PROGRESS","","2026-06-03 05:19:17");
INSERT INTO repair_timeline VALUES("245","2","3","43","COMPLETED","","2026-06-03 05:19:35");
INSERT INTO repair_timeline VALUES("246","2","3","44","PENDING","Repairs initialized from manual check-in.","2026-06-03 06:27:57");
INSERT INTO repair_timeline VALUES("247","2","3","44","COMPLETED","","2026-06-03 06:30:46");
INSERT INTO repair_timeline VALUES("248","2","3","45","PENDING","Repairs initialized from manual check-in.","2026-06-03 06:40:40");
INSERT INTO repair_timeline VALUES("249","2","3","10","CANCELLED","","2026-06-03 06:42:07");
INSERT INTO repair_timeline VALUES("250","2","3","19","CANCELLED","","2026-06-03 06:42:12");
INSERT INTO repair_timeline VALUES("251","2","3","26","CANCELLED","","2026-06-03 06:42:16");
INSERT INTO repair_timeline VALUES("252","2","3","45","CANCELLED","","2026-06-03 06:42:23");
INSERT INTO repair_timeline VALUES("253","2","3","46","PENDING","Repairs initialized from manual check-in.","2026-06-03 06:44:23");
INSERT INTO repair_timeline VALUES("254","2","3","46","CANCELLED","","2026-06-03 06:45:29");
INSERT INTO repair_timeline VALUES("255","2","3","47","PENDING","Repairs initialized from manual check-in.","2026-06-03 06:48:34");
INSERT INTO repair_timeline VALUES("256","2","3","47","CANCELLED","","2026-06-03 06:49:06");
INSERT INTO repair_timeline VALUES("257","2","3","48","PENDING","Repairs initialized from manual check-in.","2026-06-03 06:56:51");
INSERT INTO repair_timeline VALUES("258","2","3","49","PENDING","Repairs initialized from manual check-in.","2026-06-03 06:59:27");
INSERT INTO repair_timeline VALUES("259","2","3","49","CANCELLED","","2026-06-03 06:59:54");
INSERT INTO repair_timeline VALUES("260","2","3","48","CANCELLED","","2026-06-03 06:59:58");
INSERT INTO repair_timeline VALUES("261","2","3","50","PENDING","Repairs initialized from manual check-in.","2026-06-03 07:03:58");
INSERT INTO repair_timeline VALUES("262","2","3","51","PENDING","Repairs initialized from manual check-in.","2026-06-03 07:06:01");
INSERT INTO repair_timeline VALUES("263","2","3","50","CANCELLED","","2026-06-03 07:06:29");
INSERT INTO repair_timeline VALUES("264","2","3","52","PENDING","Repairs initialized from manual check-in.","2026-06-03 07:15:36");
INSERT INTO repair_timeline VALUES("265","2","3","51","IN_PROGRESS","","2026-06-03 07:37:33");
INSERT INTO repair_timeline VALUES("266","2","3","51","COMPLETED","","2026-06-03 07:38:01");
INSERT INTO repair_timeline VALUES("267","2","3","53","PENDING","Repairs initialized from manual check-in.","2026-06-03 07:55:29");
INSERT INTO repair_timeline VALUES("268","2","3","52","PENDING","","2026-06-03 07:58:26");
INSERT INTO repair_timeline VALUES("269","2","3","52","PENDING","","2026-06-03 07:58:27");
INSERT INTO repair_timeline VALUES("270","2","3","54","PENDING","Repairs initialized from manual check-in.","2026-06-03 08:00:24");
INSERT INTO repair_timeline VALUES("271","2","7","54","CANCELLED","","2026-06-03 08:10:38");
INSERT INTO repair_timeline VALUES("272","2","7","54","CANCELLED","","2026-06-03 08:10:39");
INSERT INTO repair_timeline VALUES("273","2","7","52","CANCELLED","","2026-06-03 08:10:50");
INSERT INTO repair_timeline VALUES("274","2","7","53","CANCELLED","","2026-06-03 08:10:57");
INSERT INTO repair_timeline VALUES("275","2","3","55","PENDING","Repairs initialized from manual check-in.","2026-06-03 08:11:35");
INSERT INTO repair_timeline VALUES("276","2","3","55","COMPLETED","","2026-06-03 08:12:00");
INSERT INTO repair_timeline VALUES("277","2","3","56","PENDING","Repairs initialized from manual check-in.","2026-06-03 08:18:52");
INSERT INTO repair_timeline VALUES("278","2","3","56","IN_PROGRESS","","2026-06-03 08:19:20");
INSERT INTO repair_timeline VALUES("279","2","3","56","COMPLETED","","2026-06-03 08:19:31");
INSERT INTO repair_timeline VALUES("280","2","3","57","PENDING","Repairs initialized from manual check-in.","2026-06-03 08:50:55");
INSERT INTO repair_timeline VALUES("281","2","3","58","PENDING","Repairs initialized from manual check-in.","2026-06-03 09:36:00");
INSERT INTO repair_timeline VALUES("282","2","3","58","COMPLETED","","2026-06-03 10:45:51");
INSERT INTO repair_timeline VALUES("283","2","3","58","COMPLETED","","2026-06-03 10:46:22");
INSERT INTO repair_timeline VALUES("284","2","3","59","PENDING","Repairs initialized from manual check-in.","2026-06-03 10:48:58");
INSERT INTO repair_timeline VALUES("285","2","3","59","COMPLETED","","2026-06-03 10:50:27");
INSERT INTO repair_timeline VALUES("286","2","3","57","PENDING","","2026-06-03 11:09:09");
INSERT INTO repair_timeline VALUES("287","2","3","57","COMPLETED","","2026-06-03 11:09:18");
INSERT INTO repair_timeline VALUES("288","2","3","60","PENDING","Repairs initialized from manual check-in.","2026-06-03 11:11:56");
INSERT INTO repair_timeline VALUES("289","2","3","61","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:05:27");
INSERT INTO repair_timeline VALUES("290","2","3","60","CANCELLED","","2026-06-03 12:05:56");
INSERT INTO repair_timeline VALUES("291","2","3","62","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:06:09");
INSERT INTO repair_timeline VALUES("292","2","3","63","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:07:45");
INSERT INTO repair_timeline VALUES("293","2","3","64","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:34:42");
INSERT INTO repair_timeline VALUES("294","2","3","65","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:36:26");
INSERT INTO repair_timeline VALUES("295","2","3","66","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:38:12");
INSERT INTO repair_timeline VALUES("296","2","3","67","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:43:19");
INSERT INTO repair_timeline VALUES("297","2","3","67","CANCELLED","","2026-06-03 12:49:03");
INSERT INTO repair_timeline VALUES("298","2","3","66","CANCELLED","","2026-06-03 12:49:09");
INSERT INTO repair_timeline VALUES("299","2","3","65","CANCELLED","","2026-06-03 12:49:15");
INSERT INTO repair_timeline VALUES("300","2","3","64","CANCELLED","","2026-06-03 12:49:20");
INSERT INTO repair_timeline VALUES("301","2","3","63","CANCELLED","","2026-06-03 12:49:25");
INSERT INTO repair_timeline VALUES("302","2","3","68","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:49:45");
INSERT INTO repair_timeline VALUES("303","2","3","68","CANCELLED","","2026-06-03 12:50:42");
INSERT INTO repair_timeline VALUES("304","2","3","69","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:50:56");
INSERT INTO repair_timeline VALUES("305","2","3","70","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:51:17");
INSERT INTO repair_timeline VALUES("306","2","3","69","CANCELLED","","2026-06-03 12:51:32");
INSERT INTO repair_timeline VALUES("307","2","3","71","PENDING","Repairs initialized from manual check-in.","2026-06-03 12:54:47");
INSERT INTO repair_timeline VALUES("308","2","3","72","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:14:39");
INSERT INTO repair_timeline VALUES("309","2","3","70","CANCELLED","","2026-06-03 13:14:55");
INSERT INTO repair_timeline VALUES("310","2","3","73","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:15:31");
INSERT INTO repair_timeline VALUES("311","2","3","73","CANCELLED","","2026-06-03 13:15:54");
INSERT INTO repair_timeline VALUES("312","2","3","72","CANCELLED","","2026-06-03 13:15:59");
INSERT INTO repair_timeline VALUES("313","2","3","74","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:18:11");
INSERT INTO repair_timeline VALUES("314","2","3","74","CANCELLED","","2026-06-03 13:18:49");
INSERT INTO repair_timeline VALUES("315","2","3","75","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:19:10");
INSERT INTO repair_timeline VALUES("316","2","3","76","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:19:45");
INSERT INTO repair_timeline VALUES("317","2","3","76","CANCELLED","","2026-06-03 13:20:19");
INSERT INTO repair_timeline VALUES("318","2","3","75","CANCELLED","","2026-06-03 13:20:26");
INSERT INTO repair_timeline VALUES("319","2","3","77","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:26:37");
INSERT INTO repair_timeline VALUES("320","2","3","78","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:27:06");
INSERT INTO repair_timeline VALUES("321","2","3","78","CANCELLED","","2026-06-03 13:27:23");
INSERT INTO repair_timeline VALUES("322","2","3","77","CANCELLED","","2026-06-03 13:27:29");
INSERT INTO repair_timeline VALUES("323","2","3","79","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:29:25");
INSERT INTO repair_timeline VALUES("324","2","3","80","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:30:24");
INSERT INTO repair_timeline VALUES("325","2","3","81","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:30:37");
INSERT INTO repair_timeline VALUES("326","2","3","81","COMPLETED","","2026-06-03 13:31:50");
INSERT INTO repair_timeline VALUES("327","2","7","80","COMPLETED","","2026-06-03 13:32:28");
INSERT INTO repair_timeline VALUES("328","2","3","82","PENDING","Repairs initialized from manual check-in.","2026-06-03 13:41:23");
INSERT INTO repair_timeline VALUES("329","2","3","79","CANCELLED","","2026-06-03 13:41:31");
INSERT INTO repair_timeline VALUES("330","2","3","79","CANCELLED","","2026-06-03 13:41:31");
INSERT INTO repair_timeline VALUES("331","2","3","83","PENDING","Repairs initialized from manual check-in.","2026-06-03 14:11:19");
INSERT INTO repair_timeline VALUES("332","2","3","83","CANCELLED","","2026-06-03 17:47:51");
INSERT INTO repair_timeline VALUES("333","2","3","82","CANCELLED","","2026-06-03 17:48:02");
INSERT INTO repair_timeline VALUES("334","2","3","84","PENDING","Repairs initialized from manual check-in.","2026-06-03 17:50:58");
INSERT INTO repair_timeline VALUES("335","2","3","84","CANCELLED","","2026-06-03 18:02:42");
INSERT INTO repair_timeline VALUES("336","2","3","85","PENDING","Repairs initialized from manual check-in.","2026-06-03 18:04:18");
INSERT INTO repair_timeline VALUES("337","2","3","85","COMPLETED","","2026-06-03 18:24:52");
INSERT INTO repair_timeline VALUES("338","2","3","86","PENDING","Repairs initialized from manual check-in.","2026-06-03 21:49:59");
INSERT INTO repair_timeline VALUES("339","2","3","86","COMPLETED","","2026-06-03 21:52:09");


CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO roles VALUES("1","SUPER_ADMIN");
INSERT INTO roles VALUES("2","OWNER");
INSERT INTO roles VALUES("3","MANAGER");
INSERT INTO roles VALUES("4","CASHIER");
INSERT INTO roles VALUES("5","MECHANIC");


CREATE TABLE `service_bays` (
  `bay_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `bay_name` varchar(50) NOT NULL,
  `status` varchar(50) DEFAULT 'AVAILABLE',
  PRIMARY KEY (`bay_id`),
  KEY `tenant_id` (`tenant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO service_bays VALUES("1","1","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("2","1","Bay 2","OCCUPIED");
INSERT INTO service_bays VALUES("3","2","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("4","2","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("5","3","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("6","3","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("7","4","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("8","4","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("9","5","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("10","5","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("11","6","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("12","6","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("13","7","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("14","7","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("15","8","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("16","8","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("17","9","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("18","9","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("19","11","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("20","11","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("21","12","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("22","12","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("23","13","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("24","13","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("28","22","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("29","22","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("30","24","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("31","24","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("32","28","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("33","28","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("34","29","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("35","29","Bay 2","AVAILABLE");
INSERT INTO service_bays VALUES("36","30","Bay 1","AVAILABLE");
INSERT INTO service_bays VALUES("37","30","Bay 2","AVAILABLE");


CREATE TABLE `services` (
  `service_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `master_id` int(11) DEFAULT NULL,
  `service_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `estimated_time` varchar(50) DEFAULT NULL,
  `tenant_min_price` decimal(10,2) DEFAULT NULL,
  `tenant_max_price` decimal(10,2) DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `min_price` decimal(10,2) DEFAULT NULL,
  `max_price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`service_id`),
  KEY `tenant_id` (`tenant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=34 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO services VALUES("1","1",NULL,"Oil Change","","1500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-15 04:34:56",NULL,NULL);
INSERT INTO services VALUES("2","1",NULL,"Car Tint","w/ free installation","4000.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-15 04:36:02",NULL,NULL);
INSERT INTO services VALUES("3","1",NULL,"Interior Cleaning","","3000.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 06:53:03",NULL,NULL);
INSERT INTO services VALUES("4","1",NULL,"Engine Cleaning","","2500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 06:53:41",NULL,NULL);
INSERT INTO services VALUES("5","1",NULL,"Tire Alignment","","700.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 06:59:12",NULL,NULL);
INSERT INTO services VALUES("6","1",NULL,"Buffing Wax","","500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 07:01:55",NULL,NULL);
INSERT INTO services VALUES("7","1",NULL,"Glass Cleaning","","300.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 07:14:26",NULL,NULL);
INSERT INTO services VALUES("8","1",NULL,"UnderWash","","3500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 07:43:03",NULL,NULL);
INSERT INTO services VALUES("33","2","20","Spark Plug Replacement (Set)","","750.00",NULL,NULL,"600.00","1000.00","ACTIVE","2026-06-03 14:06:50",NULL,NULL);
INSERT INTO services VALUES("10","6",NULL,"HAHAHAHAHAHAAHHA","olanders","100.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-30 08:51:37",NULL,NULL);
INSERT INTO services VALUES("13","1",NULL,"AntiBac","","1000.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-04-05 09:56:39",NULL,NULL);
INSERT INTO services VALUES("14","2",NULL,"Wheel Align","","2500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-04-06 20:16:02",NULL,NULL);
INSERT INTO services VALUES("18","2",NULL,"Aircon Check Up","","2000.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-04-06 21:04:55",NULL,NULL);
INSERT INTO services VALUES("19","2",NULL,"Brake Pad Replacement","","4000.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-04-06 21:17:48",NULL,NULL);
INSERT INTO services VALUES("20","2",NULL,"Air Filter Change","","600.00",NULL,NULL,"600.00","1000.00","ACTIVE","2026-04-06 21:18:10",NULL,NULL);
INSERT INTO services VALUES("32","2","15","Radiator Repair/Cleaning","","1000.00",NULL,NULL,"800.00","1500.00","ACTIVE","2026-05-29 06:29:52",NULL,NULL);
INSERT INTO services VALUES("22","2",NULL,"OIl Filter Change","","700.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-04-06 22:09:10",NULL,NULL);
INSERT INTO services VALUES("23","1",NULL,"Exterior Cleaning","baklas lahat","3500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-05-01 03:44:22",NULL,NULL);
INSERT INTO services VALUES("24","4",NULL,"Engine Oil Change","Complete oil and filter service","1500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-05-02 22:18:06",NULL,NULL);
INSERT INTO services VALUES("25","4",NULL,"Brake Check","Full inspection of brake pads and fluid","500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-05-02 22:18:06",NULL,NULL);
INSERT INTO services VALUES("26","4",NULL,"Annual Maintenance","Full vehicle health checkup","3500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-05-02 22:18:06",NULL,NULL);
INSERT INTO services VALUES("27","1","13","Alternator Repair/Replacement","","4500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-05-03 00:57:54",NULL,NULL);
INSERT INTO services VALUES("28","2","11","Freon Charging","","900.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-05-03 21:30:50",NULL,NULL);
INSERT INTO services VALUES("29","2","17","Shock Absorber Replacement","","5200.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-05-04 06:14:10",NULL,NULL);


CREATE TABLE `shift_requests` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `mechanic_id` int(11) NOT NULL,
  `requested_start` time NOT NULL,
  `requested_end` time NOT NULL,
  `reason` text DEFAULT NULL,
  `status` enum('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',
  `is_seen` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `processed_by` int(11) DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `requested_days` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`request_id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `mechanic_id` (`mechanic_id`),
  KEY `processed_by` (`processed_by`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO shift_requests VALUES("1","2","2","08:00:00","14:00:00","may school pa","APPROVED","1","2026-05-03 22:57:46","13","2026-05-03 23:34:03",NULL);
INSERT INTO shift_requests VALUES("2","2","2","08:00:00","17:00:00","free time na ulit","REJECTED","1","2026-05-03 23:38:53","13","2026-05-03 23:39:36",NULL);


CREATE TABLE `subscription_plans` (
  `plan_id` int(11) NOT NULL AUTO_INCREMENT,
  `plan_name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `price_yearly` decimal(10,2) DEFAULT NULL,
  `duration_months` int(11) NOT NULL,
  `max_users` int(11) NOT NULL,
  `max_service_bays` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `features` text DEFAULT NULL,
  PRIMARY KEY (`plan_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO subscription_plans VALUES("1","BASIC","3000.00","28800.00","0","5","2",NULL,"ACTIVE","");
INSERT INTO subscription_plans VALUES("2","PRO","6499.00","58490.00","0","20","5",NULL,"ACTIVE",NULL);
INSERT INTO subscription_plans VALUES("3","ENTERPRISE","24999.00","224990.00","0","100","20",NULL,"ACTIVE",NULL);


CREATE TABLE `support_messages` (
  `message_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `sender_role` enum('ADMIN','TENANT') NOT NULL,
  `sender_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`message_id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `sender_id` (`sender_id`)
) ENGINE=MyISAM AUTO_INCREMENT=47 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO support_messages VALUES("1","1","ADMIN","1","bro","1","2026-05-02 03:52:57");
INSERT INTO support_messages VALUES("2","1","TENANT","2","ano","1","2026-05-02 03:53:59");
INSERT INTO support_messages VALUES("3","1","TENANT","2","sino ka","1","2026-05-02 03:54:01");
INSERT INTO support_messages VALUES("4","1","ADMIN","1","hahaah secret","1","2026-05-02 03:55:54");
INSERT INTO support_messages VALUES("5","1","TENANT","2","huh","1","2026-05-02 03:58:01");
INSERT INTO support_messages VALUES("6","1","ADMIN","1","bahala ka","1","2026-05-02 03:58:25");
INSERT INTO support_messages VALUES("7","1","TENANT","2","Hello, I\'m inquiring about the suspension of my shop (Kei Cars). How can I resolve this?","1","2026-05-02 04:02:53");
INSERT INTO support_messages VALUES("8","1","TENANT","2","Hello, I\'m inquiring about the suspension of my shop (Kei Cars). How can I resolve this?","1","2026-05-02 04:04:32");
INSERT INTO support_messages VALUES("9","1","TENANT","8","heh","1","2026-05-02 06:35:10");
INSERT INTO support_messages VALUES("10","2","TENANT","3","hii","1","2026-05-03 07:16:37");
INSERT INTO support_messages VALUES("11","2","TENANT","3","hey","1","2026-05-04 08:50:20");
INSERT INTO support_messages VALUES("12","22","TENANT","34","Hello, I\'m inquiring about the suspension of my shop (Aguila Glass). How can I resolve this?","1","2026-05-04 15:07:36");
INSERT INTO support_messages VALUES("13","22","ADMIN","1","wag na","0","2026-05-04 15:08:07");
INSERT INTO support_messages VALUES("14","2","TENANT","3","jerowmie","1","2026-05-05 01:15:03");
INSERT INTO support_messages VALUES("15","22","ADMIN","1","ano","0","2026-05-16 06:36:41");
INSERT INTO support_messages VALUES("16","2","TENANT","3","i need help","1","2026-05-17 20:00:18");
INSERT INTO support_messages VALUES("17","2","TENANT","3","help, our website got removed","1","2026-05-26 03:18:05");
INSERT INTO support_messages VALUES("18","2","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-05-26 03:18:05");
INSERT INTO support_messages VALUES("19","2","TENANT","3","hi","1","2026-05-26 03:18:12");
INSERT INTO support_messages VALUES("20","2","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-05-26 03:18:12");
INSERT INTO support_messages VALUES("21","2","TENANT","3","hey","1","2026-05-26 03:20:56");
INSERT INTO support_messages VALUES("22","1","TENANT","2","hi, our websiter got removed","1","2026-05-26 03:21:33");
INSERT INTO support_messages VALUES("23","1","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-05-26 03:21:33");
INSERT INTO support_messages VALUES("24","1","TENANT","2","hi","1","2026-05-26 03:23:20");
INSERT INTO support_messages VALUES("25","1","TENANT","2","hi","1","2026-05-26 18:24:40");
INSERT INTO support_messages VALUES("26","1","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-05-26 18:24:40");
INSERT INTO support_messages VALUES("27","1","TENANT","2","ok","1","2026-05-26 18:24:45");
INSERT INTO support_messages VALUES("28","1","TENANT","2","help","1","2026-05-26 18:26:21");
INSERT INTO support_messages VALUES("29","1","TENANT","2","lala","1","2026-05-26 18:28:51");
INSERT INTO support_messages VALUES("30","1","ADMIN","1","whats up","1","2026-05-26 19:13:25");
INSERT INTO support_messages VALUES("31","1","ADMIN","1","junjun","1","2026-05-26 19:29:26");
INSERT INTO support_messages VALUES("32","2","TENANT","3","ano","1","2026-05-26 19:51:48");
INSERT INTO support_messages VALUES("33","2","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-05-26 19:51:48");
INSERT INTO support_messages VALUES("34","2","TENANT","3","hi","1","2026-05-28 23:08:45");
INSERT INTO support_messages VALUES("35","1","TENANT","2","hi","1","2026-06-01 22:15:40");
INSERT INTO support_messages VALUES("36","1","TENANT","2","help","1","2026-06-01 22:15:47");
INSERT INTO support_messages VALUES("37","1","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-06-01 22:15:47");
INSERT INTO support_messages VALUES("38","2","TENANT","3","harolddddddddddd","1","2026-06-13 00:58:37");
INSERT INTO support_messages VALUES("39","2","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-06-13 00:58:37");
INSERT INTO support_messages VALUES("40","2","TENANT","3","help","1","2026-07-27 21:35:28");
INSERT INTO support_messages VALUES("41","2","TENANT","3","need help","1","2026-07-27 21:35:42");
INSERT INTO support_messages VALUES("42","2","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","0","2026-07-27 21:35:42");
INSERT INTO support_messages VALUES("43","1","TENANT","2","hello","1","2026-07-31 15:24:06");
INSERT INTO support_messages VALUES("44","1","TENANT","2","pangit mo ian","1","2026-08-01 10:19:49");
INSERT INTO support_messages VALUES("45","1","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-08-01 10:19:49");
INSERT INTO support_messages VALUES("46","1","TENANT","2","hey hey im from the future","0","2026-08-01 10:24:03");


CREATE TABLE `system_backups` (
  `backup_id` int(11) NOT NULL AUTO_INCREMENT,
  `backup_name` varchar(100) NOT NULL,
  `backup_filename` varchar(150) NOT NULL,
  `backup_type` varchar(20) DEFAULT 'Full System',
  `backup_size` float DEFAULT 0,
  `status` varchar(20) DEFAULT 'SUCCESS',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`backup_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



CREATE TABLE `system_settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  PRIMARY KEY (`setting_key`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO system_settings VALUES("app_name","AutoFix Hub");
INSERT INTO system_settings VALUES("auto_approve_tenant","on");
INSERT INTO system_settings VALUES("default_staff_role","mechanic");
INSERT INTO system_settings VALUES("maintenance_mode","off");
INSERT INTO system_settings VALUES("max_storage_gb","5");
INSERT INTO system_settings VALUES("support_email","support@autofixhub.com");


CREATE TABLE `tenant_payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `subscription_id` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_method` enum('PAYMONGO','GCASH','CARD') NOT NULL,
  `transaction_reference` varchar(150) DEFAULT NULL,
  `payment_status` enum('PENDING','SUCCESS','FAILED') NOT NULL,
  `payment_date` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`payment_id`),
  KEY `fk_tenant_payments_tenant_id` (`tenant_id`),
  KEY `fk_tenant_payments_subscription_id` (`subscription_id`)
) ENGINE=MyISAM AUTO_INCREMENT=49 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO tenant_payments VALUES("1","1","1","19990.00","PAYMONGO","TRX-2126ADCB9","SUCCESS","2026-03-14 23:35:39");
INSERT INTO tenant_payments VALUES("2","2","2","19990.00","PAYMONGO","TRX-A3A2C5C5D","SUCCESS","2026-03-16 04:39:06");
INSERT INTO tenant_payments VALUES("3","3","3","6499.00","PAYMONGO","TRX-3A09031FC","SUCCESS","2026-03-16 07:09:14");
INSERT INTO tenant_payments VALUES("4","4","4","6499.00","PAYMONGO","TRX-5C93EE750","SUCCESS","2026-03-16 08:17:05");
INSERT INTO tenant_payments VALUES("5","5","5","6499.00","PAYMONGO","TRX-3F69CC7CD","SUCCESS","2026-03-17 00:37:21");
INSERT INTO tenant_payments VALUES("6","6","6","6499.00","PAYMONGO","TRX-95CC76CD9","SUCCESS","2026-03-17 01:55:45");
INSERT INTO tenant_payments VALUES("7","7","7","6499.00","PAYMONGO","TRX-46CF81E58","SUCCESS","2026-03-23 11:01:22");
INSERT INTO tenant_payments VALUES("8","8","8","249990.00","PAYMONGO","TRX-76D329822","SUCCESS","2026-03-23 11:27:59");
INSERT INTO tenant_payments VALUES("9","9","9","1999.00","PAYMONGO","TRX-97A320AA8","SUCCESS","2026-03-23 12:05:06");
INSERT INTO tenant_payments VALUES("10","10","10","24999.00","PAYMONGO","TRX-9DEC54F8A","SUCCESS","2026-03-24 00:44:57");
INSERT INTO tenant_payments VALUES("11","11","11","6499.00","PAYMONGO","TRX-2D5136152","SUCCESS","2026-03-24 00:49:30");
INSERT INTO tenant_payments VALUES("12","12","12","1999.00","PAYMONGO","TRX-1092D4841","SUCCESS","2026-03-24 01:10:59");
INSERT INTO tenant_payments VALUES("13","13","13","1999.00","PAYMONGO","TRX-0EF940A4A","SUCCESS","2026-03-24 01:47:54");
INSERT INTO tenant_payments VALUES("14","14","14","24999.00","PAYMONGO","TRX-2022E3417","SUCCESS","2026-04-04 01:58:07");
INSERT INTO tenant_payments VALUES("15","15","15","6499.00","PAYMONGO","TRX-BF0DEAA67","SUCCESS","2026-04-06 10:38:23");
INSERT INTO tenant_payments VALUES("16","16","16","6499.00","PAYMONGO","TRX-BFE0DC233","SUCCESS","2026-04-06 16:12:50");
INSERT INTO tenant_payments VALUES("17","1","17","17990.00","","RNW-0FB29E435","SUCCESS","2026-05-02 02:56:42");
INSERT INTO tenant_payments VALUES("18","1","18","2000.00","GCASH","UPG-5E0A528CF","SUCCESS","2026-05-02 03:10:11");
INSERT INTO tenant_payments VALUES("19","1","19","6499.00","","UPG-3F431ECAD","SUCCESS","2026-05-02 03:21:06");
INSERT INTO tenant_payments VALUES("20","1","20","224990.00","CARD","UPG-73D8F2FEF","SUCCESS","2026-05-02 03:26:52");
INSERT INTO tenant_payments VALUES("21","1","21","58490.00","GCASH","UPG-583F48CEA","SUCCESS","2026-05-02 03:34:34");
INSERT INTO tenant_payments VALUES("22","17","23","2000.00","GCASH","TRX-E5C079D42","SUCCESS","2026-05-02 04:22:31");
INSERT INTO tenant_payments VALUES("23","18","24","2000.00","CARD","TRX-BB95EBAAD","SUCCESS","2026-05-02 04:31:16");
INSERT INTO tenant_payments VALUES("24","19","25","2000.00","CARD","TRX-C09B41689","SUCCESS","2026-05-02 04:35:12");
INSERT INTO tenant_payments VALUES("25","20","26","24999.00","CARD","TRX-F59BF924F","SUCCESS","2026-05-02 04:43:29");
INSERT INTO tenant_payments VALUES("26","21","27","2000.00","CARD","TRX-BC4FA5DAA","SUCCESS","2026-05-02 04:50:51");
INSERT INTO tenant_payments VALUES("27","2","28","6499.00","GCASH","UPG-C64954D95","SUCCESS","2026-05-03 06:03:51");
INSERT INTO tenant_payments VALUES("28","2","29","24999.00","GCASH","UPG-F5C9F5590","SUCCESS","2026-05-04 06:18:25");
INSERT INTO tenant_payments VALUES("29","2","30","6499.00","GCASH","UPG-AFE8A6D57","SUCCESS","2026-05-04 06:31:08");
INSERT INTO tenant_payments VALUES("30","2","30","6499.00","GCASH","RNW-7F199B523","SUCCESS","2026-05-04 08:38:05");
INSERT INTO tenant_payments VALUES("31","22","31","224990.00","CARD","TRX-F58B67B63","SUCCESS","2026-05-04 14:36:03");
INSERT INTO tenant_payments VALUES("32","23","33","33600.00","","TRX-87477AD88","SUCCESS","2026-05-04 21:37:08");
INSERT INTO tenant_payments VALUES("33","24","34","58490.00","CARD","TRX-5FA40A9AE","SUCCESS","2026-05-04 21:42:26");
INSERT INTO tenant_payments VALUES("34","24","35","24999.00","GCASH","UPG-B75473328","SUCCESS","2026-05-04 21:50:44");
INSERT INTO tenant_payments VALUES("35","25","36","24999.00","GCASH","TRX-4E1E17BA3","SUCCESS","2026-05-05 00:37:55");
INSERT INTO tenant_payments VALUES("36","26","37","6499.00","GCASH","TRX-CD029B454","SUCCESS","2026-05-05 02:14:30");
INSERT INTO tenant_payments VALUES("37","27","38","6499.00","CARD","TRX-8D8C8A396","SUCCESS","2026-05-05 02:52:43");
INSERT INTO tenant_payments VALUES("38","28","39","6499.00","CARD","TRX-AF7B558D7","SUCCESS","2026-05-05 03:51:49");
INSERT INTO tenant_payments VALUES("39","29","40","24999.00","CARD","TRX-EE3830A5B","SUCCESS","2026-05-05 03:54:00");
INSERT INTO tenant_payments VALUES("40","2","30","6499.00","GCASH","RNW-C7BA8DC13","SUCCESS","2026-05-29 06:59:18");
INSERT INTO tenant_payments VALUES("41","2","41","224990.00","","UPG-A43BF60E7","SUCCESS","2026-05-29 07:01:19");
INSERT INTO tenant_payments VALUES("42","2","41","224990.00","GCASH","RNW-42AEEAF0A","SUCCESS","2026-05-29 07:01:52");
INSERT INTO tenant_payments VALUES("43","2","42","3000.00","GCASH","UPG-B293D4ACD","SUCCESS","2026-05-29 07:04:03");
INSERT INTO tenant_payments VALUES("44","1","43","224990.00","GCASH","UPG-66580D63F","SUCCESS","2026-06-01 07:44:44");
INSERT INTO tenant_payments VALUES("45","2","44","6499.00","GCASH","UPG-52B337768","SUCCESS","2026-06-03 01:42:29");
INSERT INTO tenant_payments VALUES("46","2","45","3000.00","GCASH","UPG-A843435A9","SUCCESS","2026-06-03 01:42:57");
INSERT INTO tenant_payments VALUES("47","30","46","3000.00","GCASH","TRX-929835702","SUCCESS","2026-06-03 05:28:11");
INSERT INTO tenant_payments VALUES("48","2","45","3000.00","GCASH","RNW-FFD930579","SUCCESS","2026-06-03 07:59:29");


CREATE TABLE `tenant_subscriptions` (
  `subscription_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('ACTIVE','EXPIRED','SUSPENDED','PENDING') NOT NULL,
  `billing_cycle` varchar(50) DEFAULT 'monthly',
  PRIMARY KEY (`subscription_id`),
  KEY `fk_tenant_subscriptions_tenant_id` (`tenant_id`),
  KEY `fk_tenant_subscriptions_plan_id` (`plan_id`)
) ENGINE=MyISAM AUTO_INCREMENT=47 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO tenant_subscriptions VALUES("1","1","2","2026-03-15","2026-06-01","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("2","2","1","2026-03-16","2026-04-15","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("3","3","2","2026-03-16","2026-04-15","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("4","4","2","2026-03-16","2026-04-15","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("5","5","2","2026-03-17","2026-04-16","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("6","6","2","2026-03-17","2026-04-16","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("7","7","2","2026-03-23","2026-04-22","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("8","8","3","2026-03-23","2026-04-22","ACTIVE","yearly");
INSERT INTO tenant_subscriptions VALUES("9","9","1","2026-03-24","2026-04-23","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("10","10","3","2026-03-24","2026-04-23","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("11","11","2","2026-03-24","2026-04-23","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("12","12","1","2026-03-24","2026-04-23","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("13","13","1","2026-03-24","2026-04-23","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("14","14","3","2026-04-04","2026-05-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("15","15","2","2026-04-07","2026-05-07","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("16","16","2","2026-04-07","2026-05-07","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("17","1","2","2026-05-02","2026-06-01","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("18","1","2","2026-05-02","2026-06-01","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("19","1","2","2026-05-02","2026-06-01","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("20","1","2","2026-05-02","2026-06-01","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("21","1","2","2026-05-02","2026-06-01","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("22","1","2","2026-05-02","2026-06-01","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("23","17","1","2026-05-02","2026-06-01","ACTIVE","");
INSERT INTO tenant_subscriptions VALUES("24","18","1","2026-05-02","2026-06-01","ACTIVE","");
INSERT INTO tenant_subscriptions VALUES("25","19","1","2026-05-02","2026-06-01","ACTIVE","");
INSERT INTO tenant_subscriptions VALUES("26","20","3","2026-05-02","2026-06-01","","monthly");
INSERT INTO tenant_subscriptions VALUES("27","21","1","2026-05-02","2026-06-01","ACTIVE","");
INSERT INTO tenant_subscriptions VALUES("28","2","2","2026-05-03","2026-06-02","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("29","2","3","2026-05-04","2026-06-03","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("30","2","2","2026-05-04","2026-08-02","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("31","22","2","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("32","22","2","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("33","23","1","2026-05-05","2026-06-04","","yearly");
INSERT INTO tenant_subscriptions VALUES("34","24","3","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("35","24","3","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("36","25","3","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("37","26","1","2026-05-05","2026-06-04","ACTIVE","yearly");
INSERT INTO tenant_subscriptions VALUES("38","27","1","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("39","28","1","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("40","29","3","2026-05-05","2026-06-04","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("41","2","3","2026-05-29","2028-05-29","ACTIVE","yearly");
INSERT INTO tenant_subscriptions VALUES("42","2","1","2026-05-29","2026-06-28","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("43","1","3","2026-06-01","2027-06-01","ACTIVE","yearly");
INSERT INTO tenant_subscriptions VALUES("44","2","2","2026-06-03","2026-07-03","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("45","2","1","2026-06-03","2026-08-02","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("46","30","1","2026-06-03","2026-07-03","ACTIVE","monthly");


CREATE TABLE `tenants` (
  `tenant_id` int(11) NOT NULL AUTO_INCREMENT,
  `shop_name` varchar(150) NOT NULL,
  `owner_name` varchar(120) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE','SUSPENDED') DEFAULT 'ACTIVE',
  `slug` varchar(100) DEFAULT NULL,
  `business_proof_url` varchar(255) DEFAULT NULL,
  `permit_expiry_date` date DEFAULT NULL,
  `dti_proof_url` varchar(255) DEFAULT NULL,
  `dti_expiry_date` date DEFAULT NULL,
  `id_type` varchar(100) DEFAULT NULL,
  `id_photo_url` varchar(255) DEFAULT NULL,
  `id_expiry_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `logo_url` text DEFAULT NULL,
  `primary_color` varchar(20) DEFAULT '#6366f1',
  `secondary_color` varchar(20) DEFAULT '#030712',
  `description` text DEFAULT NULL,
  `ui_style` varchar(20) DEFAULT 'GLASS',
  `border_radius` varchar(10) DEFAULT '24px',
  `hero_title` text DEFAULT NULL,
  `hero_subtitle` text DEFAULT NULL,
  `banner_url` text DEFAULT NULL,
  `about_text` text DEFAULT NULL,
  `opening_hours` text DEFAULT NULL,
  `facebook_url` text DEFAULT NULL,
  `instagram_url` text DEFAULT NULL,
  `plan_tier` varchar(20) DEFAULT 'PRO',
  `staff_announcement` text DEFAULT NULL,
  `enable_price_limits` int(11) DEFAULT 1,
  `gcash_name` varchar(100) DEFAULT NULL,
  `gcash_number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`tenant_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=31 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO tenants VALUES("1","Kei Cars","Jb Jalasco","jbjalasco05@gmail.com","","","ACTIVE","kei-cars",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-14 23:35:39","","#65f207","#110f03","","GLASS","24px","","kanya kanya na","","","Mon - Sat: 8:00 AM - 5:00 PM","","","PRO","pogi ako","1",NULL,NULL);
INSERT INTO tenants VALUES("2","EliteDrive Auto Repair","Carlo Hernal","josephhernal48@gmail.com","","B.S. Aquino Ave","ACTIVE","elitedrive-auto-repair",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-16 04:39:06","","#37a05a","#051103","ok","VIBRANT","23px","carlooooooooooooo","","","","Mon - Sat: 8:00 AM - 5:00 PM","","aso","PRO",NULL,"1","Carlo Hernal","09205701379");
INSERT INTO tenants VALUES("3","yokohama","Jerome","hsuanfangs12@gmail.com",NULL,"","ACTIVE","yokohama",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-16 07:09:14",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("4","Benjhu Car Repair","Justine Berte","justineberte920@gmail.com",NULL,"","ACTIVE","benjhu-car-repair",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-16 08:17:05",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("5","Toyota ","cj","nevernagingsayo@gmail.com",NULL,"","ACTIVE","toyota",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-17 00:37:21",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("6","Auto Repair Shop","keane","carlohernal69@gmail.com",NULL,"","ACTIVE","auto-repair-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-17 01:55:44",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("7","Piere Shop","Piere  Kups","bejoyiy550@pazard.com",NULL,"","ACTIVE","piere-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-23 11:01:22",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("8","Argem Shop","Argem Tiangco","citokol122@paylaar.com",NULL,"","ACTIVE","argem-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-23 11:27:59",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("9","Harvey Shop","Harvey The Man","jopiroh563@paylaar.com",NULL,"","ACTIVE","harvey-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-23 12:05:06",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("10","Manila ","Carlo","jiwasah528@pazard.com",NULL,"","ACTIVE","manila",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 00:44:57",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("11","baguio","olan","nawodon238@pazard.com","","","ACTIVE","baguio",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 00:49:30","","#f264e6","#030712","","GLASS","24px","","","","","Mon - Sat: 8:00 AM - 5:00 PM","","","PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("12","Kyle Shop","kyle jio","bowax31375@paylaar.com",NULL,"","ACTIVE","kyle-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 01:10:59",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("13","Baliwg","jb","teditof189@pazard.com","","","ACTIVE","baliwg",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 01:47:54","","#64f2c2","#030712","","GLASS","24px","","","","","Mon - Sat: 8:00 AM - 5:00 PM","","","PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("14","Siraniko","Justin Bieber","penefol835@flownue.com",NULL,"","ACTIVE","siraniko","uploads/business_proofs/1775293064_2024_Nitro_option_01_3840x2400.jpg",NULL,NULL,NULL,NULL,NULL,NULL,"2026-04-04 01:58:06",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("15","Shop ni JB","John Benedict Jalasco","ropofay449@nazisat.com",NULL,"","ACTIVE","shop-ni-jb","uploads/business_proofs/1775497064_business.png",NULL,NULL,NULL,"Driver\'s License","uploads/id_photos/1775497064_id_validid.jpg",NULL,"2026-04-06 10:38:23",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("16","lapit na","haha","noyibev463@lealking.com",NULL,"","ACTIVE","lapit-na","uploads/business_proofs/1775517146_business.png",NULL,NULL,NULL,"Driver\'s License","uploads/id_photos/1775517146_id_validid.jpg",NULL,"2026-04-06 16:12:50",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("17","Auto  Zone","Hershey  Puppy","haway22061@kynninc.com",NULL,"","ACTIVE","auto-zone",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-05-02 04:22:31",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("18","diyan diyan lng","haahha","dokogen672@lohinja.com",NULL,"no","ACTIVE","diyan-diyan-lng","",NULL,NULL,NULL,"Voter\'s ID","",NULL,"2026-05-02 04:31:16",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("19","wag na","fewfwe","jivega1241@lohinja.com",NULL,"fdsf","ACTIVE","wag-na","uploads/tenants/proof_1777721695_8653.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777721695_6367.jpg",NULL,"2026-05-02 04:35:12",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("20","[REJECTED] hi","hihi","figiva7427@kynninc.com",NULL,"jhbfehjf","","hi","uploads/tenants/proof_1777722190_4944.png",NULL,NULL,NULL,"Voter\'s ID","uploads/tenants/id_1777722190_5682.jpg",NULL,"2026-05-02 04:43:29",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("21","ok","justin bieber","bayoc75613@lohinja.com",NULL,"refrgrg","ACTIVE","ok","uploads/tenants/proof_1777722634_6237.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777722634_9119.jpg",NULL,"2026-05-02 04:50:51",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("22","Aguila Glass","Harold John","xiyoki3096@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","aguila-glass","uploads/tenants/proof_1777930539_6361.png",NULL,NULL,NULL,"Voter\'s ID","uploads/tenants/id_1777930539_7140.jpg",NULL,"2026-05-04 14:36:03",NULL,"#6366f1","#030712",NULL,"GLASS","24px","Aguila Glass",NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("23","[REJECTED] TSR","Jobert","bedahec955@lohinja.com",NULL,"B.S. Aquino Ave","","tsr","uploads/tenants/proof_1777955795_9409.png",NULL,NULL,NULL,"Philippine Passport","uploads/tenants/id_1777955795_3164.jpg",NULL,"2026-05-04 21:37:08",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("24","Jerome","olan","nowoga9985@lohinja.com",NULL,"B.S. Aquino Ave","ACTIVE","jerome","uploads/tenants/proof_1777956128_7650.png",NULL,NULL,NULL,"PRC ID","uploads/tenants/id_1777956128_5303.jpg",NULL,"2026-05-04 21:42:26",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("25","Nu Baliwag","Carloooo","melesa6910@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","nu-baliwag","uploads/tenants/proof_1777966649_3316.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777966649_8060.jpg",NULL,"2026-05-05 00:37:55",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("26","MotoHub","Joen Dave","hefavo5916@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","motohub","",NULL,NULL,NULL,"","",NULL,"2026-05-05 02:14:30",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("27","olan","olan","jepig14672@lohinja.com",NULL,"B.S. Aquino Ave","ACTIVE","olan","",NULL,NULL,NULL,"","",NULL,"2026-05-05 02:52:43",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("28","tenant89","Harold John","pofip88829@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","tenant89","",NULL,NULL,NULL,"","",NULL,"2026-05-05 03:51:49",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("29","tenant99","hi","femiw51832@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","tenant99","uploads/tenants/proof_1777978425_4132.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777978425_9920.jpg",NULL,"2026-05-05 03:54:00",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);
INSERT INTO tenants VALUES("30","baliwag Auto Hub","Bryan Vendevil","bryanigga@gmail.com",NULL,"Baliwag City Bulacan","ACTIVE","baliwag-auto-hub","","0000-00-00","uploads/tenants/dti_1780489661_1937.jpg","2028-11-20","","","0000-00-00","2026-06-03 05:28:11",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1",NULL,NULL);


CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `profile_pic` varchar(255) DEFAULT NULL,
  `email` varchar(120) NOT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `id_type` varchar(50) DEFAULT NULL,
  `id_file` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `avatar_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_users_role_id` (`role_id`),
  KEY `fk_users_tenant_id` (`tenant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=52 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO users VALUES("1","0","1","Super Admin",NULL,"superadmin",NULL,NULL,NULL,NULL,"$2y$10$42SssbVQijKm5F0M.rscj.qmycU4ziyr3MEYMFDbF.wi2pwnZoEfq",NULL,"ACTIVE","2026-03-14 03:33:30","uploads/avatar_admin_1_1779794623.jpg");
INSERT INTO users VALUES("2","1","2","Jb Jalasco","uploads/profiles/profile_2_1785482630.png","jbjalasco05@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$p.ebLbYK1beTZMpvptyXXuCKbnj.cbhjk3xFfdmgelyCck8Nnbv0u",NULL,"ACTIVE","2026-03-14 23:35:39",NULL);
INSERT INTO users VALUES("3","2","2","Carlo Hernal","uploads/profiles/profile_3_1778938332.jpg","josephhernal48@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$PbV5pV4Ec.E.Hy.UCQE2YuEsr8IxO/EH/BZRb3d.oeXlvTi9SGKX.",NULL,"ACTIVE","2026-03-16 04:39:06",NULL);
INSERT INTO users VALUES("4","3","2","Jerome",NULL,"hsuanfangs12@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$1.7otoj/ZOGIzZ.KFQnn3.uYOobVBUtHLbKZgT5tsHbPs2y9Hu4iO",NULL,"ACTIVE","2026-03-16 07:09:14",NULL);
INSERT INTO users VALUES("5","1","5","Zhem Santos",NULL,"zhempogi@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$YidUSIoVHZ0tQuBlFbzwGuBrNWliZHw.6Zga5rufv4q/D0MR/u2dC",NULL,"ACTIVE","2026-03-16 07:11:58",NULL);
INSERT INTO users VALUES("6","2","5","Josh Olan",NULL,"olan@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$PkTyAz4UhfhLzUB0Zkxl4OscCPQoYoUQlrLD3I5JhGeHOQ1vGKeKG",NULL,"ACTIVE","2026-03-16 07:31:05",NULL);
INSERT INTO users VALUES("7","2","4","Brent Campos","uploads/profiles/profile_7_1777898070.png","brent@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$Bj6vu/cXliYJHDMVHFhN1uXf5m.wCPnWV6wTzrZQw4UHlmK.58hhG",NULL,"ACTIVE","2026-03-16 07:32:58",NULL);
INSERT INTO users VALUES("8","1","3","Jerald Lopez",NULL,"lad@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$sF4z.WWVdly.qxk.lwnfEuvI8r2RjSE9rnaxAR2c5SH1q.t.MupDy",NULL,"ACTIVE","2026-03-16 07:35:30",NULL);
INSERT INTO users VALUES("9","4","2","Justine Berte",NULL,"justineberte920@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$CsANnlR4CxpMLIk3Rz8frOn2eVJwDsyNTUm3LeOB8dC09pQ5Kv2P2",NULL,"ACTIVE","2026-03-16 08:17:05",NULL);
INSERT INTO users VALUES("10","4","5","Jerome Alcantara",NULL,"jerome@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$.wyCh0Aj11KLsuW.Gl/zkOyKyQbV00xZiKhgWPmSuksm5YOAEAl3m",NULL,"ACTIVE","2026-03-16 08:19:39",NULL);
INSERT INTO users VALUES("11","4","3","Joen Dave",NULL,"joen@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$5OHrwxZyHvxVUQcMVO8B1eSBQqb3AoYztPPAh.i84iMjj3Vtea2zC",NULL,"ACTIVE","2026-03-16 08:24:12",NULL);
INSERT INTO users VALUES("12","4","3","Argem Tiangco",NULL,"gem@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$VQTjmWrt877TrAPlC9zzN.poUBmt9UeX83qKjAMQqziUSW5ZN/4B6",NULL,"ACTIVE","2026-03-16 09:04:10",NULL);
INSERT INTO users VALUES("13","2","3","Carl Matthew",NULL,"carl@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$Htf2C8M2SJYBEutIaFYqQ.nhLVGRCBnyx7Y1oW40.o2tqLLyuymHO",NULL,"ACTIVE","2026-03-16 10:11:34",NULL);
INSERT INTO users VALUES("14","5","2","cj",NULL,"nevernagingsayo@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$r91h/Q9G61icINKPsDLF8uN0Q8j66JysbvBJGzS5bfvyrYH2iSl9u",NULL,"ACTIVE","2026-03-17 00:37:21",NULL);
INSERT INTO users VALUES("15","6","2","keane",NULL,"carlohernal69@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$daZk8xCJo5F1wRTiMNZ0s.Yf3esr2mQB.JJf3XgudBRy4ApNpW8Me",NULL,"ACTIVE","2026-03-17 01:55:45",NULL);
INSERT INTO users VALUES("16","7","2","Piere  Kups",NULL,"bejoyiy550@pazard.com",NULL,NULL,NULL,NULL,"$2y$10$jBF2k7a/WTTF3W5UNR.Mw.13Kc5TzQKclIdRz7EpQBzNijHW.yK4u",NULL,"ACTIVE","2026-03-23 11:01:22",NULL);
INSERT INTO users VALUES("17","8","2","Argem Tiangco",NULL,"citokol122@paylaar.com",NULL,NULL,NULL,NULL,"$2y$10$0Km3AHkXFSKMhq7bjEPqsOS/q7tXq6iD4fncr6kp4XQ.rGItP78wa",NULL,"ACTIVE","2026-03-23 11:27:59",NULL);
INSERT INTO users VALUES("18","9","2","Harvey The Man",NULL,"jopiroh563@paylaar.com",NULL,NULL,NULL,NULL,"$2y$10$63HbZCwKZyR1WGVrjYSpfOZj3d58zROsvpT3YJkkHoiNTiCNZ5a9O",NULL,"ACTIVE","2026-03-23 12:05:06",NULL);
INSERT INTO users VALUES("19","10","2","Carlo",NULL,"jiwasah528@pazard.com",NULL,NULL,NULL,NULL,"$2y$10$sCN0iFoVSfHPy5Yf46ZI4euBldlWhmJKw.rjMaKseZ1TD2blz9eoe",NULL,"ACTIVE","2026-03-24 00:44:57",NULL);
INSERT INTO users VALUES("20","11","2","olan",NULL,"nawodon238@pazard.com",NULL,NULL,NULL,NULL,"$2y$10$HZWfhx/.5wSKkyb2hgI5xOXi1UFMa1JT6gBpt3yfkqfqbrq5Bdtwm",NULL,"ACTIVE","2026-03-24 00:49:30",NULL);
INSERT INTO users VALUES("21","12","2","kyle jio",NULL,"bowax31375@paylaar.com",NULL,NULL,NULL,NULL,"$2y$10$nXaMRF90mDGlXksi2R9S7uBQTGgCXaDFDz/OwGmguDd5kwLyddf8m",NULL,"ACTIVE","2026-03-24 01:10:59",NULL);
INSERT INTO users VALUES("22","13","2","jb",NULL,"teditof189@pazard.com",NULL,NULL,NULL,NULL,"$2y$10$rj1.QZRHKA27i9TXUxA6U.kQPP4i0MDuio7wQKswzmJZAMrbvtYMu",NULL,"ACTIVE","2026-03-24 01:47:54",NULL);
INSERT INTO users VALUES("23","1","4","Rhianne Angeles",NULL,"rhianne@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$.J4PXdkLTTqNu8vc5Prlrer//ZDwLGUIxK2cWzuXFJsv5sFD8T5LS",NULL,"ACTIVE","2026-03-29 23:52:29",NULL);
INSERT INTO users VALUES("24","14","2","Justin Bieber",NULL,"penefol835@flownue.com",NULL,NULL,NULL,NULL,"$2y$10$K1o3nL7tZfw4/nw0MOk9G.sx7clmfE6qQuq4edplAZEGS0oo6Murm",NULL,"ACTIVE","2026-04-04 01:58:06",NULL);
INSERT INTO users VALUES("25","15","2","John Benedict Jalasco",NULL,"ropofay449@nazisat.com",NULL,NULL,NULL,NULL,"$2y$10$YjQVNqJvWfOwlYJL/sy5r.JFIQGvpaVUbjHfnZ.maMx4JnEyoUtWq",NULL,"ACTIVE","2026-04-06 10:38:23",NULL);
INSERT INTO users VALUES("26","16","2","haha",NULL,"noyibev463@lealking.com",NULL,NULL,NULL,NULL,"$2y$10$F0kPjhM.2XOv7ooQAVCm/eP.EmDyTFbSFJG8C7aqugkhsdVo6aU3K",NULL,"ACTIVE","2026-04-06 16:12:50",NULL);
INSERT INTO users VALUES("27","17","2","Hershey  Puppy",NULL,"haway22061@kynninc.com",NULL,NULL,NULL,NULL,"$2y$10$c6tgPGG//6A4vD.Ja5IXDOeVm.v41eFJuA4PGR/z4LozozKByfkqS",NULL,"ACTIVE","2026-05-02 04:22:31",NULL);
INSERT INTO users VALUES("28","18","2","haahha",NULL,"dokogen672@lohinja.com",NULL,NULL,NULL,NULL,"$2y$10$WWUo3cxCd3daYeBQy4iobeHAud7R5B3xv4Oe5GifZF/9XXreq6wMK",NULL,"ACTIVE","2026-05-02 04:31:16",NULL);
INSERT INTO users VALUES("29","19","2","fewfwe",NULL,"jivega1241@lohinja.com",NULL,NULL,NULL,NULL,"$2y$10$5ADCrjmpL0uj2wQJIkT.5ujeZw1IWkr2IMtooWY/lSoUX5p4T0nai",NULL,"ACTIVE","2026-05-02 04:35:12",NULL);
INSERT INTO users VALUES("30","20","2","hihi",NULL,"figiva7427@kynninc.com",NULL,NULL,NULL,NULL,"$2y$10$QpI61b44Oa68vKutT2J8MubbCu5t3X3lQI2qLvBaBHU8AxMSCdYCO",NULL,"","2026-05-02 04:43:29",NULL);
INSERT INTO users VALUES("31","21","2","justin bieber",NULL,"bayoc75613@lohinja.com",NULL,NULL,NULL,NULL,"$2y$10$f33I7YHHKlkx.TNT.gevWOD2u3r4A/ZL9OLl78yY7zgxU9xhCCqMW",NULL,"ACTIVE","2026-05-02 04:50:51",NULL);
INSERT INTO users VALUES("32","1","4","Hershey",NULL,"haha@gmail.com","09205701379","B.S. Aquino Ave","PhilHealth","uploads/staff_ids/id_1777784462_69f6d68ee8bf7.jpg","$2y$10$kklfjsVZVwGNCMTFKLA2me0dzIfSC7dnl80xHzVbJtJ0Kfcl2CE9S",NULL,"ACTIVE","2026-05-02 22:01:03",NULL);
INSERT INTO users VALUES("33","2","5","carlo gago",NULL,"nge@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$VVsz4qi8O9c6VpEhVIEqHOXjo468Ow.V086zRSAWTtsLlHXN0rmF.",NULL,"INACTIVE","2026-05-03 01:23:34",NULL);
INSERT INTO users VALUES("34","22","2","Harold John","uploads/profiles/profile_34_1777930989.png","xiyoki3096@kynninc.com",NULL,NULL,NULL,NULL,"$2y$10$PSA2bJC6Wh25aIosoFJm2ev.5N/Gkf4LEZuKjuIfVucmIAZzEmiJS",NULL,"ACTIVE","2026-05-04 14:36:03",NULL);
INSERT INTO users VALUES("37","0","1","jb",NULL,"admin2",NULL,NULL,NULL,NULL,"$2y$10$5swpEqSYfO7.8Jh3P0m1XOmsIRqQDCaXQO1XtHKYhSF8U1DowLg9S",NULL,"ACTIVE","2026-05-04 18:52:34",NULL);
INSERT INTO users VALUES("38","0","1","aso",NULL,"admin3",NULL,NULL,NULL,NULL,"$2y$10$KBA3/6PDpTqnepg.GKMhsOQHFZE7/HQz1KqEGuCHIijCZyn9ggf4K",NULL,"ACTIVE","2026-05-04 18:59:42",NULL);
INSERT INTO users VALUES("39","0","1","hi",NULL,"admin4",NULL,NULL,NULL,NULL,"$2y$10$SQbqUW2aS8MCLZz7lA.7D.ym.JNkDCeOp6FfFBAglVAuIG8oJ/.bG",NULL,"ACTIVE","2026-05-04 19:01:39",NULL);
INSERT INTO users VALUES("40","0","1","hii",NULL,"admin5",NULL,NULL,NULL,NULL,"$2y$10$42SssbVQijKm5F0M.rscj.qmycU4ziyr3MEYMFDbF.wi2pwnZoEfq",NULL,"ACTIVE","2026-05-04 19:02:01",NULL);
INSERT INTO users VALUES("41","23","2","Jobert",NULL,"bedahec955@lohinja.com",NULL,NULL,NULL,NULL,"$2y$10$OttXTkgd7uFtfBa7pzoLxe0MtdQYlmYq20qusHQxaQDJaNyhQcsIK",NULL,"","2026-05-04 21:37:08",NULL);
INSERT INTO users VALUES("42","24","2","olan",NULL,"nowoga9985@lohinja.com",NULL,NULL,NULL,NULL,"$2y$10$cZpGNLlJb6Q3RAmZGNjYvuvaV5SPzpSAOQNNP7uZ28OM6hLQKvwXS",NULL,"ACTIVE","2026-05-04 21:42:26",NULL);
INSERT INTO users VALUES("43","24","5","Olan",NULL,"viwefey814@lohinja.com","09205701379","B.S. Aquino Ave","NationalID","uploads/staff_ids/id_1777957143_69f97917aa09b.jpg","$2y$10$eq7QjryEM.wJXp0tUaZmTevgztuBnzwKCrHJJkGHX44n5ScRv6ZiS",NULL,"ACTIVE","2026-05-04 21:59:04",NULL);
INSERT INTO users VALUES("44","2","5","Matthew",NULL,"matthew@gmail.com","09205701379","B.S. Aquino Ave","SSS","uploads/staff_ids/id_1777960905_69f987c9bc0f5.jpg","$2y$10$UFmKYilGrRSSQ/VunXK9O.7sWgdSeoc09JeDcON9lUN7eoHHoFvOi",NULL,"ACTIVE","2026-05-04 23:01:45",NULL);
INSERT INTO users VALUES("45","25","2","Carloooo",NULL,"melesa6910@kynninc.com",NULL,NULL,NULL,NULL,"$2y$10$X8KpBaFs32ewz.QXAyi0CeLzoZvGhyeVXicKaBOyzOXMLM.g0qA9O",NULL,"ACTIVE","2026-05-05 00:37:55",NULL);
INSERT INTO users VALUES("47","26","2","Joen Dave",NULL,"hefavo5916@kynninc.com",NULL,NULL,NULL,NULL,"$2y$10$UHnjVBFh/siPe8AXhsA7UOv.cB9x9fjOe4nlYBZC8y3hGv0tphEo2",NULL,"ACTIVE","2026-05-05 02:14:30",NULL);
INSERT INTO users VALUES("48","27","2","olan",NULL,"jepig14672@lohinja.com",NULL,NULL,NULL,NULL,"$2y$10$fWYFCVBmMxKWLYco2Qf0JeT5BUMhshQUq3q1F7HddozdKlzfU2geO",NULL,"ACTIVE","2026-05-05 02:52:43",NULL);
INSERT INTO users VALUES("49","28","2","Harold John",NULL,"pofip88829@kynninc.com",NULL,NULL,NULL,NULL,"$2y$10$WAOhV.ZGjc.RN4LO1ItyAe3SCwdSDJgWtr6y3InVkjwkqAVz2ZnAO",NULL,"ACTIVE","2026-05-05 03:51:49",NULL);
INSERT INTO users VALUES("50","29","2","hi",NULL,"femiw51832@kynninc.com",NULL,NULL,NULL,NULL,"$2y$10$6CRwjVNBGxm9UK3zDy6eaeor9Y8zPtyMXe1jr4fJbE95fXhVC6cI6",NULL,"ACTIVE","2026-05-05 03:54:00",NULL);
INSERT INTO users VALUES("51","30","2","Jose Manalo",NULL,"hernaljc25@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$J/d37W3mKSNCAaJ.THdZ0u30n.jGL5Gt5ccD4pOYBZgY1ccjVrVuS",NULL,"ACTIVE","2026-06-03 05:28:11",NULL);


CREATE TABLE `vehicles` (
  `vehicle_id` int(11) NOT NULL AUTO_INCREMENT,
  `tenant_id` int(11) NOT NULL,
  `plate_no` varchar(50) DEFAULT NULL,
  `make` varchar(50) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `plate_number` varchar(50) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `year_model` int(11) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT 'ACTIVE',
  PRIMARY KEY (`vehicle_id`),
  KEY `fk_vehicles_customer_id` (`customer_id`),
  KEY `fk_vehicles_tenant_id` (`tenant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=38 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO vehicles VALUES("1","1","ABE9215","Volkswagen","1",NULL,NULL,"Polo","2015",NULL,"2026-03-30 08:02:16","ACTIVE");
INSERT INTO vehicles VALUES("2","1","POGI123","Toyota","1",NULL,NULL,"Vios","2012",NULL,"2026-03-30 08:14:37","ACTIVE");
INSERT INTO vehicles VALUES("3","1","HIHI123","Honda","2",NULL,NULL,"Civic FD","2006",NULL,"2026-03-30 08:21:15","ACTIVE");
INSERT INTO vehicles VALUES("4","6","CAP 1705","Mitshubishi","13",NULL,NULL,"Mirage","2018",NULL,"2026-03-30 08:44:00","ACTIVE");
INSERT INTO vehicles VALUES("5","1","HIHI456","Honda","1",NULL,NULL,"City","2021",NULL,"2026-03-30 10:16:13","ACTIVE");
INSERT INTO vehicles VALUES("6","1","HAHA123","Toyota","4",NULL,NULL,"Revo","2001",NULL,"2026-03-30 10:41:33","ACTIVE");
INSERT INTO vehicles VALUES("7","1","OK123","toyots","6",NULL,NULL,"vios","2021",NULL,"2026-03-30 10:46:51","ACTIVE");
INSERT INTO vehicles VALUES("8","6","GAW 1439","Ford","13",NULL,NULL,"Raptor","2022",NULL,"2026-03-30 10:59:31","ACTIVE");
INSERT INTO vehicles VALUES("9","6","ADC 2143","Tesla","13",NULL,NULL,"Tesla","2024",NULL,"2026-04-05 23:30:47","ACTIVE");
INSERT INTO vehicles VALUES("10","1","ABC123","Honda","24",NULL,NULL,"Civic FD","2006",NULL,"2026-04-06 13:45:38","ACTIVE");
INSERT INTO vehicles VALUES("11","1","EFG456","Ford","24",NULL,NULL,"Raptor","2015",NULL,"2026-04-06 13:48:09","ACTIVE");
INSERT INTO vehicles VALUES("12","1","ABE9215","Volkswagen","26",NULL,NULL,"Polo","2015",NULL,"2026-04-06 14:48:55","ACTIVE");
INSERT INTO vehicles VALUES("14","2","ABE9215","Volkswagen","27",NULL,NULL,"Polo","2015",NULL,"2026-04-06 15:35:22","ACTIVE");
INSERT INTO vehicles VALUES("15","16","ABC123","volkswagen","28",NULL,NULL,"polo","2015",NULL,"2026-04-06 16:15:19","ACTIVE");
INSERT INTO vehicles VALUES("16","1","ZRJ293","Toyota","3",NULL,NULL,"Vios","2012",NULL,"2026-04-06 16:46:21","ACTIVE");
INSERT INTO vehicles VALUES("17","1","NAM995","Honda","29",NULL,NULL,"City","2014",NULL,"2026-04-06 17:42:37","ACTIVE");
INSERT INTO vehicles VALUES("18","2","NIH1323","toyota","7",NULL,NULL,"coralla","1999",NULL,"2026-04-06 18:58:55","ACTIVE");
INSERT INTO vehicles VALUES("19","4","HIH3232","FORD","8",NULL,NULL,"RANGER","2022",NULL,"2026-04-06 19:25:45","ACTIVE");
INSERT INTO vehicles VALUES("20","4","HHH2343","FORD","8",NULL,NULL,"RAPTOR","2022",NULL,"2026-04-06 19:41:34","ACTIVE");
INSERT INTO vehicles VALUES("21","2","ABC123","ford","30",NULL,NULL,"fiesta","2006",NULL,"2026-04-06 21:50:49","ACTIVE");
INSERT INTO vehicles VALUES("35","2","Abe9215","toyota","42",NULL,NULL,"supra","2022",NULL,"2026-06-03 03:27:21","ACTIVE");
INSERT INTO vehicles VALUES("36","2","AYOS 2014","Toyota","7",NULL,NULL,"Vios","2023",NULL,"2026-06-03 08:17:28","ACTIVE");
INSERT INTO vehicles VALUES("37","2","KAO 0272","Toyota","44",NULL,NULL,"Vios","2016",NULL,"2026-06-03 09:34:51","ACTIVE");

SET FOREIGN_KEY_CHECKS=1;