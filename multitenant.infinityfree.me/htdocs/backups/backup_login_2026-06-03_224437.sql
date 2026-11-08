-- AutoFix Hub Database Backup (AUTO_LOGIN)
-- Generated: 2026-06-03 22:44:37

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
) ENGINE=MyISAM AUTO_INCREMENT=71 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
) ENGINE=MyISAM AUTO_INCREMENT=1230 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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


CREATE TABLE `backups` (
  `backup_id` int(11) NOT NULL AUTO_INCREMENT,
  `filename` varchar(255) NOT NULL,
  `file_size` bigint(20) DEFAULT 0,
  `status` enum('SUCCESS','FAILED') DEFAULT 'SUCCESS',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`backup_id`)
) ENGINE=MyISAM AUTO_INCREMENT=45 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
) ENGINE=MyISAM AUTO_INCREMENT=44 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO customers VALUES("1","1","Rhianne Angeles","jbjalasco56@gmail.com","09205701379","$2y$10$ExpReuyG014aAs5U7ITrfuzVp1lwL67MXqQX0GDcDc6Ez81akMflS","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("2","1","John Benedict Jalasco","jbjalasco5@gmail.com","09205701379","$2y$10$tS/d0XWfQ7sz4TnXDf42GexCZd1nDpkOf/cb3Yk9V7EE2dujBI.H2","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("3","1","Hershey","hersheydong05@gmail.com","09205701379","$2y$10$YEaWQTvQwD11v5ulOEpBO.oIuQgpjal5izbUsBzTYNxogoA/GNvZ.","ACTIVE",NULL,NULL,"2","0");
INSERT INTO customers VALUES("4","1","Kahit Ano","jbjalasco05@gmail.com","09205701379","$2y$10$4WcFj21FwnHDDMGvvwC.lOCbIsWOdaTie6Zpgops3dEWNxX1fTKXS","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("5","1","Carlo Pogi","josephhernal48@gmail.com","09205701379","$2y$10$ScQgDpWsV8bgxPt0t89jK.xBpftDmWLjuB5rY3IOhH5p211eCARdS","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("6","1","Harvey The Man","arguillesharvey29@gmail.com","09205701379","$2y$10$SS6jMDDWuvRT3Q96wZPwk.uAx5edrPxy1CbajrKMhvT01JAZfp60u","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("7","2","Kyle Jio Bagon","kylejiobagon@gmail.com","09205701379","$2y$10$kAp88GLBbW3Jy/Esv0t0W.492qMM.J38a3KJNimm2J1gIqbX/A2Em","ACTIVE",NULL,NULL,"20","0");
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
INSERT INTO customers VALUES("42","2","ge","sexad65363@dosbee.com","09205701379","$2y$10$srg3UBE5ddU1WTJLhEMyReCZhLFCZfzmfg/IbNLuhH3Dtcz.FSwGu","ACTIVE",NULL,NULL,"0","0");
INSERT INTO customers VALUES("43","2","jose rizal","vasagi9519@fanchatu.com","09205701379","$2y$10$Pb2x0WdHEy5jgl55Z7TiW.m1j7JqEWrppE.60NC4CgXIEKAa8JmIy","ACTIVE",NULL,NULL,"0","0");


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

INSERT INTO inventory VALUES("1","2","01","Ceramic Brake Pads","Brembo","4","1081.00","IN_STOCK","2026-05-03 02:00:46","0.00","0.00","3","0.00","0.00");
INSERT INTO inventory VALUES("2","2","02","Europa Horn","Bosch","10","4000.00","IN_STOCK","2026-05-03 02:50:32","0.00","0.00","5","0.00","0.00");
INSERT INTO inventory VALUES("3","22","01","Brake Pads","Brembo","20","800.00","IN_STOCK","2026-05-04 14:40:55","0.00","0.00","5","0.00","0.00");
INSERT INTO inventory VALUES("4","2","03","Original","Shock Absorber","14","5000.00","IN_STOCK","2026-05-26 03:38:01","0.00","0.00","5","4500.00","6000.00");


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
) ENGINE=MyISAM AUTO_INCREMENT=24 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO payments VALUES("1","2","0","DOWNPAYMENT","3500.00",NULL,"CASH",NULL,"SUCCESS","2026-03-28 23:33:56","7",NULL,NULL,NULL,"123456789","COMPLETED","2026-04-06 15:45:02",NULL);
INSERT INTO payments VALUES("2","2","0","DOWNPAYMENT","5000.00",NULL,"CASH",NULL,"SUCCESS","2026-03-28 23:35:21","7",NULL,NULL,NULL,"123456","COMPLETED","2026-04-06 15:45:02",NULL);
INSERT INTO payments VALUES("4","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 15:56:51","27",NULL,"8",NULL,NULL,"SUCCESS","2026-04-06 15:56:51",NULL);
INSERT INTO payments VALUES("6","1","0","DOWNPAYMENT","1300.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 16:56:19","3",NULL,"25",NULL,NULL,"SUCCESS","2026-04-06 16:56:19",NULL);
INSERT INTO payments VALUES("7","1","0","FULL_PAYMENT","5200.00",NULL,"CARD",NULL,"SUCCESS","2026-04-06 17:35:07","3",NULL,NULL,"11",NULL,"SUCCESS","2026-04-06 17:35:07",NULL);
INSERT INTO payments VALUES("8","2","0","FULL_PAYMENT","350.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 18:56:56","7",NULL,NULL,"26",NULL,"SUCCESS","2026-04-06 18:56:56",NULL);
INSERT INTO payments VALUES("9","2","0","FULL_PAYMENT","350.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 19:00:58","7",NULL,NULL,"27",NULL,"SUCCESS","2026-04-06 19:00:58",NULL);
INSERT INTO payments VALUES("10","2","0","DOWNPAYMENT","400.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 21:06:49","7",NULL,"28",NULL,NULL,"SUCCESS","2026-04-06 21:06:49",NULL);
INSERT INTO payments VALUES("11","2","0","DOWNPAYMENT","1300.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 21:57:58","30",NULL,NULL,NULL,NULL,"PENDING","2026-04-06 21:57:58","PAY-69D48ED624DEF");
INSERT INTO payments VALUES("12","2","0","DOWNPAYMENT","920.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 22:46:03","30",NULL,"29",NULL,NULL,"SUCCESS","2026-04-06 22:46:03",NULL);
INSERT INTO payments VALUES("13","2","0","FULL_PAYMENT","3680.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-06 23:02:30","30",NULL,NULL,"15",NULL,"SUCCESS","2026-04-06 23:02:30",NULL);
INSERT INTO payments VALUES("15","2","0","FULL_PAYMENT","0.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-29 22:11:08","7",NULL,NULL,"31",NULL,"SUCCESS","2026-04-29 22:11:08",NULL);
INSERT INTO payments VALUES("16","2","0","DOWNPAYMENT","140.00",NULL,"GCASH",NULL,"SUCCESS","2026-04-29 22:42:41","7",NULL,"32",NULL,NULL,"SUCCESS","2026-04-29 22:42:41",NULL);
INSERT INTO payments VALUES("17","2","0","DOWNPAYMENT","120.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-02 10:42:39","7",NULL,"33",NULL,NULL,"SUCCESS","2026-05-02 10:42:39",NULL);
INSERT INTO payments VALUES("18","2","0","DOWNPAYMENT","520.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-02 22:05:18","7",NULL,"34",NULL,NULL,"SUCCESS","2026-05-02 22:05:18",NULL);
INSERT INTO payments VALUES("21","4","0","DOWNPAYMENT","100.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-02 23:09:20","8",NULL,"35",NULL,NULL,"SUCCESS","2026-05-02 23:09:20",NULL);
INSERT INTO payments VALUES("23","2","0","DOWNPAYMENT","120.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-03 01:25:25","7",NULL,NULL,NULL,NULL,"SUCCESS","2026-05-03 01:25:25",NULL);
INSERT INTO payments VALUES("24","2","0","DOWNPAYMENT","800.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-03 01:32:28","7",NULL,"37",NULL,NULL,"PENDING_VERIFICATION","2026-05-03 01:32:28",NULL);
INSERT INTO payments VALUES("25","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-03 02:24:16","7",NULL,"38",NULL,NULL,"PENDING_VERIFICATION","2026-05-03 02:24:16",NULL);
INSERT INTO payments VALUES("26","2","0","DOWNPAYMENT","3000.00",NULL,"CASH",NULL,"SUCCESS","2026-05-03 06:26:58",NULL,"Robert",NULL,NULL,"","COMPLETED","2026-05-03 06:26:58",NULL);
INSERT INTO payments VALUES("27","2","0","DOWNPAYMENT","8000.00",NULL,"CASH",NULL,"SUCCESS","2026-05-03 06:33:50",NULL,"Junjun",NULL,NULL,"","COMPLETED","2026-05-03 06:33:50",NULL);
INSERT INTO payments VALUES("28","2","0","DOWNPAYMENT","10662.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:10:30","30",NULL,NULL,"31","","COMPLETED","2026-05-04 12:10:30",NULL);
INSERT INTO payments VALUES("29","2","0","DOWNPAYMENT","6281.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:12:38",NULL,"Zhem Kalaban",NULL,"29","","COMPLETED","2026-05-04 12:12:38",NULL);
INSERT INTO payments VALUES("30","2","0","DOWNPAYMENT","8500.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:16:44","7",NULL,NULL,"27","","COMPLETED","2026-05-04 12:16:44",NULL);
INSERT INTO payments VALUES("31","2","0","DOWNPAYMENT","9981.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:19:08","7",NULL,NULL,"23","","COMPLETED","2026-05-04 12:19:08",NULL);
INSERT INTO payments VALUES("33","2","0","DOWNPAYMENT","4500.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:22:42","30",NULL,NULL,"15","","COMPLETED","2026-05-04 12:22:42",NULL);
INSERT INTO payments VALUES("34","2","0","DOWNPAYMENT","9350.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:23:06","27",NULL,NULL,"8","","COMPLETED","2026-05-04 12:23:06",NULL);
INSERT INTO payments VALUES("36","2","0","DOWNPAYMENT","5350.00",NULL,"CASH",NULL,"SUCCESS","2026-05-04 12:35:26","7",NULL,NULL,"13","","COMPLETED","2026-05-04 12:35:26",NULL);
INSERT INTO payments VALUES("39","2","0","DOWNPAYMENT","9581.00",NULL,"",NULL,"SUCCESS","2026-05-04 19:23:08","7",NULL,NULL,"33","","COMPLETED","2026-05-04 19:23:08",NULL);
INSERT INTO payments VALUES("40","2","0","BALANCE","2500.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-04 22:56:50","7",NULL,"45",NULL,NULL,"SUCCESS","2026-05-04 22:56:50",NULL);
INSERT INTO payments VALUES("41","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 00:22:10","7",NULL,"46",NULL,NULL,"SUCCESS","2026-05-05 00:22:10",NULL);
INSERT INTO payments VALUES("42","2","0","BALANCE","7080.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 00:25:30","7",NULL,"46",NULL,NULL,"SUCCESS","2026-05-05 00:25:30",NULL);
INSERT INTO payments VALUES("43","2","0","DOWNPAYMENT","9081.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 01:20:34",NULL,"hihi",NULL,NULL,"","COMPLETED","2026-05-05 01:20:34",NULL);
INSERT INTO payments VALUES("44","4","0","DOWNPAYMENT","300.00",NULL,"GCASH",NULL,"SUCCESS","2026-05-05 03:58:03","8",NULL,"47",NULL,NULL,"SUCCESS","2026-05-05 03:58:03",NULL);
INSERT INTO payments VALUES("45","2","0","DOWNPAYMENT","26212.00",NULL,"CASH",NULL,"SUCCESS","2026-05-05 04:14:55","7",NULL,NULL,"37","","COMPLETED","2026-05-05 04:14:55",NULL);
INSERT INTO payments VALUES("46","2","0","DOWNPAYMENT","1681.00","2000.00","CASH",NULL,"SUCCESS","2026-05-29 07:33:43","30",NULL,NULL,"15","","COMPLETED","2026-05-29 07:33:43",NULL);
INSERT INTO payments VALUES("47","2","0","DOWNPAYMENT","70.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-02 10:02:21","7",NULL,"49",NULL,NULL,"SUCCESS","2026-06-02 10:02:21",NULL);
INSERT INTO payments VALUES("48","2","0","DOWNPAYMENT","500.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-02 10:03:03","7",NULL,"50",NULL,NULL,"SUCCESS","2026-06-02 10:03:03",NULL);
INSERT INTO payments VALUES("49","2","0","DOWNPAYMENT","5431.00","5500.00","CASH",NULL,"SUCCESS","2026-06-03 02:13:21","7",NULL,NULL,"38","","COMPLETED","2026-06-03 02:13:21",NULL);
INSERT INTO payments VALUES("50","2","0","FULL_PAYMENT","211.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 04:27:50","7",NULL,"51",NULL,NULL,"SUCCESS","2026-06-03 04:27:50",NULL);
INSERT INTO payments VALUES("51","2","0","","139.00",NULL,"",NULL,"SUCCESS","2026-06-03 04:27:50","7",NULL,"51",NULL,NULL,"SUCCESS","2026-06-03 04:27:50",NULL);
INSERT INTO payments VALUES("52","2","0","DOWNPAYMENT","2350.00","2300.00","CASH",NULL,"SUCCESS","2026-06-03 05:21:05","7",NULL,NULL,"43","","COMPLETED","2026-06-03 05:21:05",NULL);
INSERT INTO payments VALUES("53","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:26:36","42",NULL,"52",NULL,NULL,"SUCCESS","2026-06-03 06:26:36",NULL);
INSERT INTO payments VALUES("54","2","0","DOWNPAYMENT","1520.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:28:43","42",NULL,"53",NULL,NULL,"SUCCESS","2026-06-03 06:28:43",NULL);
INSERT INTO payments VALUES("55","2","0","BALANCE","8500.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:31:09","42",NULL,"52",NULL,NULL,"SUCCESS","2026-06-03 06:31:09",NULL);
INSERT INTO payments VALUES("56","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:40:12","42",NULL,"54",NULL,NULL,"SUCCESS","2026-06-03 06:40:12",NULL);
INSERT INTO payments VALUES("57","2","0","DOWNPAYMENT","1700.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:44:04","42",NULL,"55",NULL,NULL,"SUCCESS","2026-06-03 06:44:04",NULL);
INSERT INTO payments VALUES("58","2","0","DOWNPAYMENT","1400.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:48:01","42",NULL,"56",NULL,NULL,"SUCCESS","2026-06-03 06:48:01",NULL);
INSERT INTO payments VALUES("59","2","0","DOWNPAYMENT","1540.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:56:30","42",NULL,"57",NULL,NULL,"SUCCESS","2026-06-03 06:56:30",NULL);
INSERT INTO payments VALUES("60","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 06:58:16","42",NULL,"58",NULL,NULL,"SUCCESS","2026-06-03 06:58:16",NULL);
INSERT INTO payments VALUES("61","2","0","DOWNPAYMENT","1580.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:03:29","42",NULL,"59",NULL,NULL,"SUCCESS","2026-06-03 07:03:29",NULL);
INSERT INTO payments VALUES("62","2","0","DOWNPAYMENT","1770.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:05:37","42",NULL,"63",NULL,NULL,"SUCCESS","2026-06-03 07:05:37",NULL);
INSERT INTO payments VALUES("63","2","0","DOWNPAYMENT","1560.00",NULL,"GCASH",NULL,"SUCCESS","2026-06-03 07:15:16","42",NULL,"67",NULL,NULL,"SUCCESS","2026-06-03 07:15:16",NULL);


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
  PRIMARY KEY (`job_id`),
  KEY `service_id` (`service_id`),
  KEY `fk_repair_jobs_tenant_id` (`tenant_id`),
  KEY `fk_repair_jobs_customer_id` (`customer_id`),
  KEY `fk_repair_jobs_vehicle_id` (`vehicle_id`),
  KEY `fk_repair_jobs_mechanic_id` (`mechanic_id`),
  KEY `fk_repair_jobs_bay_id` (`bay_id`)
) ENGINE=MyISAM AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO repair_jobs VALUES("3","1","4","6","1","5","1","1","COMPLETED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-03-30 10:42:34","2026-05-04 11:20:53",NULL,"2026-04-07 08:10:18","",NULL,NULL);
INSERT INTO repair_jobs VALUES("4","1","6","7","1","8",NULL,NULL,"CANCELLED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-03-30 11:18:01","2026-06-01 07:33:10","2026-06-01 07:28:44",NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("5","1","6","7","2","17",NULL,NULL,"CANCELLED","6500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-06 14:42:55","2026-06-01 07:28:09","2026-06-01 07:26:53",NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("8","2","27","14","9","22","3","2","SETTLED","350.00","PAID",NULL,NULL,NULL,NULL,"2026-04-06 15:36:06","2026-05-04 12:23:07","2026-04-07 06:47:52","2026-04-07 06:50:13","",NULL,NULL);
INSERT INTO repair_jobs VALUES("10","2","27","14","9","24",NULL,NULL,"CANCELLED","350.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-06 15:59:36","2026-06-03 06:42:07",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("11","1","3","16","1","25","1","1","COMPLETED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-06 16:56:18","2026-05-04 11:20:53","2026-04-07 08:10:49","2026-04-07 08:31:52","",NULL,NULL);
INSERT INTO repair_jobs VALUES("13","2","7","18","9","27","4","2","SETTLED","350.00","PAID",NULL,NULL,NULL,NULL,"2026-04-06 19:00:58","2026-05-04 12:35:27","2026-04-07 10:36:00","2026-04-07 11:28:39","",NULL,NULL);
INSERT INTO repair_jobs VALUES("15","2","30","21","20","29","4","2","SETTLED","1681.00","PAID",NULL,NULL,NULL,NULL,"2026-04-06 22:46:03","2026-05-29 07:33:43","2026-04-07 13:48:11","2026-05-05 06:35:05","Brake System",NULL,NULL);
INSERT INTO repair_jobs VALUES("19","2","7","18","22","32",NULL,NULL,"CANCELLED","700.00","UNPAID",NULL,NULL,NULL,NULL,"2026-04-29 22:42:41","2026-06-03 06:42:12",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("22","4","8","20","25","35",NULL,"3","PENDING","500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-02 23:09:20","2026-05-02 23:09:20",NULL,NULL,NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("23","2","7","18","19","37","3","8","SETTLED","9081.00","PAID",NULL,NULL,NULL,NULL,"2026-05-03 01:37:01","2026-05-04 12:19:09","2026-05-03 18:19:12","2026-05-03 19:37:03","",NULL,NULL);
INSERT INTO repair_jobs VALUES("26","2","7","18","19","37",NULL,NULL,"CANCELLED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-03 03:50:40","2026-06-03 06:42:16",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("27","2","7","18","20","36","3","8","SETTLED","500.00","PAID",NULL,NULL,NULL,NULL,"2026-05-03 03:51:21","2026-05-04 12:16:45","2026-05-03 19:38:00","2026-05-03 19:38:11","",NULL,NULL);
INSERT INTO repair_jobs VALUES("29","2",NULL,NULL,"18",NULL,"3","8","COMPLETED","3081.00","PAID",NULL,"Zhem Kalaban","ABE9215","Civic FD","2026-05-03 05:34:45","2026-05-04 15:40:35","2026-05-03 21:25:54","2026-05-05 06:40:35","",NULL,NULL);
INSERT INTO repair_jobs VALUES("31","2","30","21","20","29","26","2","SETTLED","5581.00","PAID",NULL,NULL,NULL,NULL,"2026-05-03 21:35:09","2026-05-04 12:10:30","2026-05-04 23:22:05","2026-05-05 02:15:46","Engine Fluid, Tire Pressure, Battery Level, Brake System, Headlights, Suspension",NULL,NULL);
INSERT INTO repair_jobs VALUES("33","2","7","18","18","28","26","2","SETTLED","9581.00","PAID",NULL,NULL,NULL,NULL,"2026-05-04 19:19:11","2026-05-04 19:23:08","2026-05-05 10:21:01","2026-05-05 10:22:17","Engine Fluid, Tire Pressure, Battery Level, Brake System, Headlights, Suspension",NULL,NULL);
INSERT INTO repair_jobs VALUES("34","2","7","31","14","45","4","8","COMPLETED","2500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-04 22:45:15","2026-05-04 22:59:56","2026-05-05 13:46:37","2026-05-05 13:59:56","",NULL,NULL);
INSERT INTO repair_jobs VALUES("35","2","7","31","9","46","27","8","COMPLETED","350.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-05 00:23:46","2026-05-05 00:35:53","2026-05-05 15:24:04","2026-05-05 15:25:12","",NULL,NULL);
INSERT INTO repair_jobs VALUES("36","2","7","18","19","43",NULL,NULL,"CANCELLED","6500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-05-05 04:08:34","2026-06-03 06:56:09","2026-05-28 08:05:41",NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("37","2","7","18","9","40","25","8","SETTLED","26212.00","PAID",NULL,NULL,NULL,NULL,"2026-05-05 04:09:15","2026-05-05 04:14:55","2026-05-05 19:13:43","2026-05-05 19:13:54","",NULL,NULL);
INSERT INTO repair_jobs VALUES("38","2","7","18","9","27","4","2","SETTLED","5431.00","PAID",NULL,NULL,NULL,NULL,"2026-05-17 19:51:26","2026-06-03 02:13:21","2026-05-29 06:35:02","2026-06-03 02:12:11","","data:image/png;base64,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",NULL);
INSERT INTO repair_jobs VALUES("39","1","1","2","3","1","1","1","COMPLETED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:29:43","2026-06-01 07:41:47","2026-06-01 07:31:37","2026-06-01 07:41:47","","data:image/png;base64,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",NULL);
INSERT INTO repair_jobs VALUES("40","1","1","5","1","14",NULL,NULL,"CANCELLED","1500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:33:24","2026-06-01 07:38:13","2026-06-01 07:33:42",NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("41","1","2","3","1","3","2","1","IN_PROGRESS","5500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:38:29","2026-06-03 06:56:09","2026-06-01 07:43:50",NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("42","1","4","6","1","5",NULL,NULL,"PENDING","4500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-01 07:44:04","2026-06-01 07:48:16",NULL,NULL,NULL,NULL,NULL);
INSERT INTO repair_jobs VALUES("43","2","7","18","9","51","4","12","SETTLED","2350.00","PAID",NULL,NULL,NULL,NULL,"2026-06-03 05:18:36","2026-06-03 05:21:05","2026-06-03 05:19:17","2026-06-03 05:19:35","","data:image/png;base64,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",NULL);
INSERT INTO repair_jobs VALUES("44","2","42","35","18","52","3","2","COMPLETED","2000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:27:57","2026-06-03 06:30:46",NULL,"2026-06-03 06:30:46","",NULL,NULL);
INSERT INTO repair_jobs VALUES("45","2","42","35","14","54",NULL,NULL,"CANCELLED","2500.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:40:40","2026-06-03 06:42:36",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("46","2","42","35","19","55",NULL,NULL,"CANCELLED","11800.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:44:23","2026-06-03 07:15:30",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("47","2","42","35","19","56",NULL,NULL,"CANCELLED","11900.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:48:34","2026-06-03 07:03:42",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("48","2","42","35","19","57",NULL,NULL,"CANCELLED","4000.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:56:51","2026-06-03 06:59:58",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("49","2","42","35","9","58",NULL,NULL,"CANCELLED","350.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 06:59:27","2026-06-03 07:02:39",NULL,NULL,"",NULL,NULL);
INSERT INTO repair_jobs VALUES("50","2","42","35","19","59",NULL,NULL,"CANCELLED","11900.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 07:03:58","2026-06-03 07:06:29",NULL,NULL,"","data:image/png;base64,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",NULL);
INSERT INTO repair_jobs VALUES("51","2","42","35","9","63","3","2","COMPLETED","8850.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 07:06:01","2026-06-03 07:38:01","2026-06-03 07:37:33","2026-06-03 07:38:01","","data:image/png;base64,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",NULL);
INSERT INTO repair_jobs VALUES("52","2","42","35","29","67","3","12","PENDING","11800.00","UNPAID",NULL,NULL,NULL,NULL,"2026-06-03 07:15:36","2026-06-03 07:15:37",NULL,NULL,NULL,NULL,NULL);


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
  PRIMARY KEY (`rp_id`),
  KEY `tenant_id` (`tenant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=79 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO repair_parts VALUES("10","2","29","1",NULL,"1","1081.00","1081.00","2026-05-03 06:25:40","APPROVED");
INSERT INTO repair_parts VALUES("14","2","31","1",NULL,"1","1081.00","1081.00","2026-05-04 08:19:11","APPROVED");
INSERT INTO repair_parts VALUES("16","2","31","2",NULL,"1","4000.00","4000.00","2026-05-04 11:15:29","APPROVED");
INSERT INTO repair_parts VALUES("17","2","20","2",NULL,"1","4000.00","4000.00","2026-05-04 12:22:23","APPROVED");
INSERT INTO repair_parts VALUES("18","2","7","1",NULL,"1","1081.00","1081.00","2026-05-04 12:36:38","APPROVED");
INSERT INTO repair_parts VALUES("22","2","30","1",NULL,"1","1081.00","1081.00","2026-05-04 13:08:13","APPROVED");
INSERT INTO repair_parts VALUES("23","2","30",NULL,"29","1","5000.00","5000.00","2026-05-04 13:08:16","APPROVED");
INSERT INTO repair_parts VALUES("24","2","30",NULL,"19","1","4000.00","4000.00","2026-05-04 13:13:53","APPROVED");
INSERT INTO repair_parts VALUES("25","2","30","2",NULL,"1","4000.00","4000.00","2026-05-04 13:17:55","APPROVED");
INSERT INTO repair_parts VALUES("26","2","15","1",NULL,"1","1081.00","1081.00","2026-05-04 15:26:18","APPROVED");
INSERT INTO repair_parts VALUES("27","2","33","1",NULL,"1","1081.00","1081.00","2026-05-04 19:20:54","APPROVED");
INSERT INTO repair_parts VALUES("28","2","33",NULL,"19","1","4000.00","4000.00","2026-05-04 19:20:58","APPROVED");
INSERT INTO repair_parts VALUES("29","2","33",NULL,"14","1","2500.00","2500.00","2026-05-04 19:22:14","APPROVED");
INSERT INTO repair_parts VALUES("30","2","37","1",NULL,"1","1081.00","1081.00","2026-05-05 04:09:34","APPROVED");
INSERT INTO repair_parts VALUES("31","2","37",NULL,"29","1","5200.00","5200.00","2026-05-05 04:09:44","APPROVED");
INSERT INTO repair_parts VALUES("32","2","37",NULL,"14","1","2500.00","2500.00","2026-05-05 04:09:48","APPROVED");
INSERT INTO repair_parts VALUES("33","2","37","2",NULL,"1","4000.00","4000.00","2026-05-05 04:09:58","APPROVED");
INSERT INTO repair_parts VALUES("34","2","37","2",NULL,"3","4000.00","12000.00","2026-05-05 04:10:05","APPROVED");
INSERT INTO repair_parts VALUES("35","2","37","1",NULL,"1","1081.00","1081.00","2026-05-05 04:14:55","APPROVED");
INSERT INTO repair_parts VALUES("43","2","38","4",NULL,"1","4000.00","4000.00","2026-05-29 02:33:30","APPROVED");
INSERT INTO repair_parts VALUES("49","1","5",NULL,"4","1","2500.00","2500.00","2026-06-01 07:26:38","APPROVED");
INSERT INTO repair_parts VALUES("55","2","43",NULL,"18","1","2000.00","2000.00","2026-06-03 05:19:01","APPROVED");
INSERT INTO repair_parts VALUES("53","1","42",NULL,"3","1","3000.00","3000.00","2026-06-01 07:48:16","APPROVED");
INSERT INTO repair_parts VALUES("52","1","39",NULL,"13","1","1000.00","1000.00","2026-06-01 07:41:35","APPROVED");
INSERT INTO repair_parts VALUES("54","2","38","1",NULL,"1","1081.00","1081.00","2026-06-03 01:18:06","APPROVED");
INSERT INTO repair_parts VALUES("56","2","36",NULL,"14","1","2500.00","2500.00","2026-06-03 06:56:09","APPROVED");
INSERT INTO repair_parts VALUES("57","1","41",NULL,"2","1","4000.00","4000.00","2026-06-03 06:56:09","APPROVED");
INSERT INTO repair_parts VALUES("58","2","47",NULL,"19","1","4000.00","4000.00","2026-06-03 07:03:42","APPROVED");
INSERT INTO repair_parts VALUES("59","2","47",NULL,"18","1","2000.00","2000.00","2026-06-03 07:03:42","APPROVED");
INSERT INTO repair_parts VALUES("60","2","47",NULL,"32","1","1000.00","1000.00","2026-06-03 07:03:42","APPROVED");
INSERT INTO repair_parts VALUES("61","2","47",NULL,"28","1","900.00","900.00","2026-06-03 07:03:42","APPROVED");
INSERT INTO repair_parts VALUES("62","2","50",NULL,"18","1","2000.00","2000.00","2026-06-03 07:03:58","APPROVED");
INSERT INTO repair_parts VALUES("63","2","50",NULL,"32","1","1000.00","1000.00","2026-06-03 07:03:58","APPROVED");
INSERT INTO repair_parts VALUES("64","2","50",NULL,"28","1","900.00","900.00","2026-06-03 07:03:58","APPROVED");
INSERT INTO repair_parts VALUES("65","2","50",NULL,"19","1","4000.00","4000.00","2026-06-03 07:03:58","APPROVED");
INSERT INTO repair_parts VALUES("66","2","51",NULL,"14","1","2500.00","2500.00","2026-06-03 07:06:01","APPROVED");
INSERT INTO repair_parts VALUES("67","2","51",NULL,"18","1","2000.00","2000.00","2026-06-03 07:06:01","APPROVED");
INSERT INTO repair_parts VALUES("68","2","51",NULL,"19","1","4000.00","4000.00","2026-06-03 07:06:01","APPROVED");
INSERT INTO repair_parts VALUES("71","2","46",NULL,"29","1","5200.00","5200.00","2026-06-03 07:15:30","APPROVED");
INSERT INTO repair_parts VALUES("72","2","46",NULL,"32","1","1000.00","1000.00","2026-06-03 07:15:30","APPROVED");
INSERT INTO repair_parts VALUES("73","2","46",NULL,"22","1","700.00","700.00","2026-06-03 07:15:30","APPROVED");
INSERT INTO repair_parts VALUES("74","2","46",NULL,"28","1","900.00","900.00","2026-06-03 07:15:30","APPROVED");
INSERT INTO repair_parts VALUES("75","2","52",NULL,"32","1","1000.00","1000.00","2026-06-03 07:15:36","APPROVED");
INSERT INTO repair_parts VALUES("76","2","52",NULL,"22","1","700.00","700.00","2026-06-03 07:15:36","APPROVED");
INSERT INTO repair_parts VALUES("77","2","52",NULL,"28","1","900.00","900.00","2026-06-03 07:15:36","APPROVED");
INSERT INTO repair_parts VALUES("78","2","52",NULL,"19","1","4000.00","4000.00","2026-06-03 07:15:37","APPROVED");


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
) ENGINE=MyISAM AUTO_INCREMENT=267 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=MyISAM AUTO_INCREMENT=33 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO services VALUES("1","1",NULL,"Oil Change","","1500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-15 04:34:56",NULL,NULL);
INSERT INTO services VALUES("2","1",NULL,"Car Tint","w/ free installation","4000.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-15 04:36:02",NULL,NULL);
INSERT INTO services VALUES("3","1",NULL,"Interior Cleaning","","3000.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 06:53:03",NULL,NULL);
INSERT INTO services VALUES("4","1",NULL,"Engine Cleaning","","2500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 06:53:41",NULL,NULL);
INSERT INTO services VALUES("5","1",NULL,"Tire Alignment","","700.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 06:59:12",NULL,NULL);
INSERT INTO services VALUES("6","1",NULL,"Buffing Wax","","500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 07:01:55",NULL,NULL);
INSERT INTO services VALUES("7","1",NULL,"Glass Cleaning","","300.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 07:14:26",NULL,NULL);
INSERT INTO services VALUES("8","1",NULL,"UnderWash","","3500.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-22 07:43:03",NULL,NULL);
INSERT INTO services VALUES("9","2",NULL,"UnderWash","","350.00",NULL,NULL,NULL,NULL,"ACTIVE","2026-03-29 23:44:17",NULL,NULL);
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
) ENGINE=MyISAM AUTO_INCREMENT=38 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
INSERT INTO support_messages VALUES("32","2","TENANT","3","ano","0","2026-05-26 19:51:48");
INSERT INTO support_messages VALUES("33","2","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-05-26 19:51:48");
INSERT INTO support_messages VALUES("34","2","TENANT","3","hi","0","2026-05-28 23:08:45");
INSERT INTO support_messages VALUES("35","1","TENANT","2","hi","0","2026-06-01 22:15:40");
INSERT INTO support_messages VALUES("36","1","TENANT","2","help","0","2026-06-01 22:15:47");
INSERT INTO support_messages VALUES("37","1","ADMIN","0","🤖 [Auto-Reply] Hello! Thank you for reaching out to AutoFix Hub Support. Our administrators are currently offline or attending to other requests. We have received your message and will get back to you as soon as possible. Thank you for your patience!","1","2026-06-01 22:15:47");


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
) ENGINE=MyISAM AUTO_INCREMENT=48 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
INSERT INTO tenant_subscriptions VALUES("45","2","1","2026-06-03","2026-07-03","ACTIVE","monthly");
INSERT INTO tenant_subscriptions VALUES("46","30","1","2026-06-03","2026-07-03","ACTIVE","");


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
  PRIMARY KEY (`tenant_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=31 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

INSERT INTO tenants VALUES("1","Kei Cars","Jb Jalasco","jbjalasco05@gmail.com","","","ACTIVE","kei-cars",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-14 23:35:39","","#65f207","#110f03","","GLASS","24px","","kanya kanya na","","","Mon - Sat: 8:00 AM - 5:00 PM","","","PRO","pogi ako","1");
INSERT INTO tenants VALUES("2","EliteDrive Auto Repair","Carlo Hernal","josephhernal48@gmail.com","","B.S. Aquino Ave","ACTIVE","elitedrive-auto-repair",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-16 04:39:06","","#9e37a0","#051103","ok","VIBRANT","23px","carlooooooooooooo","","","","Mon - Sat: 8:00 AM - 5:00 PM","","aso","PRO",NULL,"1");
INSERT INTO tenants VALUES("3","yokohama","Jerome","hsuanfangs12@gmail.com",NULL,"","ACTIVE","yokohama",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-16 07:09:14",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("4","Benjhu Car Repair","Justine Berte","justineberte920@gmail.com",NULL,"","ACTIVE","benjhu-car-repair",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-16 08:17:05",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("5","Toyota ","cj","nevernagingsayo@gmail.com",NULL,"","ACTIVE","toyota",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-17 00:37:21",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("6","Auto Repair Shop","keane","carlohernal69@gmail.com",NULL,"","ACTIVE","auto-repair-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-17 01:55:44",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("7","Piere Shop","Piere  Kups","bejoyiy550@pazard.com",NULL,"","ACTIVE","piere-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-23 11:01:22",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("8","Argem Shop","Argem Tiangco","citokol122@paylaar.com",NULL,"","ACTIVE","argem-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-23 11:27:59",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("9","Harvey Shop","Harvey The Man","jopiroh563@paylaar.com",NULL,"","ACTIVE","harvey-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-23 12:05:06",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("10","Manila ","Carlo","jiwasah528@pazard.com",NULL,"","ACTIVE","manila",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 00:44:57",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("11","baguio","olan","nawodon238@pazard.com","","","ACTIVE","baguio",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 00:49:30","","#f264e6","#030712","","GLASS","24px","","","","","Mon - Sat: 8:00 AM - 5:00 PM","","","PRO",NULL,"1");
INSERT INTO tenants VALUES("12","Kyle Shop","kyle jio","bowax31375@paylaar.com",NULL,"","ACTIVE","kyle-shop",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 01:10:59",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("13","Baliwg","jb","teditof189@pazard.com","","","ACTIVE","baliwg",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-03-24 01:47:54","","#64f2c2","#030712","","GLASS","24px","","","","","Mon - Sat: 8:00 AM - 5:00 PM","","","PRO",NULL,"1");
INSERT INTO tenants VALUES("14","Siraniko","Justin Bieber","penefol835@flownue.com",NULL,"","ACTIVE","siraniko","uploads/business_proofs/1775293064_2024_Nitro_option_01_3840x2400.jpg",NULL,NULL,NULL,NULL,NULL,NULL,"2026-04-04 01:58:06",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("15","Shop ni JB","John Benedict Jalasco","ropofay449@nazisat.com",NULL,"","ACTIVE","shop-ni-jb","uploads/business_proofs/1775497064_business.png",NULL,NULL,NULL,"Driver\'s License","uploads/id_photos/1775497064_id_validid.jpg",NULL,"2026-04-06 10:38:23",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("16","lapit na","haha","noyibev463@lealking.com",NULL,"","ACTIVE","lapit-na","uploads/business_proofs/1775517146_business.png",NULL,NULL,NULL,"Driver\'s License","uploads/id_photos/1775517146_id_validid.jpg",NULL,"2026-04-06 16:12:50",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("17","Auto  Zone","Hershey  Puppy","haway22061@kynninc.com",NULL,"","ACTIVE","auto-zone",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"2026-05-02 04:22:31",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("18","diyan diyan lng","haahha","dokogen672@lohinja.com",NULL,"no","ACTIVE","diyan-diyan-lng","",NULL,NULL,NULL,"Voter\'s ID","",NULL,"2026-05-02 04:31:16",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("19","wag na","fewfwe","jivega1241@lohinja.com",NULL,"fdsf","ACTIVE","wag-na","uploads/tenants/proof_1777721695_8653.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777721695_6367.jpg",NULL,"2026-05-02 04:35:12",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("20","[REJECTED] hi","hihi","figiva7427@kynninc.com",NULL,"jhbfehjf","","hi","uploads/tenants/proof_1777722190_4944.png",NULL,NULL,NULL,"Voter\'s ID","uploads/tenants/id_1777722190_5682.jpg",NULL,"2026-05-02 04:43:29",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("21","ok","justin bieber","bayoc75613@lohinja.com",NULL,"refrgrg","ACTIVE","ok","uploads/tenants/proof_1777722634_6237.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777722634_9119.jpg",NULL,"2026-05-02 04:50:51",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("22","Aguila Glass","Harold John","xiyoki3096@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","aguila-glass","uploads/tenants/proof_1777930539_6361.png",NULL,NULL,NULL,"Voter\'s ID","uploads/tenants/id_1777930539_7140.jpg",NULL,"2026-05-04 14:36:03",NULL,"#6366f1","#030712",NULL,"GLASS","24px","Aguila Glass",NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("23","[REJECTED] TSR","Jobert","bedahec955@lohinja.com",NULL,"B.S. Aquino Ave","","tsr","uploads/tenants/proof_1777955795_9409.png",NULL,NULL,NULL,"Philippine Passport","uploads/tenants/id_1777955795_3164.jpg",NULL,"2026-05-04 21:37:08",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("24","Jerome","olan","nowoga9985@lohinja.com",NULL,"B.S. Aquino Ave","ACTIVE","jerome","uploads/tenants/proof_1777956128_7650.png",NULL,NULL,NULL,"PRC ID","uploads/tenants/id_1777956128_5303.jpg",NULL,"2026-05-04 21:42:26",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("25","Nu Baliwag","Carloooo","melesa6910@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","nu-baliwag","uploads/tenants/proof_1777966649_3316.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777966649_8060.jpg",NULL,"2026-05-05 00:37:55",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("26","MotoHub","Joen Dave","hefavo5916@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","motohub","",NULL,NULL,NULL,"","",NULL,"2026-05-05 02:14:30",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("27","olan","olan","jepig14672@lohinja.com",NULL,"B.S. Aquino Ave","ACTIVE","olan","",NULL,NULL,NULL,"","",NULL,"2026-05-05 02:52:43",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("28","tenant89","Harold John","pofip88829@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","tenant89","",NULL,NULL,NULL,"","",NULL,"2026-05-05 03:51:49",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("29","tenant99","hi","femiw51832@kynninc.com",NULL,"B.S. Aquino Ave","ACTIVE","tenant99","uploads/tenants/proof_1777978425_4132.png",NULL,NULL,NULL,"PhilHealth","uploads/tenants/id_1777978425_9920.jpg",NULL,"2026-05-05 03:54:00",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");
INSERT INTO tenants VALUES("30","baliwag Auto Hub","Jose Manalo","hernaljc25@gmail.com",NULL,"Baliwag City Bulacan","ACTIVE","baliwag-auto-hub","","0000-00-00","uploads/tenants/dti_1780489661_1937.jpg","2028-11-20","","","0000-00-00","2026-06-03 05:28:11",NULL,"#6366f1","#030712",NULL,"GLASS","24px",NULL,NULL,NULL,NULL,NULL,NULL,NULL,"PRO",NULL,"1");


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
INSERT INTO users VALUES("2","1","2","Jb Jalasco",NULL,"jbjalasco05@gmail.com",NULL,NULL,NULL,NULL,"$2y$10$p.ebLbYK1beTZMpvptyXXuCKbnj.cbhjk3xFfdmgelyCck8Nnbv0u",NULL,"ACTIVE","2026-03-14 23:35:39",NULL);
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
) ENGINE=MyISAM AUTO_INCREMENT=36 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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

SET FOREIGN_KEY_CHECKS=1;