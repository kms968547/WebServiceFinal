-- =============================================
-- 002_seed_FINAL.sql
-- Auto-merged: 002_seed_merged.sql + 002_seed_extra2.sql
-- =============================================

SET FOREIGN_KEY_CHECKS=0;

-- ===== Part 1: 002_seed_merged.sql =====

-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: bookstoredb.mysql.database.azure.com    Database: test
-- ------------------------------------------------------
-- Server version	8.0.42-azure

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `author`
--

LOCK TABLES `author` WRITE;
/*!40000 ALTER TABLE `author` DISABLE KEYS */;
/*!40000 ALTER TABLE `author` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `authors`
--

LOCK TABLES `authors` WRITE;
/*!40000 ALTER TABLE `authors` DISABLE KEYS */;
INSERT INTO `authors` VALUES (2,'J.K. Rowling'),(4,'J.K. Rowling');
/*!40000 ALTER TABLE `authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `book_authors`
--

LOCK TABLES `book_authors` WRITE;
/*!40000 ALTER TABLE `book_authors` DISABLE KEYS */;
/*!40000 ALTER TABLE `book_authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `book_categories`
--

LOCK TABLES `book_categories` WRITE;
/*!40000 ALTER TABLE `book_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `book_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (4,1,'웹설 프로젝트 테스트북 1','9781234567890','Websul Publisher','V1 스키마 검증용 테스트 도서입니다.',19900.00,'2025-12-25',10,0.00,0,'2025-12-25 11:55:00','2025-12-25 11:55:00'),(6,1,'Admin Created Book','9789999999999','Websul','by admin',12345.00,'2025-12-25',3,0.00,0,'2025-12-25 12:39:12','2025-12-25 12:39:12'),(11,1,'스프링 부트 완벽 가이드','9781111111111','한빛미디어','스프링 부트를 처음부터 끝까지 설명한 책',35000.00,'2024-01-10',50,0.00,0,'2025-12-26 09:23:29','2025-12-26 09:23:29'),(15,1,'스프링 부트 완벽 가이드','9781111111113','한빛미디어','test book',35000.00,'2024-01-10',50,0.00,0,'2025-12-26 09:28:57','2025-12-26 09:28:57');
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `carts`
--

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (2,'소설',NULL);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `comment_likes`
--

LOCK TABLES `comment_likes` WRITE;
/*!40000 ALTER TABLE `comment_likes` DISABLE KEYS */;
/*!40000 ALTER TABLE `comment_likes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `favorites`
--

LOCK TABLES `favorites` WRITE;
/*!40000 ALTER TABLE `favorites` DISABLE KEYS */;
/*!40000 ALTER TABLE `favorites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `item`
--

LOCK TABLES `item` WRITE;
/*!40000 ALTER TABLE `item` DISABLE KEYS */;
/*!40000 ALTER TABLE `item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `refresh_tokens`
--

LOCK TABLES `refresh_tokens` WRITE;
/*!40000 ALTER TABLE `refresh_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `refresh_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `review_likes`
--

LOCK TABLES `review_likes` WRITE;
/*!40000 ALTER TABLE `review_likes` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_likes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (6,4,1,5,'정말 좋은 책입니다.','2025-12-26 09:41:29','2025-12-26 09:41:29',NULL),(7,6,1,5,'정말 좋은 책입니다.','2025-12-26 09:43:38','2025-12-26 09:43:38',NULL),(8,4,1,5,'정말 좋은 책입니다.','2025-12-26 09:43:47','2025-12-26 09:43:47',NULL),(9,4,1,5,'good','2025-12-26 10:39:07','2025-12-26 10:39:07',NULL),(13,6,3,5,'정말 재미있는 책이에요!','2025-12-26 10:46:12','2025-12-26 10:46:12',NULL),(14,6,2,5,'정말 재미있는 책이에요!','2025-12-26 10:49:02','2025-12-26 10:49:02',NULL);
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `sellers`
--

LOCK TABLES `sellers` WRITE;
/*!40000 ALTER TABLE `sellers` DISABLE KEYS */;
INSERT INTO `sellers` VALUES (1,'Admin Seller','2025-12-25 11:52:55');
/*!40000 ALTER TABLE `sellers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin@websul.com','$2b$10$MbQwslIWvZz9ib4Z9t/woORjZaeDwRBLoASQaMUZnih14GGES1Yeq','Admin',NULL,'OTHER','ADMIN',NULL,NULL,'2025-12-25 11:37:37','2025-12-25 11:37:37'),(2,'user1@websul.com','$2b$10$MbQwslIWvZz9ib4Z9t/woORjZaeDwRBLoASQaMUZnih14GGES1Yeq','User One',NULL,'OTHER','USER',NULL,NULL,'2025-12-25 11:37:37','2025-12-25 11:37:37'),(3,'k4535059@jbnu.ac.kr','$2a$10$fkwCLRzB1EY/jsatmi6hq.yfBQmA3m.4KTBkfugio67eELgkyjfBO','firebase_user',NULL,'OTHER','USER',NULL,NULL,'2025-12-25 20:22:55','2025-12-25 20:22:55');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-26 21:59:00

-- ==============================
-- EXTRA SEED (generated)
-- 15 rows per table (FK-safe order)
-- ==============================

INSERT INTO `sellers` (`seller_id`,`name`,`created_at`) VALUES
  (2,'Seller 02','2025-11-26 12:00:00'),
  (3,'Seller 03','2025-11-27 12:00:00'),
  (4,'Seller 04','2025-11-28 12:00:00'),
  (5,'Seller 05','2025-11-29 12:00:00'),
  (6,'Seller 06','2025-11-30 12:00:00'),
  (7,'Seller 07','2025-12-01 12:00:00'),
  (8,'Seller 08','2025-12-02 12:00:00'),
  (9,'Seller 09','2025-12-03 12:00:00'),
  (10,'Seller 10','2025-12-04 12:00:00'),
  (11,'Seller 11','2025-12-05 12:00:00'),
  (12,'Seller 12','2025-12-06 12:00:00'),
  (13,'Seller 13','2025-12-07 12:00:00'),
  (14,'Seller 14','2025-12-08 12:00:00'),
  (15,'Seller 15','2025-12-09 12:00:00'),
  (16,'Seller 16','2025-12-10 12:00:00');

INSERT INTO `users` (`user_id`,`email`,`password_hash`,`name`,`birthdate`,`gender`,`role`,`phone_number`,`address`,`created_at`,`updated_at`) VALUES
  (4,'user004@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User004','1996-07-02','FEMALE','USER','010-0004-1004','Seoul District 5','2025-12-22 12:00:00','2025-12-22 12:00:00'),
  (5,'user005@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User005','1996-11-16','OTHER','USER','010-0005-1005','Seoul District 6','2025-12-21 12:00:00','2025-12-21 12:00:00'),
  (6,'user006@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User006','1997-04-02','MALE','USER','010-0006-1006','Seoul District 7','2025-12-20 12:00:00','2025-12-20 12:00:00'),
  (7,'user007@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User007','1997-08-17','FEMALE','USER','010-0007-1007','Seoul District 8','2025-12-19 12:00:00','2025-12-19 12:00:00'),
  (8,'user008@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User008','1998-01-01','OTHER','USER','010-0008-1008','Seoul District 9','2025-12-18 12:00:00','2025-12-18 12:00:00'),
  (9,'user009@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User009','1998-05-18','MALE','USER','010-0009-1009','Seoul District 10','2025-12-17 12:00:00','2025-12-17 12:00:00'),
  (10,'user010@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User010','1998-10-02','FEMALE','USER','010-0010-1010','Seoul District 11','2025-12-16 12:00:00','2025-12-16 12:00:00'),
  (11,'user011@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User011','1999-02-16','OTHER','USER','010-0011-1011','Seoul District 12','2025-12-15 12:00:00','2025-12-15 12:00:00'),
  (12,'user012@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User012','1999-07-03','MALE','USER','010-0012-1012','Seoul District 13','2025-12-14 12:00:00','2025-12-14 12:00:00'),
  (13,'user013@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User013','1999-11-17','FEMALE','USER','010-0013-1013','Seoul District 14','2025-12-13 12:00:00','2025-12-13 12:00:00'),
  (14,'user014@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User014','2000-04-02','OTHER','USER','010-0014-1014','Seoul District 15','2025-12-12 12:00:00','2025-12-12 12:00:00'),
  (15,'user015@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User015','2000-08-17','MALE','USER','010-0015-1015','Seoul District 16','2025-12-11 12:00:00','2025-12-11 12:00:00'),
  (16,'user016@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User016','2001-01-01','FEMALE','USER','010-0016-1016','Seoul District 17','2025-12-10 12:00:00','2025-12-10 12:00:00'),
  (17,'user017@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User017','2001-05-18','OTHER','USER','010-0017-1017','Seoul District 18','2025-12-09 12:00:00','2025-12-09 12:00:00'),
  (18,'user018@example.com','$2b$10$aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','User018','2001-10-02','MALE','USER','010-0018-1018','Seoul District 19','2025-12-08 12:00:00','2025-12-08 12:00:00');

INSERT INTO `authors` (`author_id`,`name`) VALUES
  (5,'Author 005'),
  (6,'Author 006'),
  (7,'Author 007'),
  (8,'Author 008'),
  (9,'Author 009'),
  (10,'Author 010'),
  (11,'Author 011'),
  (12,'Author 012'),
  (13,'Author 013'),
  (14,'Author 014'),
  (15,'Author 015'),
  (16,'Author 016'),
  (17,'Author 017'),
  (18,'Author 018'),
  (19,'Author 019');

INSERT INTO `categories` (`category_id`,`name`,`parent_id`) VALUES
  (3,'Fiction 3',NULL),
  (4,'Nonfiction 4',NULL),
  (5,'Science 5',NULL),
  (6,'Technology 6',NULL),
  (7,'Arts 7',NULL),
  (8,'History 8',3),
  (9,'Health 9',4),
  (10,'Business 10',5),
  (11,'Kids 11',6),
  (12,'Comics 12',7),
  (13,'Travel 13',3),
  (14,'Cooking 14',4),
  (15,'Poetry 15',5),
  (16,'Religion 16',6),
  (17,'Sports 17',7);

INSERT INTO `books` (`book_id`,`seller_id`,`title`,`isbn`,`publisher`,`summary`,`price`,`publication_date`,`inventory`,`average_rating`,`review_count`,`created_at`,`updated_at`) VALUES
  (16,1,'Book Title 016','9780000000001','Publisher 3','Summary for book 16. Seed data for testing.',33.99,'2011-05-12',66,0.00,0,'2025-12-16 12:00:00','2025-12-16 12:00:00'),
  (17,2,'Book Title 017','9780000000001','Publisher 4','Summary for book 17. Seed data for testing.',35.49,'2011-06-12',67,0.00,0,'2025-12-15 12:00:00','2025-12-15 12:00:00'),
  (18,3,'Book Title 018','9780000000001','Publisher 5','Summary for book 18. Seed data for testing.',36.99,'2011-07-13',68,0.00,0,'2025-12-14 12:00:00','2025-12-14 12:00:00'),
  (19,4,'Book Title 019','9780000000001','Publisher 6','Summary for book 19. Seed data for testing.',38.49,'2011-08-13',69,0.00,0,'2025-12-13 12:00:00','2025-12-13 12:00:00'),
  (20,5,'Book Title 020','9780000000002','Publisher 7','Summary for book 20. Seed data for testing.',9.99,'2011-09-13',70,0.00,0,'2025-12-12 12:00:00','2025-12-12 12:00:00'),
  (21,6,'Book Title 021','9780000000002','Publisher 1','Summary for book 21. Seed data for testing.',11.49,'2011-10-14',71,0.00,0,'2025-12-11 12:00:00','2025-12-11 12:00:00'),
  (22,7,'Book Title 022','9780000000002','Publisher 2','Summary for book 22. Seed data for testing.',12.99,'2011-11-14',72,0.00,0,'2025-12-10 12:00:00','2025-12-10 12:00:00'),
  (23,8,'Book Title 023','9780000000002','Publisher 3','Summary for book 23. Seed data for testing.',14.49,'2011-12-15',73,0.00,0,'2025-12-09 12:00:00','2025-12-09 12:00:00'),
  (24,9,'Book Title 024','9780000000002','Publisher 4','Summary for book 24. Seed data for testing.',15.99,'2012-01-15',74,0.00,0,'2025-12-08 12:00:00','2025-12-08 12:00:00'),
  (25,10,'Book Title 025','9780000000002','Publisher 5','Summary for book 25. Seed data for testing.',17.49,'2012-02-15',75,0.00,0,'2025-12-07 12:00:00','2025-12-07 12:00:00'),
  (26,11,'Book Title 026','9780000000002','Publisher 6','Summary for book 26. Seed data for testing.',18.99,'2012-03-17',76,0.00,0,'2025-12-06 12:00:00','2025-12-06 12:00:00'),
  (27,12,'Book Title 027','9780000000002','Publisher 7','Summary for book 27. Seed data for testing.',20.49,'2012-04-17',77,0.00,0,'2025-12-05 12:00:00','2025-12-05 12:00:00'),
  (28,13,'Book Title 028','9780000000002','Publisher 1','Summary for book 28. Seed data for testing.',21.99,'2012-05-18',78,0.00,0,'2025-12-04 12:00:00','2025-12-04 12:00:00'),
  (29,14,'Book Title 029','9780000000002','Publisher 2','Summary for book 29. Seed data for testing.',23.49,'2012-06-18',79,0.00,0,'2025-12-03 12:00:00','2025-12-03 12:00:00'),
  (30,15,'Book Title 030','9780000000003','Publisher 3','Summary for book 30. Seed data for testing.',24.99,'2012-07-19',50,0.00,0,'2025-12-02 12:00:00','2025-12-02 12:00:00');

INSERT INTO `reviews` (`review_id`,`book_id`,`user_id`,`rating`,`content`,`created_at`,`updated_at`,`deleted_at`) VALUES
  (15,4,1,1,'Review 15 for book 4 by user 1.','2025-12-26 12:00:00','2025-12-26 12:00:00',NULL),
  (16,6,3,2,'Review 16 for book 6 by user 3.','2025-12-26 11:00:00','2025-12-26 11:00:00',NULL),
  (17,11,5,3,'Review 17 for book 11 by user 5.','2025-12-26 10:00:00','2025-12-26 10:00:00',NULL),
  (18,15,7,4,'Review 18 for book 15 by user 7.','2025-12-26 09:00:00','2025-12-26 09:00:00',NULL),
  (19,16,9,5,'Review 19 for book 16 by user 9.','2025-12-26 08:00:00','2025-12-26 08:00:00',NULL),
  (20,17,11,1,'Review 20 for book 17 by user 11.','2025-12-26 07:00:00','2025-12-26 07:00:00',NULL),
  (21,18,13,2,'Review 21 for book 18 by user 13.','2025-12-26 06:00:00','2025-12-26 06:00:00',NULL),
  (22,19,15,3,'Review 22 for book 19 by user 15.','2025-12-26 05:00:00','2025-12-26 05:00:00',NULL),
  (23,20,17,4,'Review 23 for book 20 by user 17.','2025-12-26 04:00:00','2025-12-26 04:00:00',NULL),
  (24,21,1,5,'Review 24 for book 21 by user 1.','2025-12-26 03:00:00','2025-12-26 03:00:00',NULL),
  (25,22,3,1,'Review 25 for book 22 by user 3.','2025-12-26 02:00:00','2025-12-26 02:00:00',NULL),
  (26,23,5,2,'Review 26 for book 23 by user 5.','2025-12-26 01:00:00','2025-12-26 01:00:00',NULL),
  (27,24,7,3,'Review 27 for book 24 by user 7.','2025-12-26 00:00:00','2025-12-26 00:00:00',NULL),
  (28,25,9,4,'Review 28 for book 25 by user 9.','2025-12-25 23:00:00','2025-12-25 23:00:00',NULL),
  (29,26,11,5,'Review 29 for book 26 by user 11.','2025-12-25 22:00:00','2025-12-25 22:00:00',NULL);

-- ===== Part 2: 002_seed_extra2.sql =====

-- 002_seed extra #2: 10 rows each for missing tables (FK-safe, id offset 1000)

SET FOREIGN_KEY_CHECKS=0;

INSERT INTO `carts` (`cart_id`,`user_id`) VALUES
(1001,1),
(1002,2),
(1003,3),
(1004,1),
(1005,2),
(1006,3),
(1007,1),
(1008,2),
(1009,3),
(1010,1);

INSERT INTO `cart_items` (`cart_item_id`,`cart_id`,`book_id`,`quantity`) VALUES
(1001,1001,2,2),
(1002,1002,4,3),
(1003,1003,6,1),
(1004,1004,8,2),
(1005,1005,10,3),
(1006,1006,12,1),
(1007,1007,14,2),
(1008,1008,1,3),
(1009,1009,3,1),
(1010,1010,5,2);

INSERT INTO `orders` (`order_id`,`user_id`,`status`,`total_price`) VALUES
(1001,2,'PENDING',14800.0),
(1002,3,'PENDING',17600.0),
(1003,1,'PENDING',13500.0),
(1004,2,'PENDING',16300.0),
(1005,3,'CANCELED',19100.0),
(1006,1,'PENDING',15000.0),
(1007,2,'PENDING',17800.0),
(1008,3,'PENDING',20600.0),
(1009,1,'PENDING',16500.0),
(1010,2,'CANCELED',19300.0);

INSERT INTO `order_items` (`order_item_id`,`order_id`,`book_id`,`quantity`,`price`) VALUES
(1001,1001,4,2,13800.0),
(1002,1002,7,1,9000.0),
(1003,1003,10,2,12600.0),
(1004,1004,13,1,16200.0),
(1005,1005,1,2,10200.0),
(1006,1006,4,1,13800.0),
(1007,1007,7,2,9000.0),
(1008,1008,10,1,12600.0),
(1009,1009,13,2,16200.0),
(1010,1010,1,1,10200.0);

INSERT INTO `book_authors` (`book_author_id`,`book_id`,`author_id`,`display_order`) VALUES
(1001,1,3,0),
(1002,2,1,1),
(1003,3,3,0),
(1004,4,1,1),
(1005,5,3,0),
(1006,6,1,1),
(1007,7,3,0),
(1008,8,1,1),
(1009,9,3,0),
(1010,10,1,1);

INSERT INTO `book_categories` (`book_category_id`,`book_id`,`category_id`) VALUES
(1001,5,1),
(1002,9,2),
(1003,13,1),
(1004,2,2),
(1005,6,1),
(1006,10,2),
(1007,14,1),
(1008,3,2),
(1009,7,1),
(1010,11,2);

INSERT INTO `favorites` (`favorite_id`,`book_id`,`user_id`) VALUES
(1001,6,1),
(1002,11,2),
(1003,1,3),
(1004,6,1),
(1005,11,2),
(1006,1,3),
(1007,6,1),
(1008,11,2),
(1009,1,3),
(1010,6,1);

INSERT INTO `review_likes` (`review_like_id`,`review_id`,`user_id`) VALUES
(1001,4,2),
(1002,7,3),
(1003,10,1),
(1004,13,2),
(1005,2,3),
(1006,5,1),
(1007,8,2),
(1008,11,3),
(1009,14,1),
(1010,3,2);

INSERT INTO `comments` (`comment_id`,`review_id`,`user_id`,`content`,`deleted_at`) VALUES
(1001,1,3,'comment 1: solid review.',NULL),
(1002,2,2,'comment 2: solid review.',NULL),
(1003,3,1,'comment 3: solid review.',NULL),
(1004,4,3,'comment 4: solid review.',NULL),
(1005,5,2,'comment 5: solid review.',NULL),
(1006,6,1,'comment 6: solid review.',NULL),
(1007,7,3,'comment 7: solid review.',NULL),
(1008,8,2,'comment 8: solid review.',NULL),
(1009,9,1,'comment 9: solid review.',NULL),
(1010,10,3,'comment 10: solid review.',NULL);

INSERT INTO `comment_likes` (`comment_like_id`,`comment_id`,`user_id`) VALUES
(1001,1001,3),
(1002,1002,1),
(1003,1003,2),
(1004,1004,3),
(1005,1005,1),
(1006,1006,2),
(1007,1007,3),
(1008,1008,1),
(1009,1009,2),
(1010,1010,3);

SET FOREIGN_KEY_CHECKS=1;

SET FOREIGN_KEY_CHECKS=1;
