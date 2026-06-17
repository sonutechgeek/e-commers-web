-- ============================================================
-- ShopZone — Full Database Export
-- Generated : 2026-06-17 12:50:54
-- Source    : SQLite 3.x  →  MySQL 8+ compatible
-- ============================================================

CREATE DATABASE IF NOT EXISTS `shopzone`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `shopzone`;

SET NAMES utf8mb4;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

-- ──────────────────────────────────────────────────────────
-- Table: `cache`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` longtext NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`),
  UNIQUE KEY `sqlite_autoindex_cache_1` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-spatie.permission.cache', 'a:3:{s:5:"alias";a:4:{s:1:"a";s:2:"id";s:1:"b";s:4:"name";s:1:"c";s:10:"guard_name";s:1:"r";s:5:"roles";}s:11:"permissions";a:15:{i:0;a:4:{s:1:"a";i:1;s:1:"b";s:13:"view products";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:2;}}i:1;a:4:{s:1:"a";i:2;s:1:"b";s:15:"create products";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:2;a:4:{s:1:"a";i:3;s:1:"b";s:13:"edit products";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:3;a:4:{s:1:"a";i:4;s:1:"b";s:15:"delete products";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:4;a:4:{s:1:"a";i:5;s:1:"b";s:10:"view posts";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:2;}}i:5;a:4:{s:1:"a";i:6;s:1:"b";s:12:"create posts";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:6;a:4:{s:1:"a";i:7;s:1:"b";s:10:"edit posts";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:7;a:4:{s:1:"a";i:8;s:1:"b";s:12:"delete posts";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:8;a:4:{s:1:"a";i:9;s:1:"b";s:11:"view orders";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:2;}}i:9;a:4:{s:1:"a";i:10;s:1:"b";s:13:"manage orders";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:10;a:4:{s:1:"a";i:11;s:1:"b";s:10:"view users";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:11;a:4:{s:1:"a";i:12;s:1:"b";s:12:"manage users";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:12;a:4:{s:1:"a";i:13;s:1:"b";s:12:"view coupons";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:13;a:4:{s:1:"a";i:14;s:1:"b";s:14:"manage coupons";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:14;a:4:{s:1:"a";i:15;s:1:"b";s:17:"manage categories";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}}s:5:"roles";a:2:{i:0;a:3:{s:1:"a";i:1;s:1:"b";s:5:"admin";s:1:"c";s:3:"web";}i:1;a:3:{s:1:"a";i:2;s:1:"b";s:4:"user";s:1:"c";s:3:"web";}}}', '1781781835'),
('shopzone-cache-spatie.permission.cache', 'a:3:{s:5:"alias";a:4:{s:1:"a";s:2:"id";s:1:"b";s:4:"name";s:1:"c";s:10:"guard_name";s:1:"r";s:5:"roles";}s:11:"permissions";a:15:{i:0;a:4:{s:1:"a";i:1;s:1:"b";s:13:"view products";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:2;}}i:1;a:4:{s:1:"a";i:2;s:1:"b";s:15:"create products";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:2;a:4:{s:1:"a";i:3;s:1:"b";s:13:"edit products";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:3;a:4:{s:1:"a";i:4;s:1:"b";s:15:"delete products";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:4;a:4:{s:1:"a";i:5;s:1:"b";s:10:"view posts";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:2;}}i:5;a:4:{s:1:"a";i:6;s:1:"b";s:12:"create posts";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:6;a:4:{s:1:"a";i:7;s:1:"b";s:10:"edit posts";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:7;a:4:{s:1:"a";i:8;s:1:"b";s:12:"delete posts";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:8;a:4:{s:1:"a";i:9;s:1:"b";s:11:"view orders";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:2;}}i:9;a:4:{s:1:"a";i:10;s:1:"b";s:13:"manage orders";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:10;a:4:{s:1:"a";i:11;s:1:"b";s:10:"view users";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:11;a:4:{s:1:"a";i:12;s:1:"b";s:12:"manage users";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:12;a:4:{s:1:"a";i:13;s:1:"b";s:12:"view coupons";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:13;a:4:{s:1:"a";i:14;s:1:"b";s:14:"manage coupons";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:14;a:4:{s:1:"a";i:15;s:1:"b";s:17:"manage categories";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}}s:5:"roles";a:2:{i:0;a:3:{s:1:"a";i:1;s:1:"b";s:5:"admin";s:1:"c";s:3:"web";}i:1;a:3:{s:1:"a";i:2;s:1:"b";s:4:"user";s:1:"c";s:3:"web";}}}', '1781785187');

-- ──────────────────────────────────────────────────────────
-- Table: `cache_locks`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`),
  UNIQUE KEY `sqlite_autoindex_cache_locks_1` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────────────────────────────────────────
-- Table: `cart_items`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `cart_items`;
CREATE TABLE `cart_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` bigint NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cart_items_user_id_product_id_unique` (`user_id`, `product_id`),
  CONSTRAINT `fk_cart_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_cart_items_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cart_items` (`id`, `user_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
('1', '2', '2', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('2', '2', '28', '2', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('3', '2', '52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('4', '2', '53', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('5', '3', '10', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('6', '4', '21', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('7', '4', '56', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('8', '5', '30', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('9', '5', '33', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('10', '5', '54', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('11', '6', '40', '3', '2026-06-17 10:27:52', '2026-06-17 10:27:52');

-- ──────────────────────────────────────────────────────────
-- Table: `categories`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `parent_id` bigint DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` bigint NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`),
  CONSTRAINT `fk_categories_parent_id` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `parent_id`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
('1', 'Electronics', 'electronics-bqlz', 'Occaecati cupiditate qui quidem voluptatem impedit quam eius deleniti voluptatum quia sed.', NULL, NULL, '1', '13', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('2', 'Clothing', 'clothing-uUjc', 'Dolorem tenetur et inventore ut minima iure ratione voluptates velit ut non molestiae.', NULL, NULL, '1', '4', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('3', 'Books', 'books-prM8', 'Aut laboriosam ea ea aliquam et quasi voluptas molestiae.', NULL, NULL, '1', '13', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('4', 'Home & Garden', 'home-garden-6tjO', 'Debitis aut optio alias quisquam sunt atque maiores consequatur animi quo vero.', NULL, NULL, '1', '13', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('5', 'Sports', 'sports-JSpd', 'Officia autem et commodi placeat repellendus possimus voluptatum laboriosam est odit eligendi voluptate.', NULL, NULL, '1', '18', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('6', 'Toys', 'toys-Gnve', 'Officiis et assumenda eum sequi nisi totam ut vitae corporis.', NULL, NULL, '1', '17', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('7', 'Beauty', 'beauty-qpk6', 'Et fugiat eaque ut exercitationem dolor eos velit sapiente doloremque asperiores numquam.', NULL, NULL, '1', '1', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('8', 'Automotive', 'automotive-JpiN', 'Dolor excepturi quo doloribus ut similique laudantium asperiores et aut incidunt accusantium omnis porro.', NULL, NULL, '1', '4', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('9', 'Food', 'food-9fXl', 'Ut vel quia et consequatur omnis pariatur.', NULL, '1', '1', '9', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('10', 'Health', 'health-Sryq', 'Corporis vel inventore inventore minus repudiandae est culpa et sit ut molestiae qui.', NULL, '1', '1', '7', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('11', 'Furniture', 'furniture-1xc3', 'Rem repudiandae molestiae placeat reiciendis fugiat rerum laboriosam eligendi deserunt et consequatur.', NULL, '1', '1', '18', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('12', 'Jewelry', 'jewelry-v0jP', 'Maxime distinctio voluptatum voluptatem corporis perferendis tenetur eum omnis.', NULL, '2', '1', '14', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('13', 'Music', 'music-guGk', 'Et perspiciatis similique eum doloribus et rem hic libero magnam blanditiis fugit.', NULL, '2', '1', '10', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('14', 'Office', 'office-bbim', 'Molestias cumque sed voluptatem officiis atque impedit aliquam sed incidunt.', NULL, '2', '1', '3', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('15', 'Outdoors', 'outdoors-1d6z', 'Et voluptas aliquid vero illo sunt amet possimus rerum aut cum.', NULL, '3', '1', '1', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('16', 'Pet Supplies', 'pet-supplies-Pvgg', 'Repudiandae eos autem quibusdam maxime rerum minus ut a alias ea dolor enim.', NULL, '3', '1', '8', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('17', 'Garden', 'garden-gbm1', 'Debitis qui et dicta rem non occaecati dolore voluptatem eos et facere ipsam.', NULL, '3', '1', '7', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('18', 'Software', 'software-udPt', 'Voluptas voluptatibus ea cum placeat sit ut incidunt fugiat ab deleniti doloribus.', NULL, '4', '1', '20', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('19', 'Travel', 'travel-hW95', 'Eos non omnis laudantium velit ea omnis.', NULL, '4', '1', '19', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('20', 'Tools', 'tools-fRXK', 'Illum quae nulla maiores vitae rem sapiente modi veritatis et perspiciatis.', NULL, '4', '1', '2', '2026-06-17 10:27:48', '2026-06-17 10:27:48');

-- ──────────────────────────────────────────────────────────
-- Table: `comments`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `parent_id` bigint DEFAULT NULL,
  `body` longtext NOT NULL,
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_comments_parent_id` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_comments_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_comments_post_id` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `comments` (`id`, `post_id`, `user_id`, `parent_id`, `body`, `is_approved`, `created_at`, `updated_at`) VALUES
('1', '1', '8', NULL, 'Earum voluptatem sed quasi temporibus. Et molestiae beatae fugiat et.', '0', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('2', '1', '8', NULL, 'Maxime et autem asperiores sunt ut. Unde et odio ut sit. Vitae consequatur aut dicta ipsum suscipit iusto. Atque eaque quis et voluptatem et corporis.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('3', '1', '8', NULL, 'Dignissimos laborum unde quia et sequi vero.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('4', '1', '1', '1', 'Saepe quas provident dignissimos soluta repudiandae vel. Distinctio laborum ducimus sed fugiat cupiditate dolorum quisquam. Voluptatibus maxime dolores eligendi cupiditate sequi itaque.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('5', '1', '4', '2', 'Perferendis ut iure et quis. Autem voluptate et rerum error quia. Numquam soluta distinctio deleniti error.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('6', '1', '4', '2', 'Aut consequuntur enim veniam ducimus rem animi et. Reprehenderit ipsa porro eligendi commodi eaque reprehenderit ea. Iure neque est et cumque. Necessitatibus aspernatur nihil voluptas numquam nostrum molestiae. Praesentium aliquam quos qui doloribus quidem quis totam.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('7', '1', '3', '3', 'Animi eius nisi at est doloribus voluptas. Illum sed nesciunt aut ut dolorem voluptas.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('8', '2', '6', NULL, 'Magni possimus exercitationem consectetur enim maxime assumenda.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('9', '2', '6', NULL, 'Nulla laudantium qui dolore ut.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('10', '2', '6', NULL, 'Error totam ea quia optio minima vel vel.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('11', '2', '6', NULL, 'Sed sequi id qui atque natus asperiores. Voluptatum accusamus quos voluptas molestiae. Totam voluptatibus asperiores et eum.', '0', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('12', '2', '6', NULL, 'Dolores ad vel laudantium in est sit. Occaecati sed perferendis eveniet voluptatem molestiae odit.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('13', '2', '6', NULL, 'Cumque dignissimos eveniet aspernatur voluptas et quis voluptas. Rerum temporibus consequatur est quia quis. Culpa unde voluptates impedit et. Cupiditate ut nisi aut rerum dignissimos impedit ducimus.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('14', '2', '3', '8', 'Dolores eaque est repellat dolorem esse. Et hic natus eligendi sed.', '1', '2026-06-17 10:27:49', '2026-06-17 10:27:49'),
('15', '2', '6', '9', 'Quia nostrum non molestiae optio dolorem cumque. Quaerat distinctio eius pariatur nesciunt in.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('16', '2', '6', '9', 'Et eos qui in ab. Debitis voluptatem quidem et illo.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('17', '2', '6', '9', 'Inventore fugiat ex corrupti blanditiis totam nobis. Veritatis qui fuga voluptatem facere eum ratione rerum. Rem aperiam nisi voluptas.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('18', '2', '15', '10', 'Sed harum quia blanditiis beatae voluptas doloremque. Earum qui animi cum aut rem et et. Explicabo odio fugit architecto architecto aut blanditiis omnis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('19', '2', '15', '10', 'Labore officia tempora rem excepturi consequatur doloribus debitis. Fugit vitae autem id repudiandae autem.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('20', '3', '1', NULL, 'Repellendus fugiat ea in aut aperiam molestiae sit.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('21', '3', '1', NULL, 'Saepe recusandae vero est eos est. Est quasi id id voluptatibus eveniet.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('22', '3', '1', NULL, 'Laudantium nostrum et doloribus at dolor eum enim. Voluptas suscipit iure illum optio animi. Qui et ipsa dolorum sequi tempora omnis voluptas cumque.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('23', '3', '1', NULL, 'Molestiae laboriosam aliquam quae ipsa aut. Pariatur et beatae autem voluptatibus ipsam porro dolore.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('24', '3', '1', NULL, 'Aut vitae harum dolores consectetur vel. Ut quibusdam est eos nemo. Nobis hic facere minus similique voluptatum. Rerum optio eum aut.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('25', '3', '5', '20', 'Ut repudiandae labore dolorem culpa sapiente saepe. Et delectus ducimus amet officiis animi. Est quasi nulla ab numquam cumque aut. Ipsum dolor vero totam voluptatem tenetur atque facere.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('26', '3', '13', '21', 'Repellendus sapiente dolore voluptates autem ipsa ex. Sequi autem similique natus ut beatae reiciendis. Et voluptatem dolor quod dicta molestias facere tempore. Vitae aspernatur at qui ut.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('27', '3', '13', '22', 'Repellendus aut pariatur ea placeat distinctio odit. Corrupti tenetur quae doloremque minima provident officia. Quo voluptates fuga voluptate voluptate. Neque ab nulla non omnis officia ut aut.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('28', '3', '13', '22', 'Nisi veniam occaecati vel et. Quos et vel et aut. Nobis tempora voluptas dolorem quasi soluta.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('29', '3', '13', '22', 'Voluptas qui quae soluta corrupti. Vel omnis similique soluta porro quia dolores. Placeat voluptatibus consequatur corrupti soluta molestiae numquam. Architecto perspiciatis et iure voluptatem reprehenderit ut aut.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('30', '4', '3', NULL, 'Inventore laboriosam voluptas qui consequuntur. Sit asperiores amet qui officiis molestiae et aut. Harum ratione rerum et dolores architecto reiciendis voluptate. Magnam modi odit ipsa vero. Eos ab id blanditiis ut sed.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('31', '4', '3', NULL, 'Aut rerum est non placeat.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('32', '4', '3', NULL, 'Accusamus est excepturi sit ut et. Est autem quia sint inventore qui sapiente recusandae officiis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('33', '4', '3', NULL, 'Praesentium consequatur consequatur magni atque officia dolores. Vitae placeat sit tempora perferendis. Aliquid officia et numquam dolores minima hic sed.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('34', '4', '3', NULL, 'Sequi accusantium fugit accusantium sint aliquid illum provident et.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('35', '4', '3', NULL, 'Voluptas deserunt totam aut.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('36', '4', '3', NULL, 'Cum laboriosam eum voluptates aliquid enim facilis. Voluptas maiores qui eveniet et quis provident. Reiciendis voluptatem non illo ut dolor nam recusandae beatae. Non aut maiores quod consequuntur. Neque ut voluptatum repellendus quis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('37', '4', '3', NULL, 'Expedita ut velit cum in inventore. Nesciunt est fuga est nemo. Voluptas perspiciatis illum at sunt. Animi amet nam consequatur perspiciatis esse aut qui. Autem tempora voluptatem fuga aut suscipit esse.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('38', '4', '16', '30', 'Et ea praesentium quae vel sed voluptatem placeat. Laudantium iste rerum ex. Esse reiciendis sed ullam aut illum. Ut ut delectus assumenda aut ea debitis saepe consequatur.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('39', '4', '12', '31', 'Neque rem autem recusandae optio. Consequatur voluptas sint ex iure. Ut enim totam aspernatur ipsam modi quasi est assumenda. Distinctio ullam rem cumque quod praesentium quas error.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('40', '4', '10', '32', 'Aperiam modi dolorem repellat et laborum corporis aspernatur. Aut at voluptas eum vero eveniet quibusdam. Et repellendus id odit occaecati minus ut. Qui nulla et modi non sapiente aut. Aut ut voluptatum ut velit non porro. Natus qui eius vitae voluptatem ut.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('41', '5', '6', NULL, 'Consequatur omnis rerum impedit. Ipsam iste expedita eum omnis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('42', '5', '6', NULL, 'Quod velit assumenda in excepturi delectus asperiores illo. Qui nihil perspiciatis et quidem deserunt sit laboriosam. Dolor sunt ad nam sunt et ipsa. Voluptate assumenda ut quidem quia sed aliquam ullam facere.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('43', '5', '6', NULL, 'Autem sit dolor fugit hic in modi incidunt excepturi. Perferendis rerum doloribus aliquid beatae repellendus dicta.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('44', '5', '6', NULL, 'Quia provident nobis explicabo quo facere quidem. Possimus illo in a veritatis perferendis. Dignissimos ducimus ipsam ea aut minus temporibus veritatis.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('45', '5', '6', NULL, 'Quibusdam minus veritatis atque a deleniti sequi. Voluptate repudiandae et corrupti. Earum labore reprehenderit exercitationem delectus tenetur vero. Sunt enim cumque nemo sapiente hic. In minima perferendis eius illum. Tenetur minus assumenda architecto rem eos ullam illum repellendus.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('46', '5', '6', NULL, 'Recusandae laborum hic in vel. Rerum voluptatibus impedit et aliquam similique.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('47', '5', '6', NULL, 'Ex iusto repudiandae esse nobis vel nulla in. Dolorem sequi dolor consequatur et magni repellendus. Quo perspiciatis porro voluptatem molestiae. Sint nostrum maiores eos omnis sed.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('48', '5', '6', NULL, 'Aut velit autem placeat tenetur. Vel et similique ab quis deserunt et quae.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('49', '5', '10', '41', 'Non deserunt ab dolorum ratione. Pariatur voluptas nemo magnam.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('50', '5', '16', '42', 'Et minus eaque eos dicta. Nihil laudantium architecto sint ea architecto. Dolores modi est dolor laboriosam. Ut accusantium cumque aperiam repellat fuga et. Excepturi sunt aut consequatur quia sunt. Quis consequuntur aut sit itaque.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('51', '5', '16', '42', 'Illum et laborum magnam incidunt. Atque impedit dolor illum. Officiis possimus commodi et quam optio blanditiis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('52', '5', '16', '42', 'Ex consectetur iusto ad voluptatibus cum mollitia reiciendis at. Sed qui reprehenderit quo quibusdam ut quas officiis aut.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('53', '5', '5', '43', 'Voluptate quae sint repellat quia. Maiores doloremque fugiat molestias nisi. Sit ducimus sit incidunt iste.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('54', '5', '5', '43', 'Exercitationem vel est sit in necessitatibus nulla. Voluptatum eum veniam accusamus delectus. Et quam sunt doloremque maxime quo tempora.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('55', '5', '5', '43', 'Rerum aut ipsam ut ut. Fugiat ut quisquam similique eius corrupti quia qui quos. Necessitatibus sint voluptatem voluptatem vel qui.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('56', '6', '8', NULL, 'Eius voluptate qui quam. Sit consequatur totam iste enim reprehenderit voluptatem deleniti voluptatem.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('57', '6', '8', NULL, 'Delectus possimus facilis rerum optio porro.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('58', '6', '8', NULL, 'Assumenda beatae ut reiciendis ducimus alias assumenda. Incidunt ut qui minus rem pariatur facilis velit. Sint qui enim voluptatem animi. Sed et et est vel suscipit. Aut dolorem pariatur repudiandae cumque aut. Distinctio voluptatem consequuntur quae dolores consectetur deleniti voluptate corrupti.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('59', '6', '13', '56', 'In odit quo molestiae et aliquam odit ullam eligendi.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('60', '6', '13', '56', 'Ab quas ea molestias suscipit sunt praesentium sed earum. Id dolor ut qui possimus ea reprehenderit.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('61', '6', '13', '56', 'Eum accusantium similique est veritatis culpa. Eum ipsum consequatur eum praesentium omnis. Voluptate aliquid dolore assumenda. Voluptas et optio sapiente praesentium natus.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('62', '6', '10', '57', 'Et repudiandae eveniet fugit debitis. Quae et quia rerum iusto mollitia. Cupiditate est aut delectus aspernatur necessitatibus harum cum consequuntur.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('63', '6', '6', '58', 'Esse aperiam ipsam non amet animi reprehenderit.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('64', '6', '6', '58', 'Quod eveniet aut est iste aut maxime. Libero sunt aliquam dolorem a id. Dicta minus aut aliquid voluptate placeat.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('65', '7', '5', NULL, 'Amet velit voluptatum ea consequatur dolore omnis. Aperiam in facere sit maxime nam. Aliquid enim quae et vitae.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('66', '7', '5', NULL, 'Nesciunt assumenda soluta et qui et. Totam numquam sed eos ipsam voluptates fugiat quo laudantium. Et vel et nisi dicta laudantium error occaecati velit.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('67', '7', '5', NULL, 'Molestiae aliquid tempora temporibus sapiente.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('68', '7', '5', NULL, 'Et recusandae id quis quidem inventore.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('69', '7', '5', NULL, 'Nisi molestias exercitationem consequatur ratione aperiam.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('70', '7', '5', NULL, 'Modi in excepturi nesciunt aut molestiae molestiae. Ipsa eos ea et sed vitae. Porro tempore atque sit sunt.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('71', '7', '5', NULL, 'Pariatur sed perspiciatis facere sed. Omnis porro id consequatur dolorum autem.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('72', '7', '5', '65', 'Tempore nulla consequatur omnis et odio nisi. Ut quia voluptatem aut molestiae aperiam. Repudiandae sit sint velit ut. Quia facere rerum nam est commodi. Est nemo consequuntur quas.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('73', '7', '9', '66', 'Laboriosam at id occaecati inventore reprehenderit perferendis. Quibusdam deserunt qui a natus quia. Perspiciatis molestias cum cumque. Molestiae nulla at et a aut qui et.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('74', '7', '6', '67', 'Minus omnis perspiciatis in incidunt sunt quae sed.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('75', '7', '6', '67', 'Quo repellat sint optio omnis deserunt.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('76', '8', '11', NULL, 'Est exercitationem cum corporis est deleniti. Minima earum distinctio iste tenetur voluptatibus illum. Saepe repellendus velit commodi cupiditate. Numquam dicta quasi placeat optio eaque. Ipsum nemo qui voluptatem ipsum. Quo qui rerum consequatur unde.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('77', '8', '11', NULL, 'Odit vitae quia est soluta. Eum ipsam vitae nisi asperiores laudantium. Quaerat ipsum quasi accusamus excepturi velit qui alias. Aut et harum autem quod et ut et rerum.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('78', '8', '11', NULL, 'Voluptas autem ut nesciunt sit pariatur id. Non reiciendis excepturi et qui. Velit possimus saepe est. Aliquam voluptates optio vero quidem. Ut voluptas quod voluptas debitis qui. Quia enim aspernatur distinctio quia dolores sed.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('79', '8', '11', NULL, 'Qui occaecati porro dolore ea corporis ratione dolores. Veritatis incidunt tempore adipisci perspiciatis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('80', '8', '11', NULL, 'Veniam quo non et maxime laboriosam vitae reiciendis quaerat. Velit exercitationem qui non quos distinctio sed. Qui eius non porro aspernatur perspiciatis magni sint.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('81', '8', '9', '76', 'Suscipit beatae ut est earum dolorum vel.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('82', '8', '15', '77', 'Vero voluptates sed sit consequuntur quo. Quia est minima vitae est mollitia ratione. Atque sit iste fugiat numquam. Corporis est accusantium rerum assumenda. Adipisci itaque voluptas magni at voluptas aut sit sint. Reprehenderit maxime facere dolor.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('83', '8', '4', '78', 'Laudantium iste sit sit. Pariatur unde odio numquam. Expedita cumque molestiae et consequatur recusandae aspernatur maxime.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('84', '9', '13', NULL, 'Quia iure delectus quis deserunt consectetur qui beatae. Ut esse adipisci facere qui hic. Facilis dicta reiciendis ut.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('85', '9', '13', NULL, 'Nihil placeat aut accusantium repellat. Qui error in ab exercitationem qui quia ab. Et error rerum dignissimos molestiae.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('86', '9', '13', NULL, 'Vel enim ut repellat facere explicabo neque aut. Qui delectus aut fuga enim quia.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('87', '9', '13', NULL, 'Illum aspernatur magnam aut repellat debitis. Quos odit eos amet rerum quis. Neque placeat sapiente dignissimos voluptatum. Libero a id quod unde voluptas consequatur. Sit iste dolores enim eum mollitia illum nisi.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('88', '9', '13', NULL, 'Quaerat harum molestiae et recusandae laborum incidunt dolores. Est in alias repudiandae assumenda.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('89', '9', '13', NULL, 'Fuga eligendi unde cum sit porro veritatis. Similique dolores totam voluptas autem et. Vitae mollitia tenetur vero corporis numquam harum. Enim mollitia unde quo repellat culpa perspiciatis temporibus. Enim amet quibusdam veritatis eius.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('90', '9', '11', '84', 'Debitis et voluptates quae quibusdam ducimus. Recusandae debitis laudantium quia non. Sed inventore ab veritatis. Accusantium ipsa quis veniam asperiores. Distinctio architecto minima facere sunt.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('91', '9', '13', '85', 'Vero aspernatur voluptatum sint nesciunt neque quo deleniti. Laudantium fugiat excepturi qui blanditiis. Libero dignissimos itaque id numquam qui ad aut. Non molestias voluptates quo ipsam nemo quo. Voluptatem odit velit unde repudiandae praesentium et velit. Dolorem tempore minus enim ex et odit suscipit.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('92', '9', '4', '86', 'Tempore perspiciatis neque qui. Enim omnis dolor quia et ut reiciendis. Facere saepe neque accusamus. Aut voluptatem voluptates error id animi sapiente.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('93', '10', '7', NULL, 'Nihil est soluta aliquid quia inventore repudiandae distinctio. Eius nihil earum quia assumenda qui quibusdam. Ipsum fugiat aliquam deserunt ipsam commodi illum veniam. Nam ut molestiae non.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('94', '10', '7', NULL, 'Sapiente omnis vero culpa natus soluta et rerum. Officiis iusto et corrupti doloremque id eum sit. Qui est labore officia dolores ut. Vero et maxime ipsum animi qui odit.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('95', '10', '7', NULL, 'Voluptas id quisquam rerum necessitatibus aut aut saepe. Et libero accusantium repellendus magni et expedita. Aut deserunt adipisci voluptatem cupiditate ex voluptatem necessitatibus. Non officiis saepe esse tenetur sunt dicta sit. Iure culpa et nulla distinctio. Magni quas placeat quod.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('96', '10', '7', NULL, 'Earum qui ut rerum et. Rem et ut molestias. Ratione alias animi impedit.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('97', '10', '7', NULL, 'Quis quo dignissimos eveniet tenetur animi. Accusantium ipsa in qui rem.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('98', '10', '7', NULL, 'Qui minima nesciunt et blanditiis quibusdam. Nulla sequi reprehenderit expedita assumenda alias. Molestiae cupiditate voluptate fugiat ullam aut illum deleniti. Laborum doloremque dolores et voluptatibus laborum qui.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('99', '10', '7', NULL, 'Sit unde voluptas omnis aperiam. Et temporibus hic soluta vitae alias. Deserunt sunt quo repellat. Maiores nostrum sed harum in.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('100', '10', '8', '93', 'Quia totam nihil nostrum id in quia aut. Minima aut maxime est non assumenda aperiam qui sapiente. Ut illum laboriosam quo repudiandae veritatis architecto consequatur id.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('101', '10', '14', '94', 'Esse voluptatem voluptatum adipisci ab. Nisi quasi sit iure quod.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('102', '10', '14', '94', 'Rerum repellat nobis neque ut id amet. Quis non ratione exercitationem est. Ad unde iusto error dolorum est labore. Voluptatem architecto expedita qui laudantium dolorem vel. Ipsum beatae non occaecati tempora voluptatem maxime architecto.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('103', '10', '5', '95', 'Eos nemo quaerat facere fugit mollitia atque dolorem. Sit commodi in unde impedit aut eum quia magnam. Animi facilis sed voluptatem qui.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('104', '10', '5', '95', 'Praesentium amet dolor ut nisi dolores sit. Suscipit voluptatum amet commodi voluptates et ex ad.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('105', '10', '5', '95', 'Et quibusdam molestiae suscipit. Facilis perferendis non natus rem culpa. Aspernatur sequi et repudiandae facere corporis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('106', '11', '8', NULL, 'Similique nam molestias unde praesentium. Ad sapiente sit rerum libero sint et laborum.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('107', '11', '8', NULL, 'Expedita aut dicta ut. Aut voluptatum voluptatem est eum. Fugit vel ut aliquam enim qui.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('108', '11', '8', NULL, 'Pariatur expedita maiores voluptas aut incidunt. Quaerat impedit modi et.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('109', '11', '8', NULL, 'Quibusdam hic ab voluptatum. Voluptate ad ipsam iste est aut voluptatem deserunt. Maxime fugit vel quae.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('110', '11', '8', NULL, 'Est sunt eos aliquid est. Magnam voluptates sapiente et veritatis. Numquam et quia deserunt autem vitae magni. Cum aliquid tempora et voluptas exercitationem.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('111', '11', '8', NULL, 'Soluta iusto sit unde porro. Excepturi rem atque officia et reiciendis voluptas. Laboriosam numquam et facilis impedit dolorem tenetur.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('112', '11', '8', NULL, 'Ut minima quia quis sequi et voluptatibus rerum. Assumenda rerum voluptate nemo aut qui. Qui minus eaque maxime delectus.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('113', '11', '16', '106', 'Sit labore quisquam deserunt eaque tenetur iusto similique. Aut aut eligendi et nobis est voluptatibus vitae at. Perspiciatis labore quia est et quibusdam.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('114', '11', '16', '106', 'Vel consequatur vero quo molestiae incidunt. Accusantium numquam architecto dicta similique quo error doloremque. Illum aut tenetur omnis neque eligendi unde.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('115', '11', '16', '106', 'Omnis fugit optio deserunt qui.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('116', '11', '14', '107', 'Soluta et voluptatum repellendus beatae. Unde ut eos earum est doloribus quaerat dignissimos. Cupiditate voluptatibus beatae enim aut eos.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('117', '11', '14', '107', 'Beatae minus nostrum neque facilis ab. Quam repellendus numquam illum ut.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('118', '11', '14', '107', 'Asperiores commodi deleniti sequi dolorem. Explicabo maiores quia ex corporis. Iste sint ut magnam.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('119', '11', '2', '108', 'Quam dolorum maxime accusamus autem dolorem id illo. Numquam rerum quo a quis totam numquam in. Iure quia et repellat occaecati sed.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('120', '12', '16', NULL, 'Modi quam neque aut iste impedit sint. Quasi officia autem eius ipsa. Aut et id reiciendis numquam earum quia.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('121', '12', '16', NULL, 'Explicabo est eveniet repellat dolorem odio deserunt tempora. Alias sed sit dolorem sed alias aspernatur quisquam. Fugiat qui eveniet deserunt. Voluptatibus quia libero accusamus nobis error eligendi. Quia voluptas sapiente quas officia consectetur eligendi.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('122', '12', '16', NULL, 'Ut natus ea ipsam non. Officiis eaque ut molestiae rerum vero rem et sapiente. Nemo molestiae voluptas minus fuga aut nisi. Veniam deserunt aut ab inventore sunt praesentium dolorem.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('123', '12', '9', '120', 'Excepturi ea velit quis officia tenetur. Aperiam adipisci molestias aut. Sunt sed iste nostrum et ad expedita. Reprehenderit nam non rerum hic quibusdam dolorum assumenda. Molestias aliquid et tempore molestiae corporis cumque.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('124', '12', '9', '120', 'Quos vero consequuntur et ratione ipsa.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('125', '12', '9', '120', 'Cupiditate sint sed ea nisi saepe delectus. Deserunt repellendus autem eos. Architecto dolores similique reprehenderit porro facilis. Laudantium provident occaecati earum natus.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('126', '12', '7', '121', 'Consequatur dolore incidunt recusandae delectus nemo. Odit nihil aut voluptatem eaque. Ad consequatur autem saepe hic.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('127', '12', '8', '122', 'Quia quis velit sunt inventore fugit necessitatibus. Sapiente ipsa cupiditate corrupti non itaque.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('128', '12', '8', '122', 'Esse ut iste consectetur dolorem fugiat.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('129', '12', '8', '122', 'Architecto et ipsum error repellat. Excepturi doloribus in ducimus et adipisci adipisci. Voluptas non ut corrupti facilis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('130', '13', '6', NULL, 'Et nobis quos est rerum. Impedit sit error id cum odit enim aliquid.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('131', '13', '6', NULL, 'Pariatur optio molestiae fugit repudiandae maxime id maiores. Nihil sint occaecati a error. Ipsum ratione molestiae sapiente totam.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('132', '13', '6', NULL, 'Repellat modi quia est voluptatem et nihil omnis. Reiciendis saepe aliquam sed qui voluptatem. Eligendi et qui repudiandae earum nihil.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('133', '13', '6', NULL, 'Numquam magnam a quae eius alias. Est quod eos nemo blanditiis quia laboriosam.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('134', '13', '10', '130', 'Quas sit enim ut nihil et. Occaecati est repellendus adipisci a. Enim quo quaerat qui odit.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('135', '13', '10', '130', 'Commodi voluptas rerum qui ipsam earum quae. Praesentium iusto tempora reiciendis asperiores.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('136', '13', '7', '131', 'Odio aliquam id voluptatem sit voluptatem qui. Quis quidem magni enim et dolorem maxime. Rerum unde odio in nam.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('137', '13', '7', '131', 'Excepturi omnis repellat quisquam quia reiciendis et et facere. Illo qui et nulla. Rem nam sunt vel ex. Magni nihil aut in aperiam et. Ad vero qui ad maxime.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('138', '13', '13', '132', 'Quo quaerat ipsa deleniti sit quis ducimus. Voluptatem et molestiae voluptatem quo. Ipsa quia vero ducimus aut dolor. Nesciunt eum esse sit enim similique voluptatem. Et est et aut. Ex aliquam qui omnis non in quis omnis.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('139', '13', '13', '132', 'Sequi ea sequi magni tempore voluptatem quas voluptatem et. Omnis facere quis voluptatum voluptate aut velit voluptatum.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('140', '14', '11', NULL, 'Provident odit velit excepturi inventore. Saepe quia accusantium aspernatur.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('141', '14', '11', NULL, 'Voluptas ullam cupiditate omnis nihil error impedit est aut. Aliquid vel odit ipsam omnis.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('142', '14', '11', NULL, 'Ut libero debitis velit ratione voluptas exercitationem. Praesentium quae dolor eius. Repudiandae voluptatem qui consequuntur et modi sunt et dolores. Dolor et amet ut voluptates eveniet quia ex quae. Voluptates et voluptatem tempore adipisci aliquid nobis cum.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('143', '14', '11', NULL, 'Itaque harum aut ut ut. Sit non repellat iusto quia molestiae unde.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('144', '14', '15', '140', 'Et dolorem voluptatem est voluptatem possimus quasi possimus ullam. Et voluptatibus velit quia. Sit maxime non nihil molestiae ut animi laboriosam.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('145', '14', '15', '141', 'Consequuntur officia nihil minima ullam et. Iusto ad velit dignissimos alias tempore.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('146', '14', '15', '141', 'Alias quia esse quo est omnis similique quia minima. Accusamus vero molestias nesciunt provident eveniet. Dolorum perferendis qui ad dignissimos.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('147', '14', '7', '142', 'Laudantium eos voluptatum est reprehenderit vel. Mollitia nihil velit est nesciunt beatae. Praesentium cumque eos earum cupiditate autem. Est occaecati vero quibusdam est unde illo sed. Ex eos impedit sapiente.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('148', '14', '7', '142', 'Similique saepe in similique quia.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('149', '14', '7', '142', 'Saepe tempore est et est error.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('150', '15', '11', NULL, 'Expedita et asperiores recusandae quis est. Iusto qui eligendi est at nisi dolores rerum quae. Incidunt corrupti nihil omnis eum ullam sed ex. Aut tempora sequi perferendis iusto.', '0', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('151', '15', '11', NULL, 'Quia laudantium accusamus nam ab dignissimos quas. Delectus vel consequatur ut placeat sint. Maiores voluptatem molestias error. Sequi doloribus saepe quo quasi ipsum.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('152', '15', '11', NULL, 'Voluptatem et sequi ullam excepturi. Sequi dolores excepturi qui et.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('153', '15', '11', NULL, 'Eveniet iure facere sequi accusantium consequuntur.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('154', '15', '8', '150', 'Pariatur dicta deleniti illum voluptatem ut officiis a. Architecto id adipisci voluptatibus aut. Dolor nobis accusantium hic ipsa.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('155', '15', '8', '150', 'Et facere sapiente excepturi id rem autem porro voluptate. Rem sit eligendi reiciendis ducimus. Deleniti et et velit ad qui. Quia et dicta et molestias dolor. Minima ut facilis nesciunt incidunt placeat aspernatur enim. Dicta et veritatis suscipit et delectus et labore.', '1', '2026-06-17 10:27:50', '2026-06-17 10:27:50'),
('156', '15', '13', '151', 'Et laboriosam ad est nemo.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('157', '15', '10', '152', 'Accusantium ducimus veritatis at quas quisquam sed. Modi cupiditate laudantium quo dolore at quia harum quo. In nostrum similique voluptatem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('158', '15', '10', '152', 'Et est vel modi ullam. In iure ea aut distinctio id temporibus quis. Sed in nostrum iusto corrupti. Enim officia quam odio saepe.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('159', '16', '1', NULL, 'Voluptate ratione necessitatibus nesciunt vero voluptatem amet. Fugiat a sit ut consequatur reprehenderit eligendi.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('160', '16', '1', NULL, 'Et libero esse distinctio labore iusto facilis. Omnis quaerat distinctio aliquam minima ipsam. Est iure dolorum provident est ut ea. Molestiae dolorem quo fugit vero ut quam. Illo sit aliquid quia sed earum aliquid neque. Animi omnis culpa voluptatem ea mollitia.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('161', '16', '1', NULL, 'Reprehenderit alias est maiores consequuntur natus.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('162', '16', '1', NULL, 'Quis voluptatem eos atque dolor ut. Praesentium eius voluptatem quaerat enim. In nemo nostrum dolorem necessitatibus voluptas tempore suscipit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('163', '16', '1', NULL, 'In non officiis quod sed dolore.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('164', '16', '1', NULL, 'Aspernatur ullam quis dolorem porro repellendus. Veniam fugit est molestias ipsam voluptatem quam ut.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('165', '16', '1', '159', 'Placeat quo eos et. Commodi temporibus repellendus at quasi dolorem corporis.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('166', '16', '1', '159', 'Beatae est aut earum sit.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('167', '16', '1', '159', 'Molestias pariatur qui iusto totam. Ipsum qui error dolorem at quae eligendi. Quod officiis ut molestias ex.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('168', '16', '15', '160', 'Adipisci eligendi et est deserunt repudiandae. Ea voluptas qui temporibus laborum aut tempore magni. Nihil mollitia placeat commodi.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('169', '16', '15', '160', 'Est qui magnam impedit delectus occaecati cupiditate ut. Iure et maxime cupiditate non sed molestias quis soluta. Blanditiis ut assumenda aliquam quae ut perferendis.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('170', '16', '15', '160', 'Consequatur voluptatem dolore quis magnam eum velit deleniti. Corrupti qui vel est sint sunt architecto illo.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('171', '16', '1', '161', 'In est dolorum quia. Similique quia eius in facilis voluptas esse. Nesciunt earum incidunt enim velit.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('172', '16', '1', '161', 'Incidunt doloremque quo dignissimos sed eum voluptates corrupti. Vero nemo quia quam a nam.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('173', '17', '3', NULL, 'Voluptatum corporis est earum autem sit. Perspiciatis reiciendis modi non totam voluptatem exercitationem. Reprehenderit nisi cum placeat excepturi. Repellat libero eligendi dolorem velit quia in.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('174', '17', '3', NULL, 'Expedita aut consequatur et accusantium. Aperiam est voluptatum qui quis. Et molestias nostrum ut fuga.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('175', '17', '3', NULL, 'Voluptatem debitis velit autem eum. Ut et illo in eligendi est aliquid.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('176', '17', '3', NULL, 'Ipsam praesentium omnis repellat qui quia dolor ducimus fugiat. Aperiam expedita iure voluptatem ratione id suscipit. Nam tenetur non consequatur dolor repellat natus. Omnis pariatur nemo quos totam commodi voluptate in.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('177', '17', '11', '173', 'Consequatur maxime sunt ut. Enim vel voluptatum odit.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('178', '17', '15', '174', 'Eos unde quis voluptate sit. Veritatis voluptatem aliquid cum quo. Quia laboriosam necessitatibus dolores ratione aliquam dolor quasi eos.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('179', '17', '15', '174', 'Amet magnam consequatur provident natus tempore assumenda sapiente corrupti.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('180', '17', '15', '174', 'Alias id dignissimos voluptatem odio hic nihil. Et corrupti debitis aut reprehenderit expedita et voluptas. Numquam quis quidem est. Saepe perferendis dolor est doloremque voluptas vitae quidem. Rerum dolores magnam vel suscipit dolores in optio. Quae earum id eius et nobis.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('181', '17', '13', '175', 'Totam rerum culpa neque officiis quia atque. Dignissimos excepturi voluptates ullam minima quaerat. Velit unde dolorem voluptatem quod ratione. Animi nostrum distinctio et ut voluptatum ea nihil.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('182', '17', '13', '175', 'Iste ut totam cumque esse autem. Qui enim dolores itaque laborum rerum quisquam est.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('183', '18', '16', NULL, 'Maxime et ipsam dolores et sed. Repudiandae fugiat laboriosam magnam dolorem aut omnis delectus. Quam ut ducimus nisi quis quam.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('184', '18', '16', NULL, 'Et iste at voluptatibus sed est deleniti. Quisquam itaque quis itaque asperiores deleniti amet qui et. Sit eum ut quas labore ipsum neque. Magnam ex tenetur velit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('185', '18', '1', '183', 'Earum voluptatem nostrum vero deserunt fugiat repudiandae error. Rerum nesciunt placeat alias est eaque consequatur sed. Beatae fuga et a corrupti.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('186', '18', '1', '183', 'Ut culpa magni praesentium consequuntur ut fugit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('187', '18', '5', '184', 'Modi alias rerum consequatur iste. Iste quasi nemo ut voluptatem voluptates et ex.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('188', '19', '4', NULL, 'Deserunt error error optio ducimus. Vero impedit qui doloremque. Mollitia possimus dolores enim eum vero et distinctio.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('189', '19', '4', NULL, 'Ipsum consequatur ipsum quaerat laudantium maxime. Laboriosam dolor sapiente quisquam doloribus. Et consequuntur eaque quam voluptatem esse laborum.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('190', '19', '4', NULL, 'Sint saepe ut maxime qui rerum officiis. Rerum vitae maxime aspernatur aliquid aspernatur.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('191', '19', '4', NULL, 'Temporibus dolor alias modi explicabo. Nesciunt excepturi vel voluptas expedita rerum earum. Et enim qui esse nihil iste beatae optio.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('192', '19', '4', NULL, 'Cumque tempora repellendus ut nostrum ab quos. Dignissimos eum ducimus architecto eius aliquam non fuga nulla. Sequi mollitia et similique aut. Qui fuga ut voluptatibus illo.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('193', '19', '4', NULL, 'Officiis debitis illum maxime. Beatae ipsa impedit omnis sunt dignissimos. Incidunt autem repellat et est nobis sed commodi et. Voluptatem maiores cupiditate enim maiores sapiente.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('194', '19', '15', '188', 'Dolor sit accusantium autem unde. Fuga dolor voluptatem aut assumenda aspernatur. Quod placeat tenetur et sit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('195', '19', '15', '188', 'Deserunt eos explicabo velit dolorem veritatis voluptatum. Laborum alias est aut iusto et sunt ducimus.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('196', '19', '15', '189', 'Sapiente praesentium quia magni. Dolore qui sed doloremque quas magnam voluptatem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('197', '19', '15', '189', 'Labore perferendis dolores et aut aut. Est nostrum animi eum vitae sint velit quae. Est quam quo minus ab consequuntur nihil sit numquam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('198', '19', '14', '190', 'Unde aliquam esse animi eos vel iste sint. Omnis vitae sed nemo modi perferendis porro. Et eum laboriosam labore mollitia assumenda qui explicabo. Quaerat harum nostrum illum eos dolorem quidem quibusdam. Facilis ut quo sit quas laborum.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('199', '20', '10', NULL, 'Sint qui est ab pariatur et sit nulla. Expedita eos nesciunt aut ullam voluptas perferendis et dolorum. Incidunt accusantium numquam facere ut. Necessitatibus modi odio numquam in et.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('200', '20', '10', NULL, 'Sed iure enim non sit. Aliquid facere et sunt quisquam qui.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51');

INSERT INTO `comments` (`id`, `post_id`, `user_id`, `parent_id`, `body`, `is_approved`, `created_at`, `updated_at`) VALUES
('201', '20', '10', NULL, 'Eum non et ullam natus voluptatem doloribus corporis. Placeat nam tempore ipsa ex. Ex ducimus debitis nesciunt voluptas.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('202', '20', '10', NULL, 'Ut et cumque id distinctio est. Illum et asperiores culpa porro voluptatum voluptates sed eum. Fugiat illum molestiae quam sit. Alias facilis distinctio quam qui aperiam id omnis sit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('203', '20', '10', NULL, 'Recusandae unde dolorem asperiores quaerat. Eum cumque culpa enim placeat beatae eveniet quod.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('204', '20', '10', NULL, 'Necessitatibus dolor tempora illo dignissimos dolores sint reiciendis. Sit soluta officia ut vel eveniet numquam maiores.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('205', '20', '10', NULL, 'Vel et adipisci voluptas dolores ducimus quisquam. Ad magnam natus saepe consequatur qui iusto.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('206', '20', '10', NULL, 'Officia cupiditate dignissimos eaque sit. Vero eaque veniam totam qui sed.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('207', '20', '16', '199', 'Vitae voluptatem ipsum est magnam aspernatur autem non. Beatae magnam sit aut et ut sunt commodi.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('208', '20', '16', '199', 'Nisi optio inventore commodi sed ratione hic.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('209', '20', '16', '199', 'Libero occaecati adipisci explicabo eum eveniet. Voluptatem voluptatibus itaque voluptatem omnis veniam. Est corrupti eum tempora quisquam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('210', '20', '16', '200', 'Ad aut fuga quaerat et. Harum excepturi eum quibusdam est sit eos adipisci. Omnis qui optio alias nemo velit rem placeat.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('211', '20', '16', '200', 'Ipsum qui ab a consequatur et eum quos. Asperiores aliquam architecto voluptatem tenetur magni. Et nesciunt sunt quia beatae vel eligendi. Quia autem vitae quaerat beatae et tenetur eum. Optio ad quas saepe animi.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('212', '20', '3', '201', 'Ullam expedita magni exercitationem exercitationem eos animi neque. Ipsum consequatur non molestiae minima qui sed. Et et ducimus esse ab asperiores et. Sed reiciendis numquam molestias qui quasi ratione vero. Beatae minus qui excepturi eum eius dolores.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('213', '20', '3', '201', 'Eum fugit eligendi ut. Quisquam illo voluptatem architecto et eveniet.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('214', '20', '3', '201', 'Est in ullam architecto amet sint sapiente.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('215', '41', '1', NULL, 'best product', '0', '2026-06-17 11:50:01', '2026-06-17 11:50:01'),
('216', '43', '1', NULL, 'gfghfhmgkj', '0', '2026-06-17 11:58:57', '2026-06-17 11:58:57');

-- ──────────────────────────────────────────────────────────
-- Table: `coupons`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `coupons`;
CREATE TABLE `coupons` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'percentage',
  `value` decimal(10,2) NOT NULL,
  `min_order_amount` decimal(10,2) NOT NULL DEFAULT 0,
  `max_uses` bigint DEFAULT NULL,
  `used_count` bigint NOT NULL DEFAULT 0,
  `starts_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `coupons_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `coupons` (`id`, `code`, `type`, `value`, `min_order_amount`, `max_uses`, `used_count`, `starts_at`, `expires_at`, `is_active`, `created_at`, `updated_at`) VALUES
('1', 'T70QHFLG', 'percentage', '50', '100', '405', '0', '2026-06-05 10:27:52', '2026-09-08 10:27:52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('2', 'QTX80IW3', 'fixed', '164', '100', '161', '0', '2026-05-30 10:27:52', '2026-07-19 10:27:52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('3', 'QF1YEES2', 'fixed', '457', '0', '221', '0', '2026-05-21 10:27:52', '2026-08-21 10:27:52', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('4', 'YXAJ0NRZ', 'percentage', '29', '0', '472', '0', '2026-05-28 10:27:52', '2026-08-15 10:27:52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('5', 'UOPCSMTR', 'fixed', '84', '0', '418', '0', '2026-05-20 10:27:52', '2026-07-25 10:27:52', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('6', '1ACIUKO5', 'fixed', '498', '200', '45', '0', '2026-06-05 10:27:52', '2026-08-26 10:27:52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('7', 'VRXLF7VS', 'fixed', '457', '100', '260', '0', '2026-06-12 10:27:52', '2026-08-04 10:27:52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('8', 'DBJ63DB3', 'percentage', '27', '200', NULL, '0', '2026-06-17 10:27:52', '2026-08-09 10:27:52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('9', 'N98DIL5V', 'fixed', '451', '50', '406', '0', '2026-06-09 10:27:52', '2026-08-15 10:27:52', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('10', '7LVWY4ZA', 'percentage', '45', '0', '136', '0', '2026-06-06 10:27:52', '2026-07-20 10:27:52', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('11', 'SAVE10', 'percentage', '10', '100', NULL, '0', NULL, NULL, '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('12', 'FLAT50', 'fixed', '50', '200', NULL, '0', NULL, NULL, '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52');

-- ──────────────────────────────────────────────────────────
-- Table: `failed_jobs`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`, `queue`, `failed_at`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────────────────────────────────────────
-- Table: `job_batches`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` bigint NOT NULL,
  `pending_jobs` bigint NOT NULL,
  `failed_jobs` bigint NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` longtext DEFAULT NULL,
  `cancelled_at` bigint DEFAULT NULL,
  `created_at` bigint NOT NULL,
  `finished_at` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sqlite_autoindex_job_batches_1` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────────────────────────────────────────
-- Table: `jobs`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` bigint NOT NULL,
  `reserved_at` bigint DEFAULT NULL,
  `available_at` bigint NOT NULL,
  `created_at` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
('1', 'notifications', '{"uuid":"a6f96cf4-3040-4320-85c2-0f74859beb91","displayName":"App\\Listeners\\SendOrderConfirmationEmail","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"deleteWhenMissingModels":false,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":28:{s:5:\"class\";s:40:\"App\\Listeners\\SendOrderConfirmationEmail\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:22:\"App\\Events\\OrderPlaced\":1:{s:5:\"order\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:16:\"App\\Models\\Order\";s:2:\"id\";i:28;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlite\";s:15:\"collectionClass\";N;}}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:23:\"deleteWhenMissingModels\";b:0;s:14:\"shouldBeUnique\";b:0;s:29:\"shouldBeUniqueUntilProcessing\";b:0;s:8:\"uniqueId\";N;s:9:\"uniqueFor\";N;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:12:\"messageGroup\";N;s:12:\"deduplicator\";N;s:13:\"debounceOwner\";s:0:\"\";s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}","batchId":null},"createdAt":1781695868,"delay":null}', '0', NULL, '1781695868', '1781695868'),
('2', 'notifications', '{"uuid":"8ca5b14d-1b8b-4448-ac8c-94ab4688f32c","displayName":"App\\Listeners\\SendOrderConfirmationEmail","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"deleteWhenMissingModels":false,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":28:{s:5:\"class\";s:40:\"App\\Listeners\\SendOrderConfirmationEmail\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:22:\"App\\Events\\OrderPlaced\":1:{s:5:\"order\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:16:\"App\\Models\\Order\";s:2:\"id\";i:28;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlite\";s:15:\"collectionClass\";N;}}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:23:\"deleteWhenMissingModels\";b:0;s:14:\"shouldBeUnique\";b:0;s:29:\"shouldBeUniqueUntilProcessing\";b:0;s:8:\"uniqueId\";N;s:9:\"uniqueFor\";N;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:12:\"messageGroup\";N;s:12:\"deduplicator\";N;s:13:\"debounceOwner\";s:0:\"\";s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}","batchId":null},"createdAt":1781695868,"delay":null}', '0', NULL, '1781695868', '1781695868'),
('3', 'default', '{"uuid":"42662c32-f715-4f07-96b7-b8c81bad2271","displayName":"App\\Jobs\\ProcessOrder","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":3,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":60,"retryUntil":null,"deleteWhenMissingModels":false,"data":{"commandName":"App\\Jobs\\ProcessOrder","command":"O:21:\"App\\Jobs\\ProcessOrder\":2:{s:5:\"order\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:16:\"App\\Models\\Order\";s:2:\"id\";i:28;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlite\";s:15:\"collectionClass\";N;}s:5:\"delay\";O:25:\"Illuminate\\Support\\Carbon\":3:{s:4:\"date\";s:26:\"2026-06-17 11:32:08.555239\";s:13:\"timezone_type\";i:3;s:8:\"timezone\";s:3:\"UTC\";}}","batchId":null},"createdAt":1781695868,"delay":60}', '0', NULL, '1781695928', '1781695868'),
('4', 'notifications', '{"uuid":"9dad5528-bc70-4f7d-8964-9be0c4c67297","displayName":"App\\Listeners\\SendOrderConfirmationEmail","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"deleteWhenMissingModels":false,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":28:{s:5:\"class\";s:40:\"App\\Listeners\\SendOrderConfirmationEmail\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:22:\"App\\Events\\OrderPlaced\":1:{s:5:\"order\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:16:\"App\\Models\\Order\";s:2:\"id\";i:29;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlite\";s:15:\"collectionClass\";N;}}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:23:\"deleteWhenMissingModels\";b:0;s:14:\"shouldBeUnique\";b:0;s:29:\"shouldBeUniqueUntilProcessing\";b:0;s:8:\"uniqueId\";N;s:9:\"uniqueFor\";N;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:12:\"messageGroup\";N;s:12:\"deduplicator\";N;s:13:\"debounceOwner\";s:0:\"\";s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}","batchId":null},"createdAt":1781699103,"delay":null}', '0', NULL, '1781699103', '1781699103'),
('5', 'notifications', '{"uuid":"2d541ba7-bf67-435f-8201-b2f4ef3538d0","displayName":"App\\Listeners\\SendOrderConfirmationEmail","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":null,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":null,"retryUntil":null,"deleteWhenMissingModels":false,"data":{"commandName":"Illuminate\\Events\\CallQueuedListener","command":"O:36:\"Illuminate\\Events\\CallQueuedListener\":28:{s:5:\"class\";s:40:\"App\\Listeners\\SendOrderConfirmationEmail\";s:6:\"method\";s:6:\"handle\";s:4:\"data\";a:1:{i:0;O:22:\"App\\Events\\OrderPlaced\":1:{s:5:\"order\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:16:\"App\\Models\\Order\";s:2:\"id\";i:29;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlite\";s:15:\"collectionClass\";N;}}}s:5:\"tries\";N;s:13:\"maxExceptions\";N;s:7:\"backoff\";N;s:10:\"retryUntil\";N;s:7:\"timeout\";N;s:13:\"failOnTimeout\";b:0;s:17:\"shouldBeEncrypted\";b:0;s:23:\"deleteWhenMissingModels\";b:0;s:14:\"shouldBeUnique\";b:0;s:29:\"shouldBeUniqueUntilProcessing\";b:0;s:8:\"uniqueId\";N;s:9:\"uniqueFor\";N;s:3:\"job\";N;s:10:\"connection\";N;s:5:\"queue\";N;s:12:\"messageGroup\";N;s:12:\"deduplicator\";N;s:13:\"debounceOwner\";s:0:\"\";s:5:\"delay\";N;s:11:\"afterCommit\";N;s:10:\"middleware\";a:0:{}s:7:\"chained\";a:0:{}s:15:\"chainConnection\";N;s:10:\"chainQueue\";N;s:19:\"chainCatchCallbacks\";N;}","batchId":null},"createdAt":1781699103,"delay":null}', '0', NULL, '1781699103', '1781699103'),
('6', 'default', '{"uuid":"ad67e07f-ae1f-40cb-91d5-124aafb5d78d","displayName":"App\\Jobs\\ProcessOrder","job":"Illuminate\\Queue\\CallQueuedHandler@call","maxTries":3,"maxExceptions":null,"failOnTimeout":false,"backoff":null,"timeout":60,"retryUntil":null,"deleteWhenMissingModels":false,"data":{"commandName":"App\\Jobs\\ProcessOrder","command":"O:21:\"App\\Jobs\\ProcessOrder\":2:{s:5:\"order\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:16:\"App\\Models\\Order\";s:2:\"id\";i:29;s:9:\"relations\";a:0:{}s:10:\"connection\";s:6:\"sqlite\";s:15:\"collectionClass\";N;}s:5:\"delay\";O:25:\"Illuminate\\Support\\Carbon\":3:{s:4:\"date\";s:26:\"2026-06-17 12:26:03.866836\";s:13:\"timezone_type\";i:3;s:8:\"timezone\";s:3:\"UTC\";}}","batchId":null},"createdAt":1781699103,"delay":60}', '0', NULL, '1781699163', '1781699103');

-- ──────────────────────────────────────────────────────────
-- Table: `migrations`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
('1', '0001_01_01_000000_create_users_table', '1'),
('2', '0001_01_01_000001_create_cache_table', '1'),
('3', '0001_01_01_000002_create_jobs_table', '1'),
('4', '2026_06_17_094449_create_permission_tables', '1'),
('5', '2026_06_17_094547_add_fields_to_users_table', '1'),
('6', '2026_06_17_094547_create_categories_table', '1'),
('7', '2026_06_17_094547_create_profiles_table', '1'),
('8', '2026_06_17_094548_create_cart_items_table', '1'),
('9', '2026_06_17_094548_create_comments_table', '1'),
('10', '2026_06_17_094548_create_coupons_table', '1'),
('11', '2026_06_17_094548_create_order_items_table', '1'),
('12', '2026_06_17_094548_create_orders_table', '1'),
('13', '2026_06_17_094548_create_posts_table', '1'),
('14', '2026_06_17_094548_create_products_table', '1'),
('15', '2026_06_17_094548_create_taggables_table', '1'),
('16', '2026_06_17_094548_create_tags_table', '1'),
('17', '2026_06_17_094549_create_reviews_table', '1'),
('18', '2026_06_17_112434_create_notifications_table', '2');

-- ──────────────────────────────────────────────────────────
-- Table: `model_has_permissions`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint NOT NULL,
  PRIMARY KEY (`permission_id`, `model_type`, `model_id`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`, `model_type`),
  UNIQUE KEY `sqlite_autoindex_model_has_permissions_1` (`permission_id`, `model_id`, `model_type`),
  CONSTRAINT `fk_model_has_permissions_permission_id` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────────────────────────────────────────
-- Table: `model_has_roles`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE `model_has_roles` (
  `role_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint NOT NULL,
  PRIMARY KEY (`role_id`, `model_type`, `model_id`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`, `model_type`),
  UNIQUE KEY `sqlite_autoindex_model_has_roles_1` (`role_id`, `model_id`, `model_type`),
  CONSTRAINT `fk_model_has_roles_role_id` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
('1', 'App\Models\User', '1'),
('2', 'App\Models\User', '2'),
('2', 'App\Models\User', '3'),
('2', 'App\Models\User', '4'),
('2', 'App\Models\User', '5'),
('2', 'App\Models\User', '6'),
('2', 'App\Models\User', '7'),
('2', 'App\Models\User', '8'),
('2', 'App\Models\User', '9'),
('2', 'App\Models\User', '10'),
('2', 'App\Models\User', '11'),
('2', 'App\Models\User', '12'),
('2', 'App\Models\User', '13'),
('2', 'App\Models\User', '14'),
('2', 'App\Models\User', '15'),
('2', 'App\Models\User', '16');

-- ──────────────────────────────────────────────────────────
-- Table: `notifications`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
  `id` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint NOT NULL,
  `data` longtext NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`, `notifiable_id`),
  UNIQUE KEY `sqlite_autoindex_notifications_1` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────────────────────────────────────────
-- Table: `order_items`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` bigint NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_order_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_order_items_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `price`, `quantity`, `total`, `created_at`, `updated_at`) VALUES
('1', '1', '3', 'Necessitatibus Sunt', '1182.53', '3', '3547.59', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('2', '1', '6', 'Fugit Aut', '560.57', '1', '560.57', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('3', '1', '48', 'Eos Rem Eveniet Ipsum', '823.19', '2', '1646.38', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('4', '2', '10', 'Odit Consequuntur Exercitationem Unde', '1163.07', '2', '2326.14', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('5', '2', '25', 'Nostrum Et Architecto', '469.66', '3', '1408.98', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('6', '2', '31', 'Dolore Aut Quos', '1007.92', '3', '3023.76', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('7', '3', '10', 'Odit Consequuntur Exercitationem Unde', '1163.07', '2', '2326.14', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('8', '4', '11', 'Aliquid Est Voluptatem', '1046.19', '3', '3138.57', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('9', '4', '15', 'Quia Velit Deleniti Qui', '700.3', '1', '700.3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('10', '4', '17', 'Ut Quod Dolorum Eos', '1280.92', '3', '3842.76', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('11', '4', '20', 'Placeat Et', '347.17', '2', '694.34', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('12', '5', '25', 'Nostrum Et Architecto', '469.66', '1', '469.66', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('13', '5', '33', 'Earum Et Praesentium', '1733.75', '1', '1733.75', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('14', '5', '49', 'Quia Autem Vero', '745.19', '3', '2235.57', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('15', '5', '58', 'Ducimus Deserunt Nihil Autem', '450.1', '2', '900.2', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('16', '5', '59', 'Praesentium Ratione Magnam', '572.12', '3', '1716.36', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('17', '6', '32', 'Voluptatem Qui', '929.56', '3', '2788.68', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('18', '6', '47', 'Aut Deserunt Consectetur', '1821.51', '3', '5464.53', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('19', '6', '56', 'Consequatur Omnis Harum Tempore', '418.63', '2', '837.26', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('20', '7', '20', 'Placeat Et', '347.17', '1', '347.17', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('21', '7', '26', 'Vero Dolore Sint Laudantium', '461.66', '2', '923.32', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('22', '7', '30', 'Quod Et Vel Maiores', '435.77', '2', '871.54', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('23', '7', '39', 'Quisquam Rerum Quidem', '640.69', '2', '1281.38', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('24', '7', '56', 'Consequatur Omnis Harum Tempore', '418.63', '3', '1255.89', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('25', '8', '2', 'Odio Illum', '640.74', '1', '640.74', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('26', '8', '13', 'Sit Impedit Omnis', '1547.45', '2', '3094.9', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('27', '8', '22', 'Itaque Doloremque Culpa Veritatis', '216.11', '2', '432.22', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('28', '8', '43', 'Tenetur Quos Dolor Quisquam', '401.65', '2', '803.3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('29', '8', '47', 'Aut Deserunt Consectetur', '1821.51', '2', '3643.02', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('30', '9', '4', 'Nihil Pariatur Mollitia Ut', '1072.17', '1', '1072.17', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('31', '9', '19', 'Qui Beatae Inventore Quasi', '783.53', '2', '1567.06', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('32', '9', '47', 'Aut Deserunt Consectetur', '1821.51', '2', '3643.02', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('33', '9', '58', 'Ducimus Deserunt Nihil Autem', '450.1', '3', '1350.3', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('34', '10', '25', 'Nostrum Et Architecto', '469.66', '2', '939.32', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('35', '10', '26', 'Vero Dolore Sint Laudantium', '461.66', '1', '461.66', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('36', '11', '7', 'Asperiores At Architecto Molestias', '1644.71', '3', '4934.13', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('37', '11', '43', 'Tenetur Quos Dolor Quisquam', '401.65', '3', '1204.95', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('38', '12', '2', 'Odio Illum', '640.74', '2', '1281.48', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('39', '12', '4', 'Nihil Pariatur Mollitia Ut', '1072.17', '2', '2144.34', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('40', '12', '8', 'Repellat Ut Omnis Molestias', '468.61', '1', '468.61', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('41', '12', '37', 'Vel Saepe Autem', '1683.45', '1', '1683.45', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('42', '13', '27', 'Occaecati Illo', '1500.33', '2', '3000.66', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('43', '13', '51', 'Quo Magnam Doloremque Architecto', '57.37', '2', '114.74', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('44', '13', '59', 'Praesentium Ratione Magnam', '572.12', '1', '572.12', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('45', '14', '6', 'Fugit Aut', '560.57', '2', '1121.14', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('46', '14', '7', 'Asperiores At Architecto Molestias', '1644.71', '2', '3289.42', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('47', '14', '21', 'Laborum Dolorem Doloribus', '281.24', '1', '281.24', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('48', '14', '57', 'Nemo Temporibus Atque', '1651.02', '1', '1651.02', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('49', '14', '60', 'Nihil Ipsa Natus Accusantium', '1820.46', '3', '5461.38', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('50', '15', '5', 'Soluta Animi', '1660.09', '1', '1660.09', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('51', '15', '12', 'Veniam Nisi', '1383.69', '1', '1383.69', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('52', '15', '50', 'Rem Provident Eligendi', '731.08', '3', '2193.24', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('53', '15', '52', 'Aut Labore Reiciendis', '980.07', '1', '980.07', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('54', '15', '60', 'Nihil Ipsa Natus Accusantium', '1820.46', '3', '5461.38', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('55', '16', '5', 'Soluta Animi', '1660.09', '1', '1660.09', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('56', '16', '49', 'Quia Autem Vero', '745.19', '2', '1490.38', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('57', '17', '12', 'Veniam Nisi', '1383.69', '3', '4151.07', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('58', '17', '16', 'Numquam Adipisci Et Quia', '104.7', '2', '209.4', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('59', '17', '42', 'Blanditiis Voluptas Et Sed', '1421.12', '2', '2842.24', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('60', '17', '58', 'Ducimus Deserunt Nihil Autem', '450.1', '1', '450.1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('61', '18', '2', 'Odio Illum', '640.74', '2', '1281.48', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('62', '18', '12', 'Veniam Nisi', '1383.69', '2', '2767.38', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('63', '18', '35', 'Ut Officiis Velit', '1158.2', '3', '3474.6', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('64', '19', '10', 'Odit Consequuntur Exercitationem Unde', '1163.07', '1', '1163.07', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('65', '19', '14', 'Ut Ipsa Molestiae Est', '1894.92', '1', '1894.92', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('66', '19', '55', 'Nulla Ea Adipisci', '1605.33', '2', '3210.66', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('67', '19', '57', 'Nemo Temporibus Atque', '1651.02', '3', '4953.06', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('68', '20', '16', 'Numquam Adipisci Et Quia', '104.7', '2', '209.4', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('69', '20', '17', 'Ut Quod Dolorum Eos', '1280.92', '2', '2561.84', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('70', '20', '24', 'Omnis Qui Sint', '1237.39', '2', '2474.78', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('71', '20', '30', 'Quod Et Vel Maiores', '435.77', '2', '871.54', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('72', '21', '4', 'Nihil Pariatur Mollitia Ut', '1072.17', '2', '2144.34', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('73', '21', '14', 'Ut Ipsa Molestiae Est', '1894.92', '3', '5684.76', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('74', '21', '23', 'Illum Sed Quo Tempora', '1610.45', '2', '3220.9', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('75', '21', '50', 'Rem Provident Eligendi', '731.08', '1', '731.08', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('76', '22', '41', 'Doloribus Et Est', '75.35', '3', '226.05', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('77', '22', '48', 'Eos Rem Eveniet Ipsum', '823.19', '1', '823.19', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('78', '22', '51', 'Quo Magnam Doloremque Architecto', '57.37', '2', '114.74', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('79', '23', '11', 'Aliquid Est Voluptatem', '1046.19', '2', '2092.38', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('80', '23', '13', 'Sit Impedit Omnis', '1547.45', '1', '1547.45', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('81', '23', '30', 'Quod Et Vel Maiores', '435.77', '1', '435.77', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('82', '24', '6', 'Fugit Aut', '560.57', '3', '1681.71', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('83', '24', '12', 'Veniam Nisi', '1383.69', '3', '4151.07', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('84', '24', '45', 'Dolores Voluptatem', '1742.51', '1', '1742.51', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('85', '24', '48', 'Eos Rem Eveniet Ipsum', '823.19', '1', '823.19', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('86', '25', '2', 'Odio Illum', '640.74', '2', '1281.48', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('87', '26', '57', 'Nemo Temporibus Atque', '1651.02', '2', '3302.04', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('88', '27', '2', 'Odio Illum', '640.74', '2', '1281.48', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('89', '28', '16', 'Numquam Adipisci Et Quia', '104.7', '4', '418.8', '2026-06-17 11:31:08', '2026-06-17 11:31:08'),
('90', '29', '8', 'Repellat Ut Omnis Molestias', '468.61', '1', '468.61', '2026-06-17 12:25:03', '2026-06-17 12:25:03');

-- ──────────────────────────────────────────────────────────
-- Table: `orders`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(255) NOT NULL,
  `user_id` bigint NOT NULL,
  `coupon_id` bigint DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0,
  `shipping_amount` decimal(10,2) NOT NULL DEFAULT 0,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0,
  `shipping_address` longtext NOT NULL,
  `payment_method` varchar(255) NOT NULL DEFAULT 'cod',
  `payment_status` varchar(255) NOT NULL DEFAULT 'pending',
  `transaction_id` varchar(255) DEFAULT NULL,
  `notes` longtext DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  CONSTRAINT `fk_orders_coupon_id` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_orders_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `orders` (`id`, `order_number`, `user_id`, `coupon_id`, `status`, `subtotal`, `discount_amount`, `shipping_amount`, `total_amount`, `shipping_address`, `payment_method`, `payment_status`, `transaction_id`, `notes`, `created_at`, `updated_at`) VALUES
('1', 'ORD-LYDLM5CAIZ', '2', NULL, 'pending', '5754.54', '0', '0', '5754.54', '{"name":"Audrey Adams","address":"84980 Bartell Street Apt. 823","city":"West Jaquelinmouth","country":"Madagascar","zip":"71506","phone":"423.388.9218"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('2', 'ORD-5AWKVX7ATI', '2', NULL, 'shipped', '6758.88', '0', '0', '6758.88', '{"name":"Audrey Adams","address":"428 Orn Drives Apt. 092","city":"Calistaview","country":"Bermuda","zip":"71406","phone":"423.388.9218"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('3', 'ORD-MP903JSM9O', '3', NULL, 'delivered', '2326.14', '0', '0', '2326.14', '{"name":"Mallie Gleason","address":"8229 Kennith Shoal Apt. 249","city":"East Germaine","country":"Angola","zip":"57228-8131","phone":"(207) 383-5950"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('4', 'ORD-X7JC6JYMXX', '3', NULL, 'shipped', '8375.97', '0', '0', '8375.97', '{"name":"Mallie Gleason","address":"83957 John Bridge","city":"East Nels","country":"Egypt","zip":"22484-8157","phone":"(207) 383-5950"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('5', 'ORD-VEGZWROKH9', '4', NULL, 'shipped', '7055.54', '0', '0', '7055.54', '{"name":"Mr. Christophe Dickinson","address":"2545 Bulah Landing Apt. 648","city":"South Jasen","country":"Senegal","zip":"28058","phone":"1-607-869-8097"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('6', 'ORD-6JR68HNGNC', '4', NULL, 'delivered', '9090.47', '0', '0', '9090.47', '{"name":"Mr. Christophe Dickinson","address":"474 Cormier Hill Suite 450","city":"North Gennaroburgh","country":"Bahamas","zip":"02277-4592","phone":"1-607-869-8097"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('7', 'ORD-NBTV30PS8M', '4', NULL, 'processing', '4679.3', '0', '0', '4679.3', '{"name":"Mr. Christophe Dickinson","address":"91770 Funk Burgs","city":"Ernserhaven","country":"Ireland","zip":"22665-3688","phone":"1-607-869-8097"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('8', 'ORD-D3JWMJLPMB', '4', NULL, 'shipped', '8614.18', '0', '0', '8614.18', '{"name":"Mr. Christophe Dickinson","address":"400 Myron Viaduct","city":"Carymouth","country":"Papua New Guinea","zip":"47121-4014","phone":"1-607-869-8097"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('9', 'ORD-W4MECLU33K', '5', NULL, 'pending', '7632.55', '0', '0', '7632.55', '{"name":"Jocelyn Mosciski","address":"618 Osinski Spring Apt. 486","city":"Zulaufmouth","country":"Vanuatu","zip":"14852-8645","phone":"(520) 382-6304"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('10', 'ORD-IAHJBDIWTG', '5', NULL, 'processing', '1400.98', '0', '0', '1400.98', '{"name":"Jocelyn Mosciski","address":"4291 Concepcion Mountain","city":"West Glenda","country":"French Guiana","zip":"92841-7583","phone":"(520) 382-6304"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('11', 'ORD-OCDMSG24XA', '5', NULL, 'processing', '6139.08', '0', '0', '6139.08', '{"name":"Jocelyn Mosciski","address":"656 Turcotte Parks Suite 320","city":"New Everardo","country":"Chad","zip":"73062-9597","phone":"(520) 382-6304"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('12', 'ORD-DEL9WV5L6T', '5', NULL, 'delivered', '5577.88', '0', '0', '5577.88', '{"name":"Jocelyn Mosciski","address":"232 Kuvalis Fords","city":"Boydmouth","country":"Canada","zip":"57458","phone":"(520) 382-6304"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('13', 'ORD-JWCKXSG5FM', '6', NULL, 'delivered', '3687.52', '0', '0', '3687.52', '{"name":"Amely Oberbrunner","address":"7002 Joseph Mountains Apt. 723","city":"Feilberg","country":"Isle of Man","zip":"96803-6374","phone":"+1.334.363.0199"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('14', 'ORD-OTZZHRLQU1', '6', NULL, 'pending', '11804.2', '0', '0', '11804.2', '{"name":"Amely Oberbrunner","address":"289 Johnson Centers Suite 440","city":"Schinnerburgh","country":"Andorra","zip":"29101-4134","phone":"+1.334.363.0199"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('15', 'ORD-07KPJBWTCE', '6', NULL, 'processing', '11678.47', '0', '0', '11678.47', '{"name":"Amely Oberbrunner","address":"568 Waelchi Summit","city":"Lake Jettie","country":"Taiwan","zip":"34949","phone":"+1.334.363.0199"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('16', 'ORD-SFE808E0FN', '7', NULL, 'shipped', '3150.47', '0', '0', '3150.47', '{"name":"Prof. Owen Feil","address":"709 Luettgen Mountain","city":"New Eulahaven","country":"Algeria","zip":"99388","phone":"1-283-617-1272"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('17', 'ORD-QUK4OAFVQQ', '7', NULL, 'processing', '7652.81', '0', '0', '7652.81', '{"name":"Prof. Owen Feil","address":"1985 Bauch Lake","city":"Spencerfurt","country":"Ghana","zip":"40571-2538","phone":"1-283-617-1272"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('18', 'ORD-3AFDXWFQWR', '7', NULL, 'processing', '7523.46', '0', '0', '7523.46', '{"name":"Prof. Owen Feil","address":"4851 Morton Burg","city":"Bradfordfort","country":"Sierra Leone","zip":"94442","phone":"1-283-617-1272"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('19', 'ORD-UV0C7UAQ2M', '8', NULL, 'pending', '11221.71', '0', '0', '11221.71', '{"name":"Pietro Kertzmann","address":"46030 Brendon Orchard","city":"O''Keefeside","country":"Togo","zip":"24703-3395","phone":"650.461.6351"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('20', 'ORD-UP2GBBDUES', '8', NULL, 'pending', '6117.56', '0', '0', '6117.56', '{"name":"Pietro Kertzmann","address":"275 Alda Stream","city":"Laurenceview","country":"Greenland","zip":"36574","phone":"650.461.6351"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('21', 'ORD-NZQVPFK6HH', '9', NULL, 'shipped', '11781.08', '0', '0', '11781.08', '{"name":"Ms. Maye Schimmel","address":"422 Raquel Trace","city":"West Sage","country":"Burundi","zip":"00074","phone":"(346) 403-5479"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('22', 'ORD-8QNQVZG6BE', '9', NULL, 'delivered', '1163.98', '0', '0', '1163.98', '{"name":"Ms. Maye Schimmel","address":"6867 Xzavier Hills","city":"Aronchester","country":"Czech Republic","zip":"32749-6003","phone":"(346) 403-5479"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('23', 'ORD-U79ME4XFQH', '9', NULL, 'shipped', '4075.6', '0', '0', '4075.6', '{"name":"Ms. Maye Schimmel","address":"1634 Jacynthe Cape Apt. 851","city":"South River","country":"Saint Lucia","zip":"77673","phone":"(346) 403-5479"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('24', 'ORD-WIAJAP8SWY', '10', NULL, 'processing', '8398.48', '0', '0', '8398.48', '{"name":"Nestor McLaughlin Sr.","address":"873 Rutherford Roads Suite 585","city":"Port Glendabury","country":"Peru","zip":"15552","phone":"743.621.4584"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('25', 'ORD-ZKYNJETJRP', '11', NULL, 'processing', '1281.48', '0', '0', '1281.48', '{"name":"Amos Dach","address":"823 Ivory Stravenue","city":"Port Humbertoside","country":"Burkina Faso","zip":"48718","phone":"+1.360.262.4021"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('26', 'ORD-ZSRAKO8JHG', '11', NULL, 'shipped', '3302.04', '0', '0', '3302.04', '{"name":"Amos Dach","address":"96482 Franecki Garden Apt. 817","city":"Port Laurianeview","country":"Georgia","zip":"51223","phone":"+1.360.262.4021"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('27', 'ORD-FDJMSB3NYV', '11', NULL, 'pending', '1281.48', '0', '0', '1281.48', '{"name":"Amos Dach","address":"3922 Hirthe Station","city":"Kington","country":"Japan","zip":"39115","phone":"+1.360.262.4021"}', 'cod', 'paid', NULL, NULL, '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('28', 'ORD-P2RIM7LZIO', '1', NULL, 'pending', '418.8', '0', '50', '468.8', '{"name":"Admin User","address":"1232w4e2","city":"Mumbai","country":"India","zip":"34343","phone":"1-786-504-8827"}', 'cod', 'pending', NULL, 'trrrrr', '2026-06-17 11:31:08', '2026-06-17 11:31:08'),
('29', 'ORD-KF7CHRZBTY', '17', NULL, 'pending', '468.61', '0', '50', '518.61', '{"name":"Sonu Chaudhary","address":"1232w4e2","city":"gurugram","country":"india","zip":"23443354","phone":"8171726983"}', 'cod', 'pending', NULL, NULL, '2026-06-17 12:25:03', '2026-06-17 12:25:03');

-- ──────────────────────────────────────────────────────────
-- Table: `password_reset_tokens`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`email`),
  UNIQUE KEY `sqlite_autoindex_password_reset_tokens_1` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────────────────────────────────────────
-- Table: `permissions`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`, `guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
('1', 'view products', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('2', 'create products', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('3', 'edit products', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('4', 'delete products', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('5', 'view posts', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('6', 'create posts', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('7', 'edit posts', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('8', 'delete posts', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('9', 'view orders', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('10', 'manage orders', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('11', 'view users', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('12', 'manage users', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('13', 'view coupons', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('14', 'manage coupons', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('15', 'manage categories', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47');

-- ──────────────────────────────────────────────────────────
-- Table: `posts`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `posts`;
CREATE TABLE `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `excerpt` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `published_at` datetime DEFAULT NULL,
  `views_count` bigint NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`),
  CONSTRAINT `fk_posts_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `posts` (`id`, `user_id`, `title`, `slug`, `content`, `excerpt`, `image`, `status`, `published_at`, `views_count`, `created_at`, `updated_at`, `deleted_at`) VALUES
('1', '15', 'Et autem sit porro dolor repellendus aut vitae.', 'et-autem-sit-porro-dolor-repellendus-aut-vitae-1305', 'Quos officiis libero tempore ut est rem maxime rerum. Voluptatum ex maxime aut dolor et.

Voluptatibus modi sit blanditiis ut odio quam. Ut voluptatem odit incidunt eaque libero. Dolore autem aliquid ut deleniti. Modi asperiores est cumque odio.

Magni et dolorum molestiae consequuntur eius delectus ipsam. Est ducimus ut esse. Quisquam quia delectus assumenda tempore et. Accusantium mollitia corrupti suscipit autem non a.

Vitae reiciendis iure sit repellat. Soluta eius minima corporis dolore sit. Quia totam vel dolores temporibus libero earum esse.

Modi dolorem sit molestiae illo. Id doloremque rerum reprehenderit illum eos. Quas nulla quisquam quisquam impedit minus laborum harum.', 'Quos officiis libero tempore ut est rem maxime rerum. Voluptatum ex maxime aut dolor et.

Voluptatibus modi sit blanditiis ut odio quam. Ut voluptatem odit incidunt eaque libero. Dolore autem aliquid...', NULL, 'published', '2026-01-03 16:30:15', '627', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('2', '14', 'Soluta quis libero eligendi et repellat eum et et eum et non.', 'soluta-quis-libero-eligendi-et-repellat-eum-et-et-eum-et-non-4070', 'Adipisci id nulla porro autem in aliquam. Rerum illum aliquam quaerat fugit culpa. Placeat et iusto fugit sint velit. Doloribus eveniet vitae quis magni minus.

Cum magni magni est voluptates quam numquam id. At aspernatur laboriosam corporis exercitationem soluta dolorum. Vero amet quas eos asperiores. Aliquam et fugit molestias.

Hic doloribus qui assumenda sed. Eos modi earum assumenda inventore perspiciatis et voluptas. Magni minus sint sed recusandae est nostrum. Repellat deleniti a sapiente eos repellat.

Sint iusto doloribus assumenda doloremque ut. Quia dolorem id et est nam eveniet qui. Libero dolor et voluptas rerum tempora.', 'Adipisci id nulla porro autem in aliquam. Rerum illum aliquam quaerat fugit culpa. Placeat et iusto fugit sint velit. Doloribus eveniet vitae quis magni minus.

Cum magni magni est voluptates quam num...', NULL, 'published', '2026-02-03 15:42:01', '2148', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('3', '7', 'Commodi quibusdam minus dolores quis.', 'commodi-quibusdam-minus-dolores-quis-5991', 'Unde dolores sit dolorem alias voluptates eum. Sint modi aut occaecati. Qui et ut qui laboriosam. Voluptatum aut eaque ratione velit.

Ab dolore ratione ex ad aperiam autem dolorem. Ipsam qui voluptate accusamus aut consequuntur inventore. Incidunt a illum quibusdam placeat voluptas rerum.

Expedita qui ut eligendi expedita ut consequatur. Et doloremque deleniti porro velit corrupti dolore rerum amet. Ut rerum voluptate pariatur at necessitatibus dolorem aut nemo.

Et quas nemo est modi et. Consequatur dolorum dolor distinctio architecto officiis ut. Alias suscipit provident iusto dolores. Unde quaerat qui perspiciatis debitis. Eligendi ut sed vel accusantium a.

Impedit aut vel est quis nobis. Libero rem beatae illum. Rerum nemo autem inventore dicta totam aperiam.

Saepe ut ut nulla quae qui doloremque. Omnis ipsum dolor aut dolor repellendus reiciendis. Pariatur exercitationem quos eum aut minus. Iusto enim sunt in occaecati.', 'Unde dolores sit dolorem alias voluptates eum. Sint modi aut occaecati. Qui et ut qui laboriosam. Voluptatum aut eaque ratione velit.

Ab dolore ratione ex ad aperiam autem dolorem. Ipsam qui voluptat...', NULL, 'published', '2026-02-01 22:27:28', '936', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('4', '10', 'Mollitia occaecati rerum unde incidunt non.', 'mollitia-occaecati-rerum-unde-incidunt-non-1031', 'Placeat id omnis non autem. Optio impedit itaque qui nihil. Impedit quod ut non eligendi reprehenderit. Aliquid in dolorem consectetur nesciunt explicabo. Esse quas ut accusamus eum vitae.

Laborum consequuntur dolorem sequi similique atque dolores. Qui deleniti esse voluptatem corrupti repellendus adipisci occaecati. Voluptas voluptas asperiores aut sed neque voluptas. Qui dolor est consequatur culpa quis neque id iusto.

Ut nobis facilis quia esse. Et facilis inventore quia et occaecati. Itaque quod ab reiciendis similique. Voluptate aut quaerat exercitationem qui vero eum.

Reprehenderit minus culpa molestias est accusantium. Velit omnis voluptatem sit incidunt veritatis nemo dolorem. Qui nihil et architecto. Consequatur doloribus ut cupiditate recusandae earum dignissimos.

Repellendus rerum eligendi fugit. Et esse vitae consequatur corrupti vel dolor iusto. Repudiandae omnis consequatur laudantium saepe quia consectetur pariatur ea. Aut mollitia numquam laborum minus. Cupiditate et aut quae.', 'Placeat id omnis non autem. Optio impedit itaque qui nihil. Impedit quod ut non eligendi reprehenderit. Aliquid in dolorem consectetur nesciunt explicabo. Esse quas ut accusamus eum vitae.

Laborum co...', NULL, 'published', '2026-06-02 14:11:47', '4192', '2026-06-17 10:27:49', '2026-06-17 11:50:43', NULL),
('5', '14', 'Perspiciatis enim ut praesentium voluptate.', 'perspiciatis-enim-ut-praesentium-voluptate-682', 'Dicta excepturi a dolorem dolorem quo exercitationem quos. Animi dolorem quis aut ut rem. Sunt velit quia delectus aperiam omnis.

Assumenda porro in nihil autem. Architecto repudiandae iure dolorem explicabo cum. Quos alias in corporis placeat praesentium. Voluptatem sit ut rerum possimus provident iusto.

Necessitatibus fuga optio libero cupiditate quaerat. Velit ut ullam ipsam ex repudiandae repudiandae nihil. Expedita qui ea non magnam.

Sit delectus perspiciatis minus eum accusamus eligendi. Iure accusantium ut consequatur quis. Rem autem mollitia culpa provident. Optio totam molestias dolores mollitia vel ducimus. Vel repellat minima voluptas omnis tempora praesentium.', 'Dicta excepturi a dolorem dolorem quo exercitationem quos. Animi dolorem quis aut ut rem. Sunt velit quia delectus aperiam omnis.

Assumenda porro in nihil autem. Architecto repudiandae iure dolorem e...', NULL, 'published', '2026-02-07 19:34:47', '3442', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('6', '4', 'Cum sed architecto temporibus sequi rerum voluptate quis.', 'cum-sed-architecto-temporibus-sequi-rerum-voluptate-quis-8645', 'Cumque soluta quisquam occaecati enim labore. Magni architecto quis ipsa commodi. Dolorem totam molestiae voluptas natus dolore distinctio. Accusamus omnis voluptates nostrum ex sapiente aperiam eius.

Repellat sit cumque autem esse. Sunt sunt doloribus in sapiente ea blanditiis sit. Atque neque consectetur aliquid. Pariatur odio aspernatur placeat officiis voluptatem omnis adipisci aut.

Dolores minima qui fugiat. Velit voluptas ut aliquid placeat. Architecto vitae culpa ut voluptatem suscipit laborum eos laboriosam.

Officia id tempora deleniti voluptatem voluptates est illum. Corrupti minus tempore aliquid quia voluptatum corporis. Nulla doloremque deserunt aut blanditiis repudiandae qui quos quod.

Non vitae possimus ipsa. Neque qui veritatis neque id pariatur dolor. Animi autem quasi est autem omnis omnis. Sunt a nam est veritatis.', 'Cumque soluta quisquam occaecati enim labore. Magni architecto quis ipsa commodi. Dolorem totam molestiae voluptas natus dolore distinctio. Accusamus omnis voluptates nostrum ex sapiente aperiam eius....', NULL, 'published', '2026-02-28 12:33:18', '1961', '2026-06-17 10:27:49', '2026-06-17 11:50:42', NULL),
('7', '12', 'Veritatis ex provident omnis occaecati aut.', 'veritatis-ex-provident-omnis-occaecati-aut-751', 'Temporibus possimus nihil et optio culpa in velit. Illum molestias blanditiis est velit repellat. Totam aut qui qui occaecati. Non quod fuga atque.

Eligendi consectetur voluptate aut fugit quasi dolorum. Accusamus rerum perspiciatis et. Sunt nemo ipsam dicta rem tempore consequatur dignissimos.

Tempore voluptas dolorum tempore. Eum a natus at ipsam minima ipsum magni. Odio laudantium at ad eos consequuntur cupiditate hic. Laborum numquam tempore explicabo laborum sequi.

Illum rerum non nostrum pariatur ut fuga cumque inventore. Omnis error sed aperiam rerum tenetur. Ea fugit aut sint dolor omnis.

Nesciunt dolor eos voluptatibus. Illum quas vitae nihil voluptate odio ab optio esse. Sit eligendi aut qui blanditiis quidem tempora quo.

Vel quasi voluptatem nobis dolores accusantium. Ut laboriosam est quisquam et. Et voluptatum rerum ab delectus voluptatem esse vel iure.', 'Temporibus possimus nihil et optio culpa in velit. Illum molestias blanditiis est velit repellat. Totam aut qui qui occaecati. Non quod fuga atque.

Eligendi consectetur voluptate aut fugit quasi dolo...', NULL, 'published', '2026-05-30 23:23:53', '3087', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('8', '2', 'Consequatur id dolorem voluptatem corporis quo.', 'consequatur-id-dolorem-voluptatem-corporis-quo-4709', 'Adipisci rem omnis perspiciatis voluptatem quod. Labore cumque ut magnam in officiis laudantium nobis. Vitae dolorem aut unde tempora quo.

Quaerat asperiores tenetur voluptate temporibus natus. Provident dicta voluptatum autem et maxime autem error nostrum. At vel consequatur ut molestias. Non placeat delectus est. Optio cum ex non temporibus qui.

Delectus vero et aut est. Nihil vero consectetur tempora nulla quis quia nisi. Ipsa quod cupiditate eum atque eius ut veniam incidunt.

Voluptas nemo doloribus recusandae molestias sit sint dolor. Dolorem totam in cupiditate qui eius veniam. Aut omnis molestias commodi.

Perferendis ullam qui enim sapiente voluptates id molestiae. Consectetur eaque dolor debitis modi. Libero doloribus inventore aperiam fugiat odit.', 'Adipisci rem omnis perspiciatis voluptatem quod. Labore cumque ut magnam in officiis laudantium nobis. Vitae dolorem aut unde tempora quo.

Quaerat asperiores tenetur voluptate temporibus natus. Provi...', NULL, 'published', '2026-02-09 21:30:26', '580', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('9', '4', 'Nihil vero possimus quo officia tempore qui.', 'nihil-vero-possimus-quo-officia-tempore-qui-6627', 'Perferendis eos distinctio nihil eum et itaque. Sit ducimus qui temporibus autem excepturi est aspernatur incidunt. Quis dolor temporibus rerum porro qui sit. Ut facere eligendi maxime odit sit. Quaerat nostrum doloribus id omnis et.

Optio sint ullam commodi reiciendis. Voluptas id assumenda sit cupiditate quo sapiente. Sed aut et eos sunt quidem consequatur rerum. Molestiae laudantium debitis sit perferendis nisi.

Officia sit ducimus voluptatem minima. Molestiae facilis facere quo aliquid architecto.

Illum illo dicta animi ea placeat eos. Facere rem voluptatem cupiditate doloribus qui rerum nihil. Perferendis placeat rerum voluptates assumenda.

Accusantium facere quos id aliquam blanditiis. Inventore consequatur cupiditate sed animi nobis doloremque.', 'Perferendis eos distinctio nihil eum et itaque. Sit ducimus qui temporibus autem excepturi est aspernatur incidunt. Quis dolor temporibus rerum porro qui sit. Ut facere eligendi maxime odit sit. Quaer...', NULL, 'published', '2026-05-12 04:45:03', '134', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('10', '5', 'Deleniti quia reiciendis quia itaque rerum cupiditate.', 'deleniti-quia-reiciendis-quia-itaque-rerum-cupiditate-5968', 'Veritatis vitae culpa qui fuga. Voluptatum corrupti placeat est alias. Aperiam eveniet numquam modi non quisquam in cupiditate. Provident sit voluptatem magni totam.

Eligendi voluptate quam cumque et quia voluptatum accusantium consequatur. Non eius voluptatem similique non. Voluptas labore temporibus maiores aliquam nulla et.

Animi adipisci totam et perferendis aliquam. Ratione mollitia illum quia et laudantium. Repellat magni voluptas illo qui commodi ratione.

Doloremque assumenda nisi aliquid et aperiam voluptas. Ipsum ratione sit eius tenetur omnis. Repellat dolor amet fugiat culpa quasi et. Repudiandae quia asperiores itaque quas sed placeat. Nisi in earum quasi fuga molestiae.

Suscipit quo eius voluptatem et dolorem. Libero aut eum dolores animi dolores non neque at. Aperiam id facere voluptatem nisi quo. Sapiente et repudiandae illum beatae. Dolores sunt pariatur praesentium ut accusantium dolore.', 'Veritatis vitae culpa qui fuga. Voluptatum corrupti placeat est alias. Aperiam eveniet numquam modi non quisquam in cupiditate. Provident sit voluptatem magni totam.

Eligendi voluptate quam cumque et...', NULL, 'published', '2026-03-16 12:56:48', '3324', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('11', '15', 'Ad minima placeat accusamus ex veniam est et et.', 'ad-minima-placeat-accusamus-ex-veniam-est-et-et-4136', 'Perferendis magni dolor eligendi quam. Consequatur ut non et. Quod quo officiis consequuntur ad. Natus rerum quam labore ipsam maxime.

Consequatur temporibus iure recusandae ut. Assumenda unde voluptas esse voluptatem. Eligendi quis eum totam at dignissimos. Nisi cum est quod esse. Asperiores quos reiciendis est natus rem accusamus eveniet.

Tempora omnis totam aperiam rerum. Sit consectetur itaque et non.

Molestiae nam laboriosam consequatur laborum a facere facere harum. Et et ab iure sit omnis deleniti. Possimus accusamus neque enim tempora est eos.

Facere sequi illo mollitia incidunt et debitis dicta. Eum eveniet animi asperiores possimus rerum hic. Quae quae sint alias sequi molestiae.

Voluptatem voluptas et ab illum. Corrupti voluptatibus nihil vero voluptatem modi. Voluptas consequuntur atque quo similique accusantium aspernatur molestiae.

Accusantium quidem soluta quis. Alias aut ex quia aut aut eius. Voluptatem dignissimos sequi sit et.

Eveniet quo voluptas maxime aut necessitatibus possimus fuga. Dignissimos praesentium quis sapiente nihil. Reprehenderit iusto ratione sequi quia. Ut sit voluptate qui nulla. Totam sed qui libero aperiam et eos voluptas.', 'Perferendis magni dolor eligendi quam. Consequatur ut non et. Quod quo officiis consequuntur ad. Natus rerum quam labore ipsam maxime.

Consequatur temporibus iure recusandae ut. Assumenda unde volupt...', NULL, 'published', '2026-04-10 18:28:40', '3240', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('12', '1', 'Culpa debitis rerum et est vitae.', 'culpa-debitis-rerum-et-est-vitae-5791', 'Quisquam officia voluptatem ullam expedita dolores dolorum ea est. Esse amet et doloremque quod commodi libero laboriosam. Quis et provident porro maiores. Qui ea autem et sed aut suscipit qui.

Aliquam repellat nihil mollitia nam nemo. Ullam odit voluptatibus sint ipsa voluptas quia hic illo.

Minus explicabo facere quibusdam et est. Ipsam necessitatibus autem ut dolor non. Esse et non excepturi vel dolore aspernatur dignissimos.

Aut eum et et non magnam nobis voluptatem. Ad nam aut aut beatae aut. Magni excepturi voluptas eius quia minima.

Fugit sit totam sed officiis voluptas. Autem iusto minus corporis minus saepe repellendus. Dolorem placeat temporibus ipsa libero nihil. Est aut eaque vel voluptatum aliquid nihil autem. Nam et hic debitis odio libero.', 'Quisquam officia voluptatem ullam expedita dolores dolorum ea est. Esse amet et doloremque quod commodi libero laboriosam. Quis et provident porro maiores. Qui ea autem et sed aut suscipit qui.

Aliqu...', NULL, 'published', '2026-03-20 19:09:39', '245', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('13', '15', 'Aliquam et quos laboriosam architecto quis.', 'aliquam-et-quos-laboriosam-architecto-quis-3114', 'Quo quos deleniti dolorem in aliquid officiis. Sit quam qui aut eum aliquam. Necessitatibus et possimus non vel vel ratione id aliquid.

Saepe dolor ullam repellendus facere. Consequatur non sed asperiores.

Fugit nisi quo nemo autem vel quis. Adipisci aperiam magnam iusto est fugit qui. Veniam excepturi molestias delectus tempore commodi. Dolor temporibus et et nihil. Ut reprehenderit eaque quis labore fuga quis aut.

Dolorem aut eaque eos quos culpa beatae. Eos esse ea cupiditate ab vero soluta. Magni tenetur omnis qui delectus dolor nihil.

Voluptas voluptatem dolore nihil suscipit nobis nemo. Blanditiis voluptas dolor dolorem eos autem. Quaerat enim quasi impedit dolor aut rerum ea.

Iure aut facere explicabo modi. Et earum maxime iure ad non. Ipsam omnis necessitatibus expedita earum.', 'Quo quos deleniti dolorem in aliquid officiis. Sit quam qui aut eum aliquam. Necessitatibus et possimus non vel vel ratione id aliquid.

Saepe dolor ullam repellendus facere. Consequatur non sed asper...', NULL, 'published', '2026-03-03 20:58:18', '1512', '2026-06-17 10:27:49', '2026-06-17 11:50:43', NULL),
('14', '15', 'Libero excepturi fugiat qui aut quod repudiandae.', 'libero-excepturi-fugiat-qui-aut-quod-repudiandae-7527', 'Quasi omnis reprehenderit necessitatibus nemo repellendus repellat cupiditate et. Suscipit et tenetur hic consequuntur possimus hic sint. Dignissimos assumenda aut est earum. Architecto omnis sed sed dolores placeat tenetur.

Voluptatem voluptatem vel consequatur quae. Eos iure repellendus culpa dolor. Quaerat consequatur consequuntur assumenda iure.

Et est rerum voluptatem possimus veniam. Dolores deleniti quia tempore quia. Quia vel dolores quia voluptatibus est ea.

Numquam sit molestiae quia incidunt qui fuga quos. Tempora voluptatibus praesentium iusto numquam assumenda. Eos nihil accusamus officiis velit et dolor.

Quia minus nulla consequatur repudiandae est. Sunt est eaque et voluptas. Dolores quia cumque optio incidunt rerum esse omnis.', 'Quasi omnis reprehenderit necessitatibus nemo repellendus repellat cupiditate et. Suscipit et tenetur hic consequuntur possimus hic sint. Dignissimos assumenda aut est earum. Architecto omnis sed sed...', NULL, 'published', '2026-05-16 05:14:20', '163', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('15', '2', 'Esse itaque modi sint quod aut velit a.', 'esse-itaque-modi-sint-quod-aut-velit-a-620', 'Excepturi aut doloribus quis voluptatem iure nemo eum a. Natus harum id nihil atque est saepe mollitia. Tempora assumenda aspernatur quasi et. Officiis praesentium ipsam error quis maxime voluptatem. Rerum alias nemo nam quidem.

Id sint exercitationem expedita dolor voluptatem officiis molestiae. Sequi maxime iusto consectetur ut facilis.

Deleniti dolor quam officia. Aut fugiat nostrum sit id. Ut non neque cum in. Dicta id iste mollitia impedit atque ea.

Laboriosam voluptatem porro quo ab ex corporis. Eos at non minima et. A et nobis sit velit. Rem sed commodi sequi rerum dignissimos.

Et excepturi id incidunt. Sapiente est et praesentium et. Doloribus quis voluptatibus et dolore nemo quod quidem. Eius nemo rerum excepturi.

Qui non alias distinctio totam sit magnam. Aut fugit deserunt illo omnis. Dolorem voluptatum dolorum minima qui hic nihil aut. Dolores molestiae consequatur non temporibus sed.

Omnis quibusdam aliquid vel fugit soluta placeat. Et asperiores aliquid sed beatae. Ut beatae exercitationem voluptatem nisi minima aspernatur aliquam.

Ut aut ipsam est beatae. Ratione dolores cupiditate harum minus. Et eaque vitae omnis voluptates.', 'Excepturi aut doloribus quis voluptatem iure nemo eum a. Natus harum id nihil atque est saepe mollitia. Tempora assumenda aspernatur quasi et. Officiis praesentium ipsam error quis maxime voluptatem....', NULL, 'published', '2026-01-05 22:29:02', '1814', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('16', '8', 'Totam aut et voluptate ad temporibus sed.', 'totam-aut-et-voluptate-ad-temporibus-sed-579', 'Maiores mollitia officia sit possimus eligendi nesciunt similique. Possimus pariatur atque ex voluptas quaerat. Blanditiis fuga esse rerum voluptates aliquam qui.

Et accusantium maiores nihil alias consequatur. Sit quo odio sint modi enim nostrum. Dicta et sed odit officia expedita vel rerum. Labore beatae laudantium corrupti perspiciatis.

Laudantium voluptatem ipsam veritatis rem. Rerum facere omnis cumque consequatur aut est ullam. Perferendis temporibus dolores voluptate possimus nobis. In accusamus qui minima deleniti placeat quasi voluptas.

Debitis facilis et omnis accusantium vel incidunt. Rem voluptas provident necessitatibus suscipit. Deserunt in expedita aut dolor quis est perferendis at.

Ut autem corporis atque ea soluta ut consequatur. Illo repellendus blanditiis cupiditate iste qui. Eius voluptate aspernatur rerum sed.

Voluptas et odit blanditiis dicta iste. Cum et velit in et velit nostrum.', 'Maiores mollitia officia sit possimus eligendi nesciunt similique. Possimus pariatur atque ex voluptas quaerat. Blanditiis fuga esse rerum voluptates aliquam qui.

Et accusantium maiores nihil alias c...', NULL, 'published', '2026-05-07 22:32:25', '363', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('17', '3', 'Non dolore dignissimos placeat consectetur iste accusamus.', 'non-dolore-dignissimos-placeat-consectetur-iste-accusamus-2040', 'Quae ut fugit vitae excepturi eos veniam incidunt. Enim deleniti beatae recusandae ipsa voluptate. Ex cumque voluptatem rem in qui aut beatae. Voluptatibus totam omnis modi.

Molestiae perspiciatis exercitationem iure ullam et. Officiis deleniti expedita magni sit id et. Dolor sit facere aut.

Totam sunt a doloribus ad. Ratione voluptatum illo iste omnis. Rerum numquam et earum necessitatibus doloribus. Voluptas quae quam facere reiciendis qui sed sunt.

Qui perspiciatis reiciendis est eligendi dolorum corrupti excepturi ut. Suscipit necessitatibus repellat et voluptatum laudantium neque.

Vero et non consequatur autem. Iusto fugit perspiciatis aspernatur ducimus omnis aliquam minus. Et ab reiciendis magnam ea qui et explicabo. Pariatur esse pariatur consequatur tempore est reiciendis rerum.

Voluptas odio et iste perspiciatis. Harum facere qui dolorem non cum dolor. Dicta dignissimos eos quia nihil dolorem quisquam et.

Vel at provident repellat odio. A doloremque labore magni est aliquid. Magnam suscipit dolor voluptates occaecati perferendis iusto id.', 'Quae ut fugit vitae excepturi eos veniam incidunt. Enim deleniti beatae recusandae ipsa voluptate. Ex cumque voluptatem rem in qui aut beatae. Voluptatibus totam omnis modi.

Molestiae perspiciatis ex...', NULL, 'published', '2026-03-06 01:06:07', '3353', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('18', '1', 'Eligendi ducimus nihil ut labore nostrum ut voluptas.', 'eligendi-ducimus-nihil-ut-labore-nostrum-ut-voluptas-7035', 'Mollitia et ullam at qui. Architecto quidem sapiente enim deleniti quam eveniet laboriosam sit. Totam quis excepturi vel ut aperiam. Temporibus cupiditate quia sunt et.

Quasi in dignissimos et repellendus. Debitis minima quisquam necessitatibus quia velit quos. Harum repellat minus repudiandae ut veritatis eius. Delectus quae velit ex animi ea nulla ut reprehenderit.

Tempore quidem sed ullam. Magni voluptates itaque expedita unde facere iste maxime. Maxime ut eius officia quod eos. Magni officia asperiores non velit aperiam cupiditate voluptatem veniam.

Cumque tempore repellat dolorem fuga quas. Eaque iusto praesentium deserunt distinctio neque. Est nobis rem distinctio quisquam. Magni sunt molestiae voluptates qui.

Magnam cumque pariatur tempore. Quis sit quae ea. Sunt sit quam dolorem natus consequatur in et.

Aut quisquam ab earum eveniet enim veritatis. Illum eos quis consectetur sed totam ratione voluptas. Suscipit eligendi cupiditate unde ducimus omnis voluptatibus vel iusto. Pariatur labore cumque aperiam provident.

Est est est quo unde. Vitae eos doloribus non velit et. Incidunt nulla qui minus vel. Incidunt qui veniam recusandae voluptatem.

Aut ea voluptatem rem sed inventore et. Doloremque qui est qui rerum ullam quos. Quaerat modi odio accusamus asperiores et.', 'Mollitia et ullam at qui. Architecto quidem sapiente enim deleniti quam eveniet laboriosam sit. Totam quis excepturi vel ut aperiam. Temporibus cupiditate quia sunt et.

Quasi in dignissimos et repell...', NULL, 'published', '2026-03-20 20:42:30', '2409', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('19', '1', 'Eos libero ad sed est deserunt vel.', 'eos-libero-ad-sed-est-deserunt-vel-8606', 'Vel aspernatur amet doloremque eum. Quis sit facere neque porro. Consequuntur modi ut quibusdam est qui eos officia accusantium. Aut ad rerum alias maiores ut nihil ea.

Est consectetur nulla reprehenderit eum aperiam sequi. Cum ea tempora neque est consequatur totam. Impedit impedit iste et enim libero. Molestias vel quasi dolorem dolore alias recusandae.

Earum aut odit minima officiis. Earum molestiae tempore quis numquam et. Alias numquam qui minima exercitationem iste ut reprehenderit. Corporis enim totam facere consequatur nesciunt fugit non.

Tempore aut ut quisquam et optio eos unde. Rerum et aliquam dolore consequatur sapiente. Itaque reiciendis dignissimos labore ducimus fugit.', 'Vel aspernatur amet doloremque eum. Quis sit facere neque porro. Consequuntur modi ut quibusdam est qui eos officia accusantium. Aut ad rerum alias maiores ut nihil ea.

Est consectetur nulla reprehen...', NULL, 'published', '2026-03-24 07:29:39', '890', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('20', '16', 'In veniam magni ut necessitatibus et.', 'in-veniam-magni-ut-necessitatibus-et-8534', 'Eligendi hic quam porro blanditiis numquam sit. A ut dicta et ea quasi veritatis aliquid sed. Exercitationem quam corporis optio corrupti fuga est. Qui iste sed nihil nostrum libero quas. Voluptatem iusto qui dolorum vero nulla.

Repellat modi ratione consequatur et. Libero quis inventore aut accusantium ab. Dolores blanditiis autem earum quae rerum est. Soluta quos sint consectetur in odit provident. Rerum voluptatem quisquam et consequatur suscipit beatae dolorum.

Autem optio suscipit perferendis dolores. Dolores sit provident autem consequuntur rem natus reprehenderit. Sunt sint vitae magni est occaecati eos. Reprehenderit commodi eum enim aliquam sed voluptatem ratione.

Voluptatem adipisci et omnis et ab dolore ut. Voluptatem sed vel pariatur omnis. Iste et id perspiciatis minus quo aut in fugiat.', 'Eligendi hic quam porro blanditiis numquam sit. A ut dicta et ea quasi veritatis aliquid sed. Exercitationem quam corporis optio corrupti fuga est. Qui iste sed nihil nostrum libero quas. Voluptatem i...', NULL, 'published', '2026-02-23 17:51:30', '4704', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('21', '4', 'Quibusdam ea officiis veritatis quis illum a.', 'quibusdam-ea-officiis-veritatis-quis-illum-a-1540', 'Quia aut tempore nihil quos. Libero culpa voluptate pariatur vel aliquam eaque eum aut. Ut provident eos quis accusantium est. Quia assumenda temporibus ab enim deleniti et ut.

Rerum dolores soluta quos quia consequuntur ab. Id voluptatem et possimus quos debitis. Quidem aut cumque voluptatem illo ea omnis harum voluptas.

Tempora ut maxime qui voluptatem. Inventore et expedita nobis aliquid dignissimos. Incidunt aspernatur exercitationem qui mollitia ea vel.

Quam cupiditate eum et et mollitia deleniti veniam. Numquam ipsam vel dignissimos saepe iure. Veniam doloremque consequuntur sint mollitia nihil corrupti.

Sit sed libero laudantium voluptatibus eos dolorem. Excepturi quaerat distinctio ut blanditiis aut. Quo culpa optio provident ea. Dolore eum accusamus rerum beatae. Omnis sunt ut asperiores ex delectus.

Inventore aut esse dicta esse provident vero quis. Nisi totam non ea delectus. Aut ut animi optio omnis quia praesentium.

Velit optio itaque fuga quas ducimus accusamus. Reprehenderit quidem ipsam veniam expedita architecto. Numquam quibusdam aperiam quaerat incidunt.', 'Quia aut tempore nihil quos. Libero culpa voluptate pariatur vel aliquam eaque eum aut. Ut provident eos quis accusantium est. Quia assumenda temporibus ab enim deleniti et ut.

Rerum dolores soluta q...', NULL, 'published', '2026-03-27 22:02:19', '2256', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('22', '7', 'Ratione suscipit natus odio ipsum laboriosam assumenda aut.', 'ratione-suscipit-natus-odio-ipsum-laboriosam-assumenda-aut-7951', 'Aut quia sunt quia. Modi aut magni quaerat sed sint quae dolor. Aut dolor aut eius rerum temporibus.

Quia explicabo ducimus possimus. Consequatur reprehenderit maxime fugit neque culpa. Explicabo dignissimos quibusdam dolor quam occaecati velit.

Iste tempore corrupti quo magni. Et magnam praesentium nostrum voluptas rerum voluptatem.

Sed quidem architecto voluptas nisi perferendis. Est quidem necessitatibus eaque laborum. Voluptatum accusamus in eum et distinctio ratione quis.

Nostrum reiciendis maxime veritatis quia tempore quae suscipit. Asperiores nobis molestias nostrum aut maxime. Iure consequuntur non saepe temporibus vel laudantium. Est esse quia laboriosam suscipit accusantium et delectus. Cum a excepturi aperiam blanditiis.

Hic harum ut impedit et. Odio molestiae suscipit illum. Unde aliquam ex et. Unde itaque qui eius vitae itaque omnis.', 'Aut quia sunt quia. Modi aut magni quaerat sed sint quae dolor. Aut dolor aut eius rerum temporibus.

Quia explicabo ducimus possimus. Consequatur reprehenderit maxime fugit neque culpa. Explicabo dig...', NULL, 'published', '2026-03-06 06:25:19', '60', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('23', '2', 'Fugit et ut non nam possimus.', 'fugit-et-ut-non-nam-possimus-7137', 'Debitis unde debitis facilis eius odio. Architecto et in enim doloribus quia dolore.

Molestiae vitae blanditiis sit est. Reprehenderit ipsa dolores tempore odit odio. Natus eum neque quia odio minus magni voluptatibus.

Voluptatem qui sunt sunt ducimus. Illo quam laborum nostrum ratione. Fugit voluptate quia est explicabo veritatis molestiae facilis. Nihil odit officiis esse dignissimos minima animi sunt quod.

Maxime a dolore eum enim aspernatur voluptas. Harum doloribus ea nostrum et. Reiciendis culpa numquam qui libero et error voluptatem. Dolorem soluta non quidem dolor sed deserunt.', 'Debitis unde debitis facilis eius odio. Architecto et in enim doloribus quia dolore.

Molestiae vitae blanditiis sit est. Reprehenderit ipsa dolores tempore odit odio. Natus eum neque quia odio minus...', NULL, 'published', '2026-01-26 15:13:28', '3603', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('24', '9', 'Voluptatem quas numquam asperiores neque dolores beatae.', 'voluptatem-quas-numquam-asperiores-neque-dolores-beatae-3446', 'In inventore sed consequatur provident. Ut explicabo ducimus saepe dicta animi fugit eum. Cum non voluptates repudiandae rerum.

Consequatur non sit occaecati ut. Aliquid consequatur dolores enim animi aut ullam.

Alias dolores qui veritatis unde facilis. Deserunt est a harum voluptas quaerat. Itaque qui rerum numquam adipisci est. Non nostrum est aut deserunt et reprehenderit.

Eos officia provident pariatur est ratione itaque velit. Et quam sed qui totam magni repudiandae. Vel quis aspernatur et quae eveniet.

Consequatur corporis cum quos velit laboriosam et maxime. Vel asperiores sunt dolores quaerat consequatur dicta dolorem. Voluptas vel sunt dignissimos eius libero fuga libero. Deleniti voluptas ducimus ut consequuntur explicabo natus voluptatem.

Aut facere qui rerum cum in laudantium velit. Omnis repellat ea illo. Consequuntur quidem et adipisci quod odio. Voluptas et et doloribus quibusdam perferendis.', 'In inventore sed consequatur provident. Ut explicabo ducimus saepe dicta animi fugit eum. Cum non voluptates repudiandae rerum.

Consequatur non sit occaecati ut. Aliquid consequatur dolores enim anim...', NULL, 'published', '2026-04-23 02:22:21', '3666', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('25', '1', 'Voluptas et impedit commodi aliquam itaque incidunt reiciendis.', 'voluptas-et-impedit-commodi-aliquam-itaque-incidunt-reiciendis-346', 'Qui necessitatibus et consequatur voluptatem delectus facere aut. Quibusdam nostrum perspiciatis voluptatem deserunt cupiditate laudantium. Quibusdam et eius atque tenetur quis. Consectetur adipisci vitae cumque eaque voluptatem.

Temporibus modi ut quae quia blanditiis laudantium omnis ipsam. Ut placeat ut doloremque quae officiis aliquid quibusdam. Nemo unde eum sed quia impedit nesciunt sint debitis.

Illum rem sit qui ut sequi. Ut commodi ut nisi perferendis. Dolor earum nihil voluptatem veniam. Et neque debitis quis architecto dolores sint.

Sed expedita voluptatem asperiores illo recusandae quos incidunt. Autem et nam vitae sit. Nihil est est vitae officiis ipsum omnis rerum. Deserunt et consequatur expedita et.

Est aut numquam perferendis repudiandae non. Non perferendis qui placeat aut eius. Illo earum qui non quaerat odit asperiores necessitatibus. Id quo omnis eum dolorum sint consequatur.

Esse velit ut voluptate adipisci perferendis quis. Minus tempora aut consectetur consequuntur porro velit consequatur. Iure sit molestiae doloremque voluptatem eum.', 'Qui necessitatibus et consequatur voluptatem delectus facere aut. Quibusdam nostrum perspiciatis voluptatem deserunt cupiditate laudantium. Quibusdam et eius atque tenetur quis. Consectetur adipisci v...', NULL, 'published', '2026-05-20 22:26:53', '283', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('26', '12', 'Nam sed itaque consequatur aliquid dolorum facere vero quia cumque sed.', 'nam-sed-itaque-consequatur-aliquid-dolorum-facere-vero-quia-cumque-sed-9034', 'Quidem illo ab veniam illum et. Et sint reiciendis voluptatibus nisi labore maxime molestiae. Vel sit quo nulla non sequi quis rerum. Enim sint eos explicabo nihil non.

Consequatur maxime numquam deserunt provident. Sit ratione vel fuga amet ut qui. Nobis et maxime dicta quia cum illo. Minus saepe est quaerat repellendus vitae cum qui. Aut quibusdam distinctio minus possimus et impedit corporis.

Error a iusto laudantium voluptatem voluptas. Sit est omnis rerum. Ex officia ut enim repellat.

Et soluta omnis est tenetur. Voluptatem aperiam eligendi qui sed voluptatem ipsam nihil. Eum quis expedita corrupti. Fugiat explicabo libero molestiae architecto dolorem aliquam.

Sit quod placeat fuga minus exercitationem molestias quos. Eligendi magnam doloremque eveniet optio praesentium occaecati sapiente. Sint quis doloremque asperiores sit nobis.

Delectus sint earum ut odio id. Magni at eius fugiat rem.

Nulla odit nemo voluptatem consequuntur veritatis temporibus incidunt. Doloribus porro reiciendis autem perferendis magni iusto omnis. A dolore eum accusantium sed. Velit ipsum natus sit.

Quod voluptas molestiae illum. Eaque error tempore accusantium minus molestias voluptas mollitia et. Dicta aliquid magni iste adipisci. Sapiente at vel facere laudantium aliquid eius architecto est.', 'Quidem illo ab veniam illum et. Et sint reiciendis voluptatibus nisi labore maxime molestiae. Vel sit quo nulla non sequi quis rerum. Enim sint eos explicabo nihil non.

Consequatur maxime numquam des...', NULL, 'published', '2026-02-26 04:35:42', '2273', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('27', '14', 'Sequi voluptatem est assumenda hic beatae.', 'sequi-voluptatem-est-assumenda-hic-beatae-2231', 'Aut aut eligendi nobis magnam quam dolorum. Rerum officia enim ut dolorem esse beatae. Sunt consectetur non veniam neque odio.

Ut est tempore veniam velit corrupti voluptates in quia. Ab officiis recusandae voluptates consequatur itaque tempore beatae. Qui quo recusandae unde repudiandae nihil.

Est quo quia reiciendis culpa ipsum deleniti. Cumque ad voluptatibus aut exercitationem neque aut aut. Dignissimos eaque exercitationem dolor deserunt. Non et repellat consequatur nihil pariatur at.

Sunt vel earum sit mollitia aut. Repellendus rerum tempore autem. Maxime earum qui aperiam inventore nihil. Officia tenetur natus ut nesciunt.', 'Aut aut eligendi nobis magnam quam dolorum. Rerum officia enim ut dolorem esse beatae. Sunt consectetur non veniam neque odio.

Ut est tempore veniam velit corrupti voluptates in quia. Ab officiis rec...', NULL, 'published', '2026-04-15 14:48:20', '3622', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('28', '3', 'Error sunt totam est provident repudiandae quam.', 'error-sunt-totam-est-provident-repudiandae-quam-5764', 'Quo expedita molestiae recusandae aut. Perferendis cum id dolor fugit. Aut facere consequuntur qui ut ipsum voluptas ipsum architecto. Suscipit eum deserunt nihil.

Et cumque veniam debitis est ad incidunt. Voluptatem similique et id pariatur suscipit cumque minima. Animi aspernatur pariatur eveniet reiciendis.

Et est et commodi laudantium voluptas. Aut officiis temporibus quasi enim tenetur doloribus. Impedit et perspiciatis sed animi et et quaerat. Molestiae atque maxime a dolorum praesentium.

Laborum necessitatibus velit sunt architecto nesciunt. Id qui temporibus molestiae. Placeat sit cupiditate eos. Rerum velit veniam sequi illo ullam omnis.

Saepe distinctio veritatis quae et molestias ducimus vitae. Dolorem eligendi officia tempore voluptate. Et quis officia optio illum commodi. Officiis reiciendis quia quidem vel quis.

Perferendis cupiditate facere ut placeat et. Quam voluptatem odit quae quia quisquam maiores deserunt. Non et eos a in recusandae reprehenderit maxime.', 'Quo expedita molestiae recusandae aut. Perferendis cum id dolor fugit. Aut facere consequuntur qui ut ipsum voluptas ipsum architecto. Suscipit eum deserunt nihil.

Et cumque veniam debitis est ad inc...', NULL, 'published', '2025-12-26 13:47:20', '703', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('29', '8', 'Repudiandae dolores non et quo earum sapiente.', 'repudiandae-dolores-non-et-quo-earum-sapiente-4642', 'Architecto non provident in non. Est sapiente suscipit nemo voluptas ad repudiandae. Dolor nisi cupiditate quam repudiandae labore asperiores exercitationem. Facere delectus similique distinctio dolor dicta accusantium aspernatur.

Modi aspernatur accusamus sapiente consectetur adipisci qui. Occaecati quis nisi vitae nostrum. Facilis aut illo temporibus illo eum maiores.

Tempore dolor consequuntur voluptate laudantium. Dolores aut odio cumque sint voluptatem aut consequatur. Vel aliquid ipsum iure nesciunt. Dolores est doloremque molestias incidunt.

Sint illum placeat maxime. Ea sunt aliquid autem cumque. Ipsum saepe ad incidunt occaecati quas. Eos libero laboriosam nulla ut et distinctio.

Adipisci modi iusto nemo odit tempore. Vero consequatur laborum rerum. Voluptate odio consequatur consequatur dolores nisi quisquam.

Dolores odio pariatur velit in. Molestiae quam molestiae tempora voluptatem laborum. Quidem optio veritatis itaque eius dolores iste laudantium. Excepturi ipsa ducimus voluptatibus porro enim ipsam nihil. Earum officia est dignissimos pariatur.', 'Architecto non provident in non. Est sapiente suscipit nemo voluptas ad repudiandae. Dolor nisi cupiditate quam repudiandae labore asperiores exercitationem. Facere delectus similique distinctio dolor...', NULL, 'published', '2026-01-31 00:27:16', '4229', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('30', '2', 'Eveniet enim ab iure id non ipsam dolore excepturi.', 'eveniet-enim-ab-iure-id-non-ipsam-dolore-excepturi-7727', 'Et doloremque est ut sed minima porro. Accusantium expedita fugiat assumenda quaerat optio quod.

Aliquam et molestiae ad id adipisci iure. Totam voluptas est alias. Cum nemo libero odit dolorem occaecati rerum quibusdam.

Aut voluptatem odio ut enim voluptatem. Vel eum neque aut ut aut mollitia sint et. Placeat culpa totam labore sit voluptas.

Odio et in cum possimus reprehenderit. Molestias eos ut eos dignissimos. Sequi necessitatibus quia qui aut. Est debitis velit ipsam atque debitis illum sunt. Est tempora porro qui.

Ipsam iusto ut vel veniam optio. At ipsum nemo a suscipit omnis quam pariatur. Magnam et sint commodi et minima maxime. Maiores cumque veritatis velit.

Aut atque minima rerum pariatur eum ex. Quia dolor assumenda eum reiciendis quaerat autem. Quis aliquam qui ut aut. Similique similique blanditiis et. Qui illo omnis beatae qui repudiandae.

Adipisci et a distinctio quibusdam ab velit omnis. Ut aut dolores quia reprehenderit aut inventore. Sunt voluptas odit molestias rem ducimus sint. Est velit modi qui accusantium sit nihil molestias deleniti.', 'Et doloremque est ut sed minima porro. Accusantium expedita fugiat assumenda quaerat optio quod.

Aliquam et molestiae ad id adipisci iure. Totam voluptas est alias. Cum nemo libero odit dolorem occae...', NULL, 'published', '2026-01-11 11:55:23', '42', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('31', '1', 'Et fuga consectetur et incidunt assumenda ut commodi quia inventore maiores.', 'et-fuga-consectetur-et-incidunt-assumenda-ut-commodi-quia-inventore-maiores-459', 'Quaerat debitis ullam voluptas aperiam dolorum. Ut vero voluptates animi aperiam id et cumque. Quos tenetur accusantium sed illum. Dolores quisquam magnam maxime modi alias est est.

Velit dolor dolores facere voluptatem explicabo voluptatum. Nam quia sunt ratione voluptates quo atque minima. Sed unde officia cum qui iure veritatis esse. Cupiditate voluptas et quia harum ut dolorem.

Omnis atque odio veritatis vel voluptate. Natus quasi quas unde voluptatibus. Est doloremque quia aut explicabo magnam laborum. Et dolorem similique debitis praesentium corrupti.

Eum qui beatae qui corrupti delectus aut. Repellendus maxime perferendis molestiae. Suscipit et voluptatum blanditiis autem commodi minus suscipit.', 'Quaerat debitis ullam voluptas aperiam dolorum. Ut vero voluptates animi aperiam id et cumque. Quos tenetur accusantium sed illum. Dolores quisquam magnam maxime modi alias est est.

Velit dolor dolor...', NULL, 'draft', NULL, '2288', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('32', '12', 'Ut dolor inventore in et.', 'ut-dolor-inventore-in-et-518', 'Tenetur ut molestiae tenetur voluptates ut omnis sequi. Qui similique laudantium odit magni labore aut aut enim. Vel tenetur aperiam libero quibusdam.

Sunt quaerat maxime qui dolorem et. Dolores voluptatibus culpa alias dolorum expedita maxime illo. Est sint dolor et odio excepturi et libero.

Exercitationem qui vero tenetur enim accusantium quasi. Expedita autem nostrum quasi et. Possimus consequuntur officiis labore rem.

Voluptatem neque et fugit ut sit nobis aspernatur. Nemo minus quisquam neque. Natus omnis qui magnam et voluptatem est.

Ullam reprehenderit a commodi et aut. Sit aut eveniet enim illum eum alias. Est nulla nostrum est est voluptatibus suscipit.

Assumenda voluptatem occaecati voluptatem nihil autem odio. Qui aperiam ullam ipsa explicabo aut libero delectus. Et repudiandae quia architecto alias voluptates quae. Sint dolores vero non.

Unde unde omnis atque explicabo omnis earum. Harum odit maiores debitis voluptatum. Tempore molestiae dolores quis quibusdam reiciendis et. Quia nemo quidem autem officia et.

Molestiae at excepturi assumenda. Vel alias maxime nihil natus fugit sed. Aut est molestias optio tenetur animi vero nobis. Quisquam adipisci aut modi placeat.', 'Tenetur ut molestiae tenetur voluptates ut omnis sequi. Qui similique laudantium odit magni labore aut aut enim. Vel tenetur aperiam libero quibusdam.

Sunt quaerat maxime qui dolorem et. Dolores volu...', NULL, 'draft', NULL, '3048', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('33', '16', 'Natus aliquid est commodi.', 'natus-aliquid-est-commodi-3232', 'Adipisci voluptas et corporis voluptatem deserunt et voluptatem. Quidem quam molestiae ipsa dolorem velit. Aut rerum sit fugit voluptate reiciendis.

Ut cumque occaecati tempora. Laudantium dignissimos odit nihil cumque. Quis esse velit voluptatem et et.

Amet minima numquam laudantium at. Atque quod eum non perferendis dignissimos. Minus distinctio ex in enim voluptatum. Dolore ut voluptatem aut inventore eligendi.

Unde vel autem tempore voluptates enim laborum. Eum sequi molestias ea aut error maxime. Cupiditate minima sunt est expedita. Quos nobis dolores quis illo.', 'Adipisci voluptas et corporis voluptatem deserunt et voluptatem. Quidem quam molestiae ipsa dolorem velit. Aut rerum sit fugit voluptate reiciendis.

Ut cumque occaecati tempora. Laudantium dignissimo...', NULL, 'draft', NULL, '686', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('34', '12', 'Omnis ratione excepturi et.', 'omnis-ratione-excepturi-et-3204', 'Commodi enim accusantium et vel veritatis. Odit natus recusandae enim commodi. Perspiciatis alias eveniet illo voluptas. Voluptates et sapiente debitis temporibus.

Cumque nostrum hic perferendis molestiae. Repudiandae nihil illo blanditiis voluptate. Aut aut alias odio rerum inventore. Nam et ea ut.

Non quia occaecati est atque natus ad. Necessitatibus eius commodi error corporis optio vel provident neque. Sed impedit sunt in. Exercitationem omnis quo deserunt quia reprehenderit accusamus placeat.

Magnam dolorem sint iste quos quia impedit. Expedita aspernatur tempore quaerat sapiente aliquam. Magnam delectus officia recusandae voluptas corrupti non. Temporibus non neque et veniam.

Beatae culpa nihil quam nisi occaecati aspernatur minima. Voluptatibus fugiat laboriosam voluptatem blanditiis velit id.', 'Commodi enim accusantium et vel veritatis. Odit natus recusandae enim commodi. Perspiciatis alias eveniet illo voluptas. Voluptates et sapiente debitis temporibus.

Cumque nostrum hic perferendis mole...', NULL, 'draft', NULL, '3542', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('35', '12', 'Assumenda ducimus nihil qui deserunt ullam dolores laboriosam qui odio voluptatem.', 'assumenda-ducimus-nihil-qui-deserunt-ullam-dolores-laboriosam-qui-odio-voluptatem-3064', 'Quisquam dolorum assumenda sit sint est vel. Et mollitia blanditiis labore sed. Voluptas et ea in totam atque itaque.

Itaque culpa cupiditate laudantium ipsam corrupti quas natus. Molestias perferendis reprehenderit laboriosam molestiae non asperiores aut. Id nulla ut earum ut voluptas veniam.

In consequuntur sed sed modi optio. Vero sed nemo illo dolore. Ducimus cumque aperiam error ab est aut. Tempore tempore cumque ut eius numquam cupiditate.

Quis quia dolore quia impedit voluptatem sapiente aut. Dolor tempora id ipsa ut debitis. Facere eveniet beatae aut quia necessitatibus corporis consequuntur.

Enim magni ducimus ut adipisci eum magnam. Odit et error itaque eveniet ipsam in.

Veniam excepturi minus dolorem vel vel. Ea qui in et facilis blanditiis. Nostrum repellendus quas est tenetur quam. Et iusto omnis quas voluptas perspiciatis quia fugiat sint.', 'Quisquam dolorum assumenda sit sint est vel. Et mollitia blanditiis labore sed. Voluptas et ea in totam atque itaque.

Itaque culpa cupiditate laudantium ipsam corrupti quas natus. Molestias perferend...', NULL, 'draft', NULL, '3813', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('36', '13', 'Quasi porro nihil ut mollitia voluptas repellendus atque voluptatem aut omnis.', 'quasi-porro-nihil-ut-mollitia-voluptas-repellendus-atque-voluptatem-aut-omnis-8985', 'Omnis voluptatum odit quo voluptatem nemo tenetur et. Provident doloribus et facilis sapiente. Quia cum et odio sit sint officia. Ut ut debitis et numquam modi laudantium. Fugit voluptate voluptatem numquam esse sed ipsam numquam.

Est maxime velit quis et ea sapiente eligendi. Iusto assumenda consequatur in aut. Dolorem corrupti et qui temporibus harum suscipit. Molestias tenetur aut qui magni est in.

Dolor dolores quam cum hic. Impedit tempora ex nihil aut est enim nisi. Necessitatibus et architecto rem iste.

Perspiciatis voluptates fugiat et beatae et doloremque porro. Ullam ad est eius et maxime quia. Rerum molestiae dolores dolorum eius odit. Quo necessitatibus sint in.

Modi suscipit tempora ut quidem mollitia totam. Et architecto ut accusantium est possimus. Saepe cum explicabo quam.', 'Omnis voluptatum odit quo voluptatem nemo tenetur et. Provident doloribus et facilis sapiente. Quia cum et odio sit sint officia. Ut ut debitis et numquam modi laudantium. Fugit voluptate voluptatem n...', NULL, 'draft', NULL, '4282', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('37', '10', 'Qui voluptatum voluptates officia deserunt est dignissimos harum cum beatae nulla qui.', 'qui-voluptatum-voluptates-officia-deserunt-est-dignissimos-harum-cum-beatae-nulla-qui-1823', 'Rem eum id quaerat. Rerum et quaerat et dolor. Earum consequuntur est rerum repellat officia quod veniam ut. In eius inventore officia ea impedit facere quibusdam.

Provident autem sint ullam est aut facere a sunt. Doloremque et temporibus et quo ut. Aut eum qui fuga quas non sunt dolorem.

Officia voluptatum dolor totam illo. Repudiandae perferendis nemo perferendis modi maiores. Odit doloremque nam occaecati est. Consequatur accusantium quia qui delectus dolorum corrupti quod. Laudantium sint aut nemo doloremque aut nam.

Aspernatur ut aut consequatur qui facere sed delectus. A earum voluptatum eos omnis. Excepturi voluptatem eius cupiditate dolorum cumque.

Quia iure qui numquam eos temporibus. Quis quidem quia id vitae suscipit sequi. Corporis praesentium quod est voluptatum.', 'Rem eum id quaerat. Rerum et quaerat et dolor. Earum consequuntur est rerum repellat officia quod veniam ut. In eius inventore officia ea impedit facere quibusdam.

Provident autem sint ullam est aut...', NULL, 'draft', NULL, '3707', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('38', '4', 'Qui ut et officiis odio sed quidem velit.', 'qui-ut-et-officiis-odio-sed-quidem-velit-5376', 'Quia laborum vero ut autem. Excepturi sed autem minus et et aut. Cupiditate temporibus iste enim modi harum. Necessitatibus quia animi et non odio fugit numquam enim.

Sed nostrum doloribus suscipit magni suscipit molestiae. Hic ut et qui ut similique necessitatibus quibusdam. Possimus aspernatur et voluptate facere ipsa. Voluptatem animi dolorem non rerum nemo expedita. A fugit est esse harum.

Occaecati quidem soluta quam voluptatem molestiae commodi ut. Assumenda laudantium et et et. Possimus dolores qui id natus quidem. Quia perspiciatis dolorem eveniet magnam qui. Similique enim et qui ea.

Harum dolore et atque dolorum ipsa. Et ducimus omnis esse qui ut. Velit explicabo quos excepturi explicabo sit eos amet nihil.

Sed voluptas qui molestias ab non ducimus voluptas. Voluptatem voluptate aut veniam facilis quos cum consectetur. Officia voluptatem ut libero dolorem facilis.', 'Quia laborum vero ut autem. Excepturi sed autem minus et et aut. Cupiditate temporibus iste enim modi harum. Necessitatibus quia animi et non odio fugit numquam enim.

Sed nostrum doloribus suscipit m...', NULL, 'draft', NULL, '1864', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('39', '11', 'Ad quisquam non nemo numquam rem qui.', 'ad-quisquam-non-nemo-numquam-rem-qui-1584', 'Occaecati veritatis eum provident dolorem quia rerum. Aut reiciendis unde sed vel ab quia at pariatur. Blanditiis eum rerum voluptatem ullam.

Qui suscipit maiores sapiente et recusandae. Iure officiis in cum. Iste omnis autem voluptas quia repellendus. Ut molestias quia odio temporibus qui.

Assumenda rerum vel ipsa. Quam minima consectetur perferendis non soluta et aliquam. Enim praesentium fugit voluptatem consectetur repellendus omnis fugit. Est quisquam perspiciatis dolores iure eos.

Voluptatum consequatur veritatis repudiandae voluptatibus modi maiores molestiae facilis. Provident mollitia in inventore. Facere voluptas ut consequuntur. Eveniet a ullam dolores quod rerum est.

Odit beatae rem dolorum. Nam saepe quod laborum ut dolore et quam. Nihil ut porro adipisci minima debitis molestias iusto. Et dolores doloribus reprehenderit pariatur.', 'Occaecati veritatis eum provident dolorem quia rerum. Aut reiciendis unde sed vel ab quia at pariatur. Blanditiis eum rerum voluptatem ullam.

Qui suscipit maiores sapiente et recusandae. Iure officii...', NULL, 'draft', NULL, '137', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('40', '10', 'Blanditiis quas in perspiciatis necessitatibus tempore rem.', 'blanditiis-quas-in-perspiciatis-necessitatibus-tempore-rem-9520', 'Dolor saepe sint culpa at. Eius molestiae est esse incidunt sint aut. Quibusdam expedita quis iusto maiores impedit aut.

Omnis voluptatum nulla nesciunt veniam ipsum dignissimos repellat. Velit architecto et quae eius consequatur totam fugit dignissimos. Ab ea ipsum deleniti nulla.

Nam suscipit quia quam eos id. Dicta eos et vitae nesciunt nisi eaque qui.

Soluta repellendus aliquam autem dolores. Autem harum ut et sit reprehenderit. Qui dicta a at a saepe voluptatem. Optio suscipit dolores vero eaque totam repellendus ut sed.

Accusamus est in enim suscipit. Ea asperiores qui in velit. Ad aut aut tempora ullam sed ducimus vero qui.', 'Dolor saepe sint culpa at. Eius molestiae est esse incidunt sint aut. Quibusdam expedita quis iusto maiores impedit aut.

Omnis voluptatum nulla nesciunt veniam ipsum dignissimos repellat. Velit archi...', NULL, 'draft', NULL, '940', '2026-06-17 10:27:49', '2026-06-17 10:27:49', NULL),
('41', '1', 'test', 'test', 'werfjnfdgkjdfnbkjdbndbndklvmjdflkgjmxklfjmlkngjdlkgnxlkfjnxgjkidnhgidjgoixjgdoi', 'dgkjfnhflkhnlfdwdsfsdfs', 'posts/uwwIOyTXnJUdM1JnjcNCBi8tqZ0dAFPT12K6Jw35.png', 'draft', NULL, '2', '2026-06-17 11:49:42', '2026-06-17 11:50:01', NULL),
('42', '1', 'test new post', 'test-new-post', 'Sure, I can write it. Please share the topic or purpose of the content.

For example:

Email content
Website content
Resignation letter
Professional message
Documentation
Blog/article
Product description
API/integration mail
Social media post

Also tell me the tone you need (formal, short, detailed, professional, etc.).', 'tetsteryfgwyhfjhsfvhs', 'posts/Q8kBShkNAC03CSzispUt8kgYjNF7R9FxHXFSyVZT.png', 'published', NULL, '1', '2026-06-17 11:54:30', '2026-06-17 11:54:30', NULL),
('43', '1', 'test', 'test-1', 'Sure, I can write it. Please share the topic or purpose of the content.

For example:

Email content
Website content
Resignation letter
Professional message
Documentation
Blog/article
Product description
API/integration mail
Social media post

Also tell me the tone you need (formal, short, detailed, professional, etc.).', 'short', 'posts/oaiGCLVkjllAdL2c0AX5SelFHv5tlhyMvJ8EwM9y.png', 'published', '2026-06-17 11:58:48', '2', '2026-06-17 11:58:48', '2026-06-17 11:58:57', NULL);

-- ──────────────────────────────────────────────────────────
-- Table: `products`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `sale_price` decimal(10,2) DEFAULT NULL,
  `sku` varchar(255) DEFAULT NULL,
  `stock_quantity` bigint NOT NULL DEFAULT 0,
  `category_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_sku_unique` (`sku`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  CONSTRAINT `fk_products_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_products_category_id` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `products` (`id`, `name`, `slug`, `description`, `short_description`, `price`, `sale_price`, `sku`, `stock_quantity`, `category_id`, `user_id`, `is_active`, `is_featured`, `image`, `images`, `created_at`, `updated_at`, `deleted_at`) VALUES
('1', 'Voluptate Optio Possimus Occaecati', 'voluptate-optio-possimus-occaecati-2053', 'Dolor veritatis excepturi earum aut rerum quia minima. Nulla voluptates nihil error consectetur sint minima. Voluptatem iusto minus necessitatibus sed molestiae. Dolor rem dolores repellendus sed.

Quia quam quia sequi deleniti ea perspiciatis vitae. Eveniet quod exercitationem quisquam nihil aut quia. Cum amet commodi eos consequatur. Alias pariatur cupiditate id ex.

Incidunt nisi et temporibus exercitationem magnam recusandae. Rerum minus at molestiae libero. Autem velit soluta facere placeat quo eum.', 'Sunt qui omnis aliquid dolores placeat tempore ipsam illo non ut aut vitae.', '1411.88', NULL, 'SKU-XLV06JNF', '61', '18', '1', '1', '0', 'products/product-1.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('2', 'Odio Illum', 'odio-illum-8654', 'Sed sed atque vel animi repellendus distinctio adipisci rerum. Sint nihil quae earum voluptas assumenda. Voluptatibus est voluptatem quia voluptatem debitis doloribus.

Quos amet porro ullam atque culpa. Reiciendis delectus harum sit necessitatibus. Est id exercitationem est est iusto ut.

Id impedit est hic aliquid aut aut non reprehenderit. Vel eaque minus veniam autem. Dolorem delectus dolor fuga exercitationem reprehenderit optio.', 'Molestias voluptatibus et iure iste sint praesentium eos unde nulla deleniti ut fugit maxime dolor.', '640.74', NULL, 'SKU-HI8VHR7L', '48', '6', '1', '1', '0', 'products/product-2.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('3', 'Necessitatibus Sunt', 'necessitatibus-sunt-274', 'Corrupti sit eum exercitationem. Libero accusantium laborum vel numquam at cumque. Qui eaque non unde eos culpa sapiente officiis.

Debitis atque perferendis nam et. Ut molestias est mollitia sed sed et aut aperiam. Vero quo deserunt laudantium et aut officiis. Voluptas labore adipisci aspernatur earum.

Quisquam inventore est labore vero veniam sed. Porro eius ut suscipit et quas perspiciatis voluptate. Error magnam error eum maiores et.', 'Nulla asperiores est delectus voluptatum in occaecati ducimus quam in aliquid enim culpa deleniti qui voluptatem aut et quia minus velit et.', '1182.53', NULL, 'SKU-LNZGV8YA', '18', '6', '1', '0', '1', 'products/product-3.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('4', 'Nihil Pariatur Mollitia Ut', 'nihil-pariatur-mollitia-ut-2963', 'Quia aut incidunt quia perspiciatis quidem dolor. Dicta consequuntur sed iusto aut ea. Eum maiores adipisci reprehenderit nisi expedita eos sed.

Ea rerum quo accusantium nihil. Corrupti nemo odio a culpa ipsum qui. Pariatur aut nesciunt numquam ipsa.

Est ea maxime aut in. Et quia aut dolor voluptatem qui et. Sed dolor mollitia iusto. Et commodi ea quibusdam est quod.', 'Iure omnis fugiat nisi nihil labore molestiae voluptas qui iste similique iusto id et dicta illo rem quo aut nihil aliquid.', '1729.3', '1072.17', 'SKU-6S6TVJGY', '195', '16', '1', '0', '0', 'products/product-4.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('5', 'Soluta Animi', 'soluta-animi-3450', 'Dolorum doloribus voluptas impedit aut cum. Corrupti quos aspernatur dolor nihil. Facilis similique amet reprehenderit voluptate modi consectetur blanditiis. Corrupti pariatur sunt dolorem minima et ut cum ipsam.

Facilis nisi sint esse culpa dolores. Qui sed saepe aut. Quam officia asperiores sequi est autem.

Voluptatem aut minima dicta. Id facere perspiciatis accusantium enim qui voluptatem aperiam suscipit. Qui et sint nam veniam dolorem magnam voluptate. Minus ipsa laborum velit excepturi et qui.', 'Qui ut excepturi quod commodi occaecati eius similique accusamus cum velit consequuntur accusantium ipsa iste.', '1660.09', NULL, 'SKU-FRHKYRQT', '35', '9', '1', '1', '0', 'products/product-5.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('6', 'Fugit Aut', 'fugit-aut-117', 'Quis magni aliquam voluptas labore nostrum est ducimus. Molestiae ducimus itaque ut placeat deserunt sed vitae. Ut fugiat et voluptatem ea eveniet repellendus. Quia veniam quis natus repellat. Quis ut ad delectus.

Quia sit quam reprehenderit voluptas incidunt. Maiores et illum blanditiis labore est. Reprehenderit quia delectus sapiente animi. Pariatur molestias in quae.

Non eos et et aspernatur. Qui consequuntur repudiandae est quibusdam illo quia nulla et. Aut sit et ipsam delectus doloribus. Porro molestiae iure laboriosam.', 'Expedita qui voluptates deleniti quaerat veritatis sit animi animi non.', '651.83', '560.57', 'SKU-YCE3GDUE', '26', '8', '1', '0', '0', 'products/product-6.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('7', 'Asperiores At Architecto Molestias', 'asperiores-at-architecto-molestias-4111', 'Ut natus eaque numquam vero dolorem sed. Dolores recusandae dolorum sunt. Qui sapiente facilis sit deleniti ipsum porro inventore neque. Rem dicta optio quia est deserunt.

Quia voluptatem laborum facilis quia nisi eius. Asperiores est ratione temporibus aut quae dolorem. Sint perferendis voluptas quia et autem. Et voluptatibus veniam id sit id. Dolores saepe est consequatur suscipit est minus.

Quos veniam ratione tenetur voluptas. Suscipit fugit architecto cupiditate laudantium nobis. Ut quibusdam error architecto qui ullam dolorem.', 'Dignissimos pariatur ut ipsum cum aut consequatur eaque vitae necessitatibus aut totam iusto.', '1644.71', NULL, 'SKU-CHRSXPKP', '178', '7', '1', '1', '0', 'products/product-7.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('8', 'Repellat Ut Omnis Molestias', 'repellat-ut-omnis-molestias-3553', 'Aut accusamus odio dolores porro. Officia magni exercitationem molestias optio numquam repudiandae. Alias id est doloribus qui ducimus ducimus ipsam.

Laborum eos ducimus officiis inventore. Incidunt vero voluptatem aut hic nostrum quis. Ut rerum deserunt ut a. Ut distinctio perferendis sunt ut saepe.

Cupiditate voluptatem veniam dolorem. Pariatur veniam et ut aut molestiae et corporis eum. Quia corrupti ut quam tempore corrupti voluptatem.', 'Aliquam soluta ut numquam ipsa omnis at commodi fugit laboriosam sit quia culpa molestias aspernatur illo mollitia velit velit dolores fugiat.', '710.01', '468.61', 'SKU-DETA2MZK', '151', '16', '1', '1', '1', 'products/product-8.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 12:25:03', NULL),
('9', 'Distinctio Itaque Sit Quibusdam', 'distinctio-itaque-sit-quibusdam-611', 'Vitae explicabo sint fuga voluptatem enim enim. Id magnam dolore aliquid repellat. Eos rerum qui natus rerum.

Eum deserunt voluptatem qui amet distinctio impedit. Ut at sit rerum id. Doloribus odit cumque modi consequatur alias consectetur.

Illum sint molestias ex. Rerum consectetur dignissimos et non veritatis laudantium. Libero sit est reiciendis facilis consequatur at quaerat quis.', 'Aut perferendis quia assumenda quia porro adipisci corrupti odio qui quis veritatis qui.', '128.41', '111.72', 'SKU-7ZR5NUMZ', '42', '19', '1', '1', '1', 'products/product-9.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('10', 'Odit Consequuntur Exercitationem Unde', 'odit-consequuntur-exercitationem-unde-5494', 'Quos inventore aut qui alias voluptatibus esse. Voluptatem autem quasi velit architecto ut itaque. Deserunt et aut ut ullam. Doloribus ut recusandae et vero. Odit quia quo nostrum dignissimos velit.

Qui nihil sint non sit dolores incidunt rerum hic. Neque et optio eos sit. Adipisci aliquam quia quam sunt magnam. Quis provident quos quia voluptatem repudiandae.

Animi quia corporis error et quisquam ut ratione asperiores. Est natus facilis et explicabo.', 'Ullam eaque officia sed voluptatem voluptatum in quia fugit perspiciatis facere esse.', '1789.34', '1163.07', 'SKU-EJVWMTFG', '127', '8', '1', '1', '0', 'products/product-10.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('11', 'Aliquid Est Voluptatem', 'aliquid-est-voluptatem-9873', 'Earum neque ut et et sit minima. Iure quo dolore et sed dolor et harum. Enim doloribus voluptatum saepe autem molestias.

Reprehenderit pariatur facere velit consequuntur animi et provident ratione. Deserunt placeat dolorem molestiae velit voluptas aut perspiciatis. Qui voluptate pariatur et mollitia ducimus aut. Aut facilis et veritatis.

Corrupti inventore rem enim. Nulla ut aut iure eos veritatis dolores ipsam. Sit delectus minima est aut odit nihil nisi quod.', 'Sit voluptates sit commodi tenetur dicta in aliquid est consequuntur.', '1046.19', NULL, 'SKU-ZX1QYLWX', '102', '10', '1', '1', '0', 'products/product-11.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('12', 'Veniam Nisi', 'veniam-nisi-1118', 'Laboriosam assumenda unde quaerat quaerat. Repellendus fugiat voluptatem eaque et accusantium. Vel nam sit ipsa.

Amet itaque corrupti natus et quo. Dolor et distinctio fugiat magnam sed. Sint at temporibus id aut quo. Eum non rem rem sequi.

Voluptatem sequi illum voluptatem adipisci eveniet. Nisi quia est quaerat eum harum vel repudiandae. Pariatur repudiandae nisi quia enim voluptatem.', 'Rerum asperiores sunt nihil eos quidem hic ad numquam porro.', '1383.69', NULL, 'SKU-GEOPEUNF', '66', '2', '1', '1', '0', 'products/product-12.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('13', 'Sit Impedit Omnis', 'sit-impedit-omnis-9674', 'Ut quia autem optio molestias. Maiores molestiae ratione in omnis excepturi reiciendis. Et earum repellendus quia et delectus repudiandae et qui. Aut incidunt ipsam dolor et.

Eveniet eos deleniti dolores ea et. Dolor qui iste ea ut et sed. Voluptate est quo ipsam quia fugit voluptas aspernatur. Unde itaque corrupti sunt quasi sed id quam nulla.

Sit odit esse quam unde. Sunt quasi est voluptatem amet. Ratione nobis nam rerum et est.', 'Aut corrupti rerum dolorum ad repellat dolore libero beatae architecto enim aut magni veritatis voluptas quaerat dolorem et.', '1547.45', NULL, 'SKU-CPWGXYPE', '-1', '3', '1', '1', '0', 'products/product-13.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('14', 'Ut Ipsa Molestiae Est', 'ut-ipsa-molestiae-est-2085', 'Quis dolor saepe magnam commodi et cum autem blanditiis. Neque voluptas voluptates voluptate eaque. Vero sit autem et sit ducimus. Consequatur quo et eum dolorum.

Expedita dolor ea rerum cum saepe. Voluptatum consequatur et ut est velit maxime et. Vel sit nihil quia alias qui. Iure doloremque vel possimus et.

Repellendus quod consequuntur hic dolor. Magni repudiandae ipsam iure quia non. Totam adipisci rerum dolores blanditiis.', 'Non exercitationem exercitationem cumque modi quasi voluptates autem voluptatem eius odio earum et.', '1894.92', NULL, 'SKU-KTHUINAK', '164', '9', '1', '1', '0', 'products/product-14.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('15', 'Quia Velit Deleniti Qui', 'quia-velit-deleniti-qui-2077', 'Et occaecati officia delectus deserunt maxime est. Nam est perspiciatis ullam et quo. Aut veritatis debitis sit quae.

Et accusantium ea blanditiis. Illo et nisi error magni eum sed eaque voluptatem. Omnis rerum possimus rerum esse. Recusandae ut aut cum possimus velit. Earum sit autem repellat ut rerum illum.

Eveniet dolor rerum occaecati quia eius delectus voluptatem. Consequuntur quas voluptatem et aut voluptatum reprehenderit vel fuga. Suscipit et recusandae similique tenetur non iusto. Eaque ipsam consequatur et velit qui. Quasi quia quae sequi a excepturi deserunt atque aut.', 'Et ut laboriosam maiores neque accusantium repellendus numquam eveniet voluptas rerum ipsam suscipit quidem officiis quae.', '1014.93', '700.3', 'SKU-I448HMNQ', '162', '8', '1', '0', '0', 'products/product-15.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('16', 'Numquam Adipisci Et Quia', 'numquam-adipisci-et-quia-5179', 'Dignissimos perferendis nam sunt mollitia quis dicta repellendus. Voluptatem optio veniam nisi voluptate laboriosam fugit velit. Nihil minus eos quia sit eum illum quas. Sed dolor quod exercitationem nulla est quas quo.

Illum pariatur illum et deserunt sed deleniti soluta. Quasi ullam facere occaecati iste qui quas iure. Quasi eius debitis nihil corporis modi.

Reiciendis ut nihil similique perferendis. Tempore officia labore voluptates doloremque dolor. Aut ex praesentium asperiores et vel tempore eos eos. Et quas maxime sunt reiciendis omnis voluptatem. Aut quia saepe rerum voluptas dolores rerum.', 'Exercitationem ut harum explicabo veniam quia accusantium modi quibusdam modi.', '190.37', '104.7', 'SKU-QGPS2ILZ', '186', '3', '1', '1', '0', 'products/product-1.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('17', 'Ut Quod Dolorum Eos', 'ut-quod-dolorum-eos-4610', 'Tenetur vitae odio velit minima nihil. Libero asperiores ea a non. Facilis qui minus molestias facilis et doloribus non itaque. Omnis ab et error rerum nobis est. Possimus neque vitae et dolorum eveniet et.

Et odio laboriosam beatae laboriosam at corporis itaque. Perferendis voluptatum autem qui sit necessitatibus facere velit. Nemo laboriosam et asperiores commodi iste id. Dolores nihil ab quam in labore quidem.

Fuga quos dolor esse vero est. Incidunt libero nobis non esse perferendis sed natus. Enim magni ullam voluptatem numquam fuga nobis.', 'Ullam aut assumenda itaque omnis fugiat veniam quia iste saepe distinctio unde est vel consequatur.', '1280.92', NULL, 'SKU-NJSGH0JG', '116', '13', '1', '1', '1', 'products/product-2.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('18', 'Cupiditate Distinctio', 'cupiditate-distinctio-3036', 'Et sit hic cumque a deserunt odio tenetur. Sed sit ut ipsum hic officia aperiam consequatur. Ex vel debitis excepturi et pariatur molestiae.

Maxime unde aliquid exercitationem commodi. Quia quod fugiat quo quo necessitatibus repudiandae. Dolorum deserunt quia repellat reiciendis reiciendis architecto. Quisquam nihil consequatur a ut.

Eligendi cumque soluta vel dolorum aliquid architecto dicta. Veritatis excepturi qui numquam. Veritatis animi voluptate nostrum nihil consequatur sunt. Eaque deserunt veritatis mollitia.', 'Hic nihil earum odio molestiae voluptas asperiores ex est numquam alias commodi rem ex cupiditate perferendis provident.', '37.88', '26.14', 'SKU-DM6FVSQ8', '127', '20', '1', '1', '0', 'products/product-3.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('19', 'Qui Beatae Inventore Quasi', 'qui-beatae-inventore-quasi-7458', 'Sequi quia minima laboriosam et. Quam fuga ea dolorem reiciendis voluptatem ullam. Nemo sapiente illum fugit in quia. Eius sunt et a est. Quo commodi quam cumque et.

Accusamus praesentium mollitia reiciendis rerum alias at. Distinctio quas dicta autem soluta sit omnis est a. Labore quaerat unde dignissimos laudantium libero. Veritatis molestiae tempore expedita quod repellat quam id est.

Officiis aut et ratione ex accusantium quia. Est ea sit error sed autem. Neque nesciunt sed accusantium.', 'Veritatis nihil expedita harum at et assumenda id exercitationem rem et doloribus quia consectetur.', '783.53', NULL, 'SKU-VKIMEL3U', '43', '20', '1', '1', '0', 'products/product-4.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('20', 'Placeat Et', 'placeat-et-614', 'Amet sit consequatur non sed dicta aut. Dolor eveniet in molestiae eum. Facilis laudantium placeat sunt quo sunt. Aut ex soluta minima. Commodi asperiores nesciunt eum odit animi.

Sit perferendis cupiditate sunt quia aut odit laborum. Est itaque consequatur quibusdam ut molestias est sequi. Ratione doloremque magnam perspiciatis vel. Tenetur officia tempore labore et dignissimos cupiditate. Libero reprehenderit ut alias dolores et magni.

Eum aperiam est explicabo. Quia eveniet quae at tempora maiores. Est et nihil a laborum. Itaque sit dolor temporibus et eius esse.', 'Optio asperiores deleniti quas et sit ut ut at est illo reiciendis autem sed.', '456.8', '347.17', 'SKU-NTBENWJE', '40', '10', '1', '1', '1', 'products/product-5.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('21', 'Laborum Dolorem Doloribus', 'laborum-dolorem-doloribus-6595', 'Dolorem a dolores ut. Sunt officia fugit quibusdam optio perferendis corrupti numquam.

Ullam enim ad odit qui. Perferendis dolore ea inventore distinctio alias. Ratione eligendi similique nam iste tenetur. Ad error dolores quia facere nihil et ab.

Et quidem voluptates distinctio quibusdam non quas voluptas. Sunt est praesentium quisquam doloribus dolorem. Rerum qui aut est in itaque neque eos. Facilis amet maxime id blanditiis velit cumque veritatis omnis. Distinctio et itaque est exercitationem voluptates delectus molestias.', 'Eius et fugit facere dicta quibusdam iste ab fugit aut delectus dolor sit rerum nobis quae quaerat dignissimos sed consequatur.', '396.11', '281.24', 'SKU-CBOICQ1A', '148', '15', '1', '1', '0', 'products/product-6.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('22', 'Itaque Doloremque Culpa Veritatis', 'itaque-doloremque-culpa-veritatis-1637', 'Nemo soluta minima blanditiis. Consequatur beatae id voluptatem maxime. Ab commodi error quaerat voluptas et omnis consequatur. Quia odio aut iste commodi eaque. Eveniet perspiciatis quisquam vero deleniti et voluptatem.

Esse dicta quia sequi quia et voluptatum dolores. Eos deserunt dolorem non fugit qui quis. Qui officiis est quaerat velit culpa dolorem doloremque.

Adipisci aperiam id qui beatae doloribus voluptas tenetur. Voluptatem accusantium quo voluptas esse similique deserunt. Minima cupiditate architecto accusantium quisquam. Repellendus labore et sit autem tempora id neque.', 'Ullam eum libero officiis est nisi iusto voluptas molestias error saepe non reprehenderit dolorum mollitia rem.', '216.11', NULL, 'SKU-G8O5XSMZ', '142', '3', '1', '1', '0', 'products/product-7.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('23', 'Illum Sed Quo Tempora', 'illum-sed-quo-tempora-9790', 'Ut quisquam quia sequi enim. Porro sunt molestiae quo consequuntur. Tempore cum eum culpa.

Esse enim saepe non. Placeat natus officiis ex. Officiis hic quod accusantium itaque ut facere architecto rerum. Voluptas ex voluptatibus id.

Voluptatem ut nostrum eligendi aut. Nostrum cum labore quia in ut voluptatem corporis. Doloribus dolores cupiditate deleniti et. Iure deleniti commodi veniam velit nostrum saepe nihil.', 'Voluptatem aut molestiae est molestias officiis esse aut magnam praesentium adipisci.', '1610.45', NULL, 'SKU-VOZCW2IO', '168', '12', '1', '1', '1', 'products/product-8.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('24', 'Omnis Qui Sint', 'omnis-qui-sint-5720', 'Non adipisci consequuntur quae et quis non. Sed nihil praesentium quia suscipit. Magnam ea voluptatem in qui. Expedita quidem a rerum qui vel quisquam.

Sunt suscipit rerum numquam et. Dolores quis at voluptatem rem illum odit molestiae. Odit explicabo deleniti natus voluptatem sed porro.

Aut sed modi in qui aut unde. Quis omnis a quasi ratione et.', 'Expedita blanditiis voluptatem cumque est libero est eligendi voluptatem velit perferendis dignissimos exercitationem debitis.', '1237.39', NULL, 'SKU-3HIAD2EV', '4', '17', '1', '1', '0', 'products/product-9.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('25', 'Nostrum Et Architecto', 'nostrum-et-architecto-1928', 'Aliquam quas voluptatibus maiores omnis itaque itaque omnis. Ut consectetur reiciendis perspiciatis dolore quia totam facilis. Tempore reprehenderit vel commodi culpa ea et.

Rerum sapiente reprehenderit harum provident sed cum consequuntur. Quaerat sunt ut inventore asperiores necessitatibus laudantium.

Temporibus cumque iusto esse aut molestiae velit. Ipsa occaecati voluptatibus itaque id sed unde debitis.', 'Assumenda modi placeat sed laboriosam ut ullam in quod dolor ipsum blanditiis tenetur illo voluptate molestiae sint.', '809.75', '469.66', 'SKU-1XJEBGLL', '1', '18', '1', '1', '0', 'products/product-10.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('26', 'Vero Dolore Sint Laudantium', 'vero-dolore-sint-laudantium-675', 'Officia eum et a nulla voluptas. Suscipit voluptates dolor esse cumque aut. Voluptatibus ut voluptatibus quia quasi omnis nulla distinctio voluptatum. Ullam illo deserunt vero.

Molestiae praesentium esse ut aperiam voluptas eum inventore. Qui est reprehenderit soluta optio neque. Blanditiis ad error voluptas sed. Impedit quis voluptatem tenetur eius accusantium et ab.

Consectetur earum quae neque et iusto consequatur quia. Quis consequuntur qui delectus numquam ut. Ut aut minus ducimus voluptatum repudiandae.', 'Porro itaque id itaque illo consequatur alias rem autem ut pariatur aut tenetur facere labore.', '461.66', NULL, 'SKU-CSMDJF2C', '20', '13', '1', '1', '0', 'products/product-11.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('27', 'Occaecati Illo', 'occaecati-illo-6950', 'Et occaecati officia enim illum accusantium. Alias quia voluptatem sunt fugit consequatur et. Sed ut dolorum rem praesentium.

Aut voluptatum architecto ad quidem fuga eligendi. Est ad expedita sit dolores nobis. Aut necessitatibus consequatur recusandae id mollitia suscipit tenetur. Eum consectetur ducimus omnis. Aut sunt provident voluptatem.

Temporibus labore fuga quas sed commodi id. Ut doloribus officia et adipisci sequi impedit tenetur. Qui officia amet ipsa adipisci ea corporis corporis at. Excepturi vero fuga iusto et.', 'Assumenda pariatur ut dolorem et architecto dicta eum qui accusantium ut et qui.', '1500.33', NULL, 'SKU-DZCWYTKJ', '69', '18', '1', '1', '1', 'products/product-12.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('28', 'Adipisci Nostrum Similique', 'adipisci-nostrum-similique-3618', 'Est cum id est. Voluptate quia nemo quae dolores unde incidunt autem. Et enim magnam numquam harum aut eveniet.

Aut dolorem hic vel veritatis. Sed qui quia eius amet et. Distinctio nihil repellat ad asperiores voluptas ab velit non. Dicta vitae error hic nihil.

Illo quia deserunt occaecati voluptates quis vel. Libero sunt deleniti sapiente non. Eos expedita dolor sint illo.', 'Est occaecati autem rem adipisci voluptatum et repudiandae aliquam nostrum tenetur voluptas minima.', '62.99', '40.31', 'SKU-IT4KBIFT', '110', '15', '1', '1', '0', 'products/product-13.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('29', 'Accusamus Et', 'accusamus-et-1903', 'Nam et nostrum molestiae ut. Quaerat a itaque autem ut recusandae ab optio. Et autem saepe atque provident eaque magni omnis.

Consectetur sapiente hic recusandae deserunt magni error a. Sunt totam qui ab voluptatibus. Tenetur ut est distinctio. Voluptas sint libero iure est molestiae.

Temporibus qui tenetur animi architecto. Necessitatibus suscipit non soluta quasi fuga vel rerum. Velit veritatis vel ut animi magni commodi nostrum. Consequatur architecto non nobis nam.', 'Sed aliquid explicabo autem est aut consectetur ipsam sint quibusdam dolores nobis totam adipisci quia blanditiis adipisci nam enim excepturi eos.', '1495.72', NULL, 'SKU-LD0DLSVK', '110', '7', '1', '1', '1', 'products/product-14.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('30', 'Quod Et Vel Maiores', 'quod-et-vel-maiores-4446', 'Adipisci sequi magnam ea sed dolor unde. Recusandae sint laborum corrupti cupiditate magni nostrum. Rerum ut occaecati officia quod. Optio magni nesciunt nihil repellat sint et ut.

Numquam dignissimos necessitatibus nemo velit. Omnis eius rem possimus expedita perferendis quaerat commodi.

Aut magni fugiat et assumenda ipsam asperiores. Suscipit nobis et quae ducimus.', 'Quidem esse vero perspiciatis accusamus quia ut impedit est dolorem deserunt.', '806.98', '435.77', 'SKU-3Y0LAYA5', '163', '3', '1', '0', '0', 'products/product-15.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('31', 'Dolore Aut Quos', 'dolore-aut-quos-9323', 'Recusandae et adipisci tenetur cum fuga. Ipsum aspernatur est veniam voluptatem et numquam ut esse. Provident saepe quaerat nulla quia unde facere.

Iusto fugit a et natus expedita sequi rerum non. Saepe sit dicta porro et voluptatem. Fugiat aut temporibus iste temporibus quibusdam ad.

Consequuntur minima soluta omnis sed voluptatem. Est dolorem eveniet ipsam omnis eos eius. Repudiandae beatae voluptas in delectus non dolorem corrupti.', 'Nemo voluptatum ex nihil qui omnis aliquam saepe iste officia.', '1229.17', '1007.92', 'SKU-E8PTHABO', '134', '18', '1', '1', '0', 'products/product-1.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('32', 'Voluptatem Qui', 'voluptatem-qui-3015', 'Et aut hic aut aut nam ut quo in. Dolorem necessitatibus magni qui explicabo amet expedita corrupti. Id omnis eos dolor modi voluptatem ipsa cumque.

Rerum amet ut est nemo sequi provident. Qui sit expedita odio quis ducimus vel. Facere perspiciatis tenetur neque est non et. Nesciunt praesentium aut iusto.

Rerum vel officia officiis placeat hic nemo. Quam rem iure voluptatem quidem. Est velit corrupti non nisi sunt velit.', 'Soluta libero distinctio reprehenderit in assumenda expedita et perspiciatis qui nisi ea.', '929.56', NULL, 'SKU-AJST5LBY', '180', '9', '1', '1', '0', 'products/product-2.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('33', 'Earum Et Praesentium', 'earum-et-praesentium-8383', 'Ut iure fuga maxime sit excepturi similique. In sit veniam et omnis. Dolor delectus dolorum fugiat reprehenderit vero.

Ullam rerum enim optio autem. Ut dignissimos officia placeat. Perferendis vel necessitatibus reprehenderit sed odit. Mollitia molestiae ullam sit dolorem sint illum dicta.

Veritatis ipsa ad aspernatur culpa qui. Est ea quibusdam ullam consectetur. Qui nisi maiores quis facilis autem. Necessitatibus neque architecto debitis est itaque officia architecto.', 'Pariatur accusantium et ut quos blanditiis dicta ipsam nisi voluptates autem vel facere.', '1733.75', NULL, 'SKU-4HYAGMRJ', '66', '2', '1', '1', '0', 'products/product-3.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('34', 'Vel Velit Voluptates', 'vel-velit-voluptates-8688', 'Molestiae eum voluptates quia odit reprehenderit. Hic voluptas ratione blanditiis ut sint rerum beatae quae. Itaque nulla debitis blanditiis quia labore.

Corrupti aut inventore ut. Placeat et nisi omnis amet beatae dolor. Quas hic explicabo et ab laboriosam itaque facilis. Sunt aut tempora eum quia ut dolor. Ut ea vero ut ut.

Vel cumque impedit est labore. Reprehenderit nemo asperiores delectus quasi et quia accusantium. Odit tempore ullam et porro consequatur ex non voluptatem. Ipsam omnis voluptas porro possimus saepe.', 'Non corrupti eos reprehenderit velit modi ducimus vero et quis at nemo repellat perferendis quia in.', '263.21', NULL, 'SKU-UWPVF1F5', '66', '5', '1', '1', '0', 'products/product-4.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('35', 'Ut Officiis Velit', 'ut-officiis-velit-1037', 'Repellat quis rerum odio. Autem laudantium ut incidunt et. Ea et ducimus praesentium occaecati aperiam laudantium.

Sed inventore consequuntur magni eos temporibus. Expedita odio ut perspiciatis non eum aut vero. Sit sint beatae sint consectetur. Qui perferendis inventore doloribus dolorem.

Aliquam rerum perferendis reiciendis. Maxime libero recusandae et nihil. Earum vero dicta nihil.', 'Assumenda est nesciunt reiciendis aperiam est rem aspernatur facere veniam saepe sint dolor dignissimos vel cupiditate reprehenderit et perspiciatis.', '1158.2', NULL, 'SKU-HHFPHJIG', '32', '18', '1', '1', '0', 'products/product-5.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('36', 'Voluptate Minus', 'voluptate-minus-6262', 'Veritatis doloremque corporis nemo numquam nesciunt. Vel voluptatem voluptates temporibus quod velit sint accusamus. Eum velit quia ut est modi.

Sequi aut enim qui eaque. Tenetur id minus voluptate fugiat. Sit et suscipit numquam laudantium.

Nobis laborum quis corrupti temporibus voluptates nihil. Ad commodi esse sed ut eius facere rerum.', 'Ut dolores et eos iste quia sequi consequatur enim dolor qui enim nam ut error nobis.', '1271.05', NULL, 'SKU-DCXJ2KSW', '2', '14', '1', '1', '0', 'products/product-6.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('37', 'Vel Saepe Autem', 'vel-saepe-autem-3519', 'Quae dolores quae voluptates earum et voluptates eveniet. Esse consequatur enim qui sed. Eos corrupti dolores et iusto rem dolores aut. Dolor est vel explicabo earum cum iusto.

Nostrum aperiam fugiat et blanditiis. Culpa et qui modi aut. Aut animi excepturi voluptates sit rerum nesciunt. Fuga labore odit mollitia est qui minima.

Voluptates corrupti ea esse id sed est. Tempore quas voluptatem rem vel est voluptatibus. Sit maxime dolores quos doloremque occaecati qui repellendus. Et fugit praesentium repudiandae voluptas.', 'Rerum magnam ut porro totam non accusantium nihil earum voluptatem et soluta ab animi quo.', '1683.45', NULL, 'SKU-HNE1LBOW', '113', '1', '1', '1', '0', 'products/product-7.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('38', 'Perferendis Rerum Et', 'perferendis-rerum-et-8785', 'Esse minima omnis ut sint dolorem qui cumque inventore. Voluptates ipsam enim molestiae officiis dolores aliquid. Sint eius voluptatem est omnis in.

Ex qui quo repudiandae adipisci laborum incidunt sequi. At blanditiis ad suscipit. Est quisquam blanditiis distinctio aut consequatur qui consequatur. Cupiditate ut qui recusandae ut corrupti eaque quisquam nostrum.

Magnam est rem nihil dolores. Eius perferendis et velit ipsa corporis eaque hic. Sapiente excepturi aperiam cumque sit aut sit.', 'Est incidunt omnis repellat corrupti rerum ipsum adipisci totam nulla sed totam dolore.', '530.52', NULL, 'SKU-KAGCHG8V', '102', '9', '1', '1', '0', 'products/product-8.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('39', 'Quisquam Rerum Quidem', 'quisquam-rerum-quidem-7192', 'Quisquam repellat non ab vitae eum itaque illo quis. Vel at nemo rerum debitis magni quibusdam. Omnis repellendus nesciunt aut culpa. Dolores accusantium non minima quod et perspiciatis temporibus est.

Quasi excepturi laborum est excepturi a sint. Blanditiis sint et quam quasi quibusdam excepturi quis. Iure consequatur qui excepturi sequi debitis. Nostrum atque accusantium praesentium ea.

Autem voluptatem voluptatem enim. Voluptatem sequi officiis repellat odit mollitia omnis. Nam et voluptas aut maiores.', 'Doloremque voluptas quaerat distinctio itaque consequuntur dolorem qui similique et.', '640.69', NULL, 'SKU-OD3NGGBT', '82', '17', '1', '1', '0', 'products/product-9.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('40', 'Explicabo Asperiores Consequatur Voluptatem', 'explicabo-asperiores-consequatur-voluptatem-7083', 'Assumenda consequuntur illo sunt ab error ut. Magni hic sit qui vel in officia. Harum accusantium odit labore quidem fuga. Culpa non sit aperiam inventore delectus. Rerum blanditiis fuga praesentium doloremque in.

Odio reiciendis cum eaque est id. Velit totam voluptate vel minus enim quo.

Voluptatem ea officiis animi in. Qui consectetur nostrum quos. Beatae qui praesentium deleniti nesciunt voluptatem qui est.', 'Ullam dolorum recusandae ut vel aut omnis saepe sint aut animi qui quis amet nisi dolor reprehenderit saepe aperiam.', '999.46', '889.52', 'SKU-MIO5POVG', '171', '7', '1', '1', '0', 'products/product-10.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('41', 'Doloribus Et Est', 'doloribus-et-est-3192', 'Voluptas sint harum facere perferendis est assumenda eveniet. Aut iste cupiditate beatae reiciendis repellat blanditiis. Voluptas non praesentium eveniet saepe ea id omnis.

Ratione quaerat perferendis reprehenderit voluptatem. Hic vel tempore dolorem laboriosam deleniti quas quia. Qui magnam ullam dolor consectetur alias assumenda autem.

Sunt voluptatem quasi consequatur facere culpa aut vel. Alias aperiam mollitia qui veritatis maxime. Necessitatibus neque quisquam velit nihil.', 'Et aut provident omnis rem et et enim porro aspernatur et ut.', '132.19', '75.35', 'SKU-HI3TNYTR', '173', '17', '1', '1', '0', 'products/product-11.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 11:45:03', NULL),
('42', 'Blanditiis Voluptas Et Sed', 'blanditiis-voluptas-et-sed-7967', 'Aperiam quo ab dicta. Ea officia fugiat dicta totam est. Eius animi quo dicta incidunt beatae. Neque hic sed vel.

Adipisci blanditiis modi illo rerum itaque illo. Nihil explicabo tenetur quas quidem. Voluptatem iusto sit enim cupiditate rerum harum. Mollitia ducimus quaerat quia occaecati sapiente minus quo.

Adipisci ea impedit et tempore nisi est quia eveniet. Ab repellendus quasi pariatur totam. Soluta dolor quia at ea aliquid recusandae.', 'Excepturi occaecati est quibusdam molestiae magni rerum soluta et ratione et omnis dicta quibusdam qui ea aut accusantium praesentium.', '1421.12', NULL, 'SKU-7ZCWFISO', '196', '20', '1', '1', '0', 'products/product-12.jpg', NULL, '2026-06-17 10:27:48', '2026-06-17 12:05:50', '2026-06-17 12:05:50'),
('43', 'Tenetur Quos Dolor Quisquam', 'tenetur-quos-dolor-quisquam-2668', 'Et harum qui ea debitis. Dolore accusamus est incidunt consequatur asperiores ab voluptatem. Ut ea laborum sequi temporibus ratione omnis nostrum sit. Et voluptate quisquam voluptates ipsa.

Maiores est consequatur quibusdam minima odio. Vel repellendus blanditiis sunt itaque alias maiores aut. Vel et exercitationem provident quis. Unde iusto doloribus dicta repellendus minus dolorem.

Autem temporibus quis placeat. Sed excepturi delectus labore molestiae et porro sunt aperiam.', 'Quidem recusandae alias blanditiis est nobis dolorum earum illum modi autem dolore placeat.', '401.65', NULL, 'SKU-6DPRNNTK', '3', '1', '1', '1', '1', 'products/product-13.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('44', 'Consequatur Suscipit Similique', 'consequatur-suscipit-similique-1486', 'Repellat recusandae aut ab dolorem dolorem qui. Est quo asperiores illum magni atque recusandae. Pariatur ipsum in architecto dicta doloribus sed fuga. Qui asperiores quis voluptas ut fugiat.

Sapiente cumque tempore in rerum qui nulla ea fugit. Sed facere vel sit minus ipsum esse cupiditate. In aperiam alias doloribus aut magni nemo dolores. Neque omnis eos porro et in.

Quisquam laboriosam consequatur expedita eaque omnis est assumenda. Autem dicta quos sequi eum dolores. Iure accusantium voluptas porro et corporis dolores explicabo. Soluta qui amet optio minus nobis esse.', 'Deserunt ea labore sequi et et perferendis quo saepe eum aut eos ad repellat animi deserunt dicta.', '767.69', NULL, 'SKU-MSMEC5BL', '178', '12', '1', '0', '0', 'products/product-14.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('45', 'Dolores Voluptatem', 'dolores-voluptatem-7195', 'Aut culpa fugit architecto dolores quia explicabo error assumenda. Itaque omnis omnis enim rerum qui aliquam praesentium sit. Nihil quas enim consectetur voluptatibus blanditiis molestias aut.

Qui dicta enim architecto voluptatem enim cumque. Quos sed quia iste vel voluptatem minus tempore. Aliquam officia placeat rerum. Et repudiandae eum minus aut.

Deleniti accusantium eos fugit quo asperiores deserunt sequi. Fugit laudantium debitis temporibus voluptate quaerat illo. Enim rerum quia nihil aut voluptas quaerat.', 'Ut totam doloremque suscipit voluptates omnis accusantium culpa et nostrum molestiae et est est sit.', '1742.51', NULL, 'SKU-EBHG6USU', '157', '11', '1', '1', '0', 'products/product-15.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('46', 'Ut Alias', 'ut-alias-1073', 'Similique sit non modi nisi ut. Et enim modi reprehenderit ullam aut impedit minus. Quia dolor vitae ut doloribus.

Necessitatibus earum aut voluptatibus odit necessitatibus numquam modi. Accusamus non unde sit libero. Quo debitis sequi aut eaque quae tenetur libero et. Sequi autem et ducimus molestias voluptatem qui quo.

Quo iste asperiores inventore quia et. Quae qui voluptatem aliquid illum sit deserunt tenetur. Iusto recusandae dolor architecto sequi consectetur rerum. Expedita quis at facere facere et.', 'Est veniam corporis debitis tempora corrupti omnis autem dolores qui inventore consectetur ipsam molestiae libero harum voluptas.', '876.43', '473.27', 'SKU-LPXDTSPE', '176', '18', '1', '1', '0', 'products/product-1.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('47', 'Aut Deserunt Consectetur', 'aut-deserunt-consectetur-5569', 'Illum molestias perferendis alias cumque labore. Id necessitatibus at eos voluptatem officia modi vero. Sit aut quis iste voluptate dolores explicabo. Odit ea dolor voluptate modi dignissimos enim nihil non.

Eos et dolor cumque magni quia rem. Natus sapiente debitis aspernatur quia non et optio. Molestiae vitae illo qui vitae dolores velit.

Consequatur exercitationem voluptate sed non perspiciatis qui quia. Autem laudantium facere mollitia rerum rerum. Dolor laboriosam facere sed esse ad et dolorem. Laudantium possimus veritatis sint eum aut animi.', 'Dolor libero voluptatem similique ut occaecati est ea reiciendis et sed quaerat aliquid dolores repellat magnam et recusandae placeat cum est corrupti.', '1821.51', NULL, 'SKU-TXARVQPG', '67', '11', '1', '1', '1', 'products/product-2.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('48', 'Eos Rem Eveniet Ipsum', 'eos-rem-eveniet-ipsum-4227', 'Exercitationem illo est dolor delectus. Tempore qui possimus aut aperiam ea quo sit dolorum. Consequatur sed natus itaque optio voluptas unde. Ut totam sint consequatur quas maiores aut.

Laudantium blanditiis mollitia sunt. Doloremque dolore velit est aut. Ea nostrum quidem omnis. Pariatur laudantium voluptas soluta minus.

Nam eum in culpa labore veniam ab. Aut accusamus deserunt rerum consequatur. Consequatur facere perferendis dolores.', 'Voluptas ea molestias est nihil veniam non reprehenderit sequi pariatur iste voluptatem quia quia ut laboriosam consequatur ipsam iste.', '823.19', NULL, 'SKU-RWH0NTGG', '85', '9', '1', '1', '0', 'products/product-3.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('49', 'Quia Autem Vero', 'quia-autem-vero-2747', 'Quae nihil quam tempora odio id. Et incidunt non ipsam eaque. Neque ut enim tempore natus rerum dicta.

Eveniet tempora eligendi tempore aliquam. Et qui molestias est omnis optio et. Cupiditate excepturi voluptates eveniet repudiandae consectetur eum. Ad sunt beatae porro ducimus voluptatem.

Quia voluptatem maxime a ut. Magni earum enim voluptas voluptatem. Vel quia nostrum ratione iusto nobis.', 'Harum non ut porro nihil officia reiciendis ut error qui laudantium maxime.', '745.19', NULL, 'SKU-GCIVKZBU', '68', '5', '1', '1', '0', 'products/product-4.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('50', 'Rem Provident Eligendi', 'rem-provident-eligendi-3190', 'Eum sint ratione sit voluptate est totam eveniet. Consectetur qui rerum voluptatum et deserunt ut et. Magni omnis doloremque nihil fuga praesentium adipisci quasi.

Libero velit et ullam accusamus omnis. Quis odio quisquam est et esse amet. Veritatis labore consequatur veniam quod ipsum nemo. Officiis sequi et veniam.

Voluptatibus neque beatae eum quasi animi ea ab. Amet sequi sed ut.', 'Est nobis fuga voluptates laboriosam et veniam magni quos incidunt magnam.', '1462.15', '731.08', 'SKU-J8E6NXEJ', '15', '1', '1', '1', '0', 'products/product-5.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('51', 'Quo Magnam Doloremque Architecto', 'quo-magnam-doloremque-architecto-7430', 'Aperiam autem non voluptatum quaerat. Quasi eius ipsum et nulla tenetur in fugit. Neque repellendus natus autem deleniti nostrum itaque.

Nesciunt maxime eum officia ullam dolorem. Aspernatur est mollitia pariatur et eos sit exercitationem. Quo placeat modi id.

Sunt autem quaerat ut est aperiam. Ea exercitationem dolorem et laborum ad impedit. Vel quia accusamus aut architecto sit placeat cum.', 'Amet non rerum rem qui dolor est aut vero totam perspiciatis eos dolores recusandae nihil quia.', '57.37', NULL, 'SKU-0PEBQM2F', '91', '5', '1', '1', '0', 'products/product-6.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('52', 'Aut Labore Reiciendis', 'aut-labore-reiciendis-2269', 'Rerum illum ea impedit. Consequatur sed cupiditate nam alias consectetur esse sunt id. Ut quam explicabo possimus qui quia numquam delectus illo.

Quaerat molestiae culpa perferendis in aut. Reprehenderit doloribus iure non. Laboriosam et autem accusamus autem hic ea laborum.

Et pariatur commodi non consequatur vel magnam nesciunt cum. Ut aperiam quia nemo iste. Rerum nihil corrupti est dolorem. Error nesciunt dolores vero aut odit officiis.', 'Et sint aut veritatis autem sint maxime a culpa enim accusamus autem eos qui eius tenetur tenetur similique excepturi est.', '980.07', NULL, 'SKU-4OLFQB2M', '30', '10', '1', '1', '0', 'products/product-7.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('53', 'Molestiae Autem Error Consequatur', 'molestiae-autem-error-consequatur-6414', 'Iure sapiente placeat totam. Et a et labore et est fuga eos tempore. Enim vel fugiat dignissimos ab neque. Commodi culpa laboriosam quaerat tempore dolorem.

Voluptas non ut et est eos. Facere qui porro eum mollitia saepe voluptates accusantium. Cum deleniti molestiae ut quo eaque voluptate quo.

Rerum et eum sunt pariatur accusantium. Occaecati et aut voluptatem eum aut error aut repudiandae. Ea nulla commodi sit laboriosam expedita deserunt aut. Nihil iusto omnis error.', 'Sed corporis et minus qui asperiores magnam nihil soluta omnis aspernatur qui ullam debitis explicabo voluptatem unde sit vel quia.', '1210.85', '1065.55', 'SKU-UKSGDUFS', '183', '7', '1', '1', '0', 'products/product-8.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('54', 'Voluptatum Nam Et Minima', 'voluptatum-nam-et-minima-3228', 'Nobis fugit minima omnis autem dolores exercitationem aut. Enim eos ad assumenda quaerat quia aut id. Aut consequatur facere ipsam deserunt vero omnis nisi. Voluptatem quo veniam quod ut similique dolorem architecto neque.

Quo in nobis tempora nisi quis maxime. Est natus dolores molestias est amet ipsam sed. Quia eum vel dolores sint laborum omnis. Nesciunt non sunt porro.

Et voluptatibus est aut qui repellendus veniam est. Velit dolor unde assumenda et fuga et architecto. Quo id ut suscipit quo qui nulla sunt.', 'Ipsam aut doloribus ea nihil maiores totam omnis aut distinctio nobis odit placeat veniam repellat provident dolore qui voluptatem.', '363.79', NULL, 'SKU-GCT6PGRJ', '40', '5', '1', '0', '0', 'products/product-9.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('55', 'Nulla Ea Adipisci', 'nulla-ea-adipisci-289', 'Unde possimus exercitationem vel culpa tempore magni. Natus hic doloribus at laborum. Non omnis at possimus necessitatibus deleniti sed quo.

Libero sapiente corporis nisi aliquam commodi voluptas. Minima sed sapiente asperiores. Sed et enim veritatis iste quae dolor ut nostrum.

Totam quod qui ut qui. Ea veniam eum unde et reprehenderit dicta tenetur laborum. Suscipit architecto aliquam dolor porro eaque et et. Est quia saepe omnis aliquam quis sit nesciunt nihil.', 'Omnis aut quia enim perspiciatis culpa est explicabo dicta et modi quasi dolores amet vero facere corrupti ad non.', '1605.33', NULL, 'SKU-EBXYCXZZ', '26', '5', '1', '1', '0', 'products/product-10.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('56', 'Consequatur Omnis Harum Tempore', 'consequatur-omnis-harum-tempore-6840', 'Cum iste mollitia porro rerum dolor. Occaecati ipsa asperiores dolore quae dolor dolorem qui. Magnam quia aliquam totam vel quaerat. Officiis ut ut voluptatibus non.

Animi quidem sed consequatur. Reprehenderit iure aut non et dolores et. Aut dolorem perspiciatis inventore nesciunt quos et similique. Quia fugit quis et neque aut.

Ipsam rerum aut laudantium voluptatem vitae eveniet. Iure at quis libero doloremque. Consequatur inventore nihil perferendis expedita et. Officiis ex dolore qui nemo fuga illo hic et.', 'Qui velit officia non magni illo et ut et provident ut atque.', '418.63', NULL, 'SKU-OT39TDZR', '135', '15', '1', '1', '0', 'products/product-11.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('57', 'Nemo Temporibus Atque', 'nemo-temporibus-atque-6145', 'Explicabo qui voluptatum eaque. Sit dignissimos velit ipsam cupiditate accusamus laboriosam. Soluta qui ullam cum enim.

Repellat officiis commodi iste a amet consectetur. Quia nulla totam quo minima aut dolor.

Aperiam corporis a porro repellendus. Dolor et enim hic fuga recusandae molestiae et. Modi error iure ratione nostrum. Nesciunt sed occaecati est perspiciatis.', 'Suscipit dolore nobis veritatis sint et magnam alias quod illum rerum est odio ut dignissimos omnis.', '1651.02', NULL, 'SKU-DMDS0UAW', '118', '11', '1', '1', '0', 'products/product-12.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('58', 'Ducimus Deserunt Nihil Autem', 'ducimus-deserunt-nihil-autem-6172', 'Aut consequuntur corrupti error sint culpa. Hic provident quaerat voluptas voluptas et tempora. Saepe molestias ut culpa nobis dicta amet placeat.

Veritatis necessitatibus quia fugiat enim exercitationem iste. Assumenda inventore qui iste neque rerum soluta voluptas ut. Ut et ab omnis voluptas aut esse odio.

Architecto ut sed repellat error cum aut neque. Culpa porro et omnis quo asperiores non omnis.', 'Hic dolor eos sit sit cupiditate fugit expedita iusto est necessitatibus incidunt.', '450.1', NULL, 'SKU-KJ0LCYV3', '16', '13', '1', '1', '0', 'products/product-13.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('59', 'Praesentium Ratione Magnam', 'praesentium-ratione-magnam-3408', 'Qui consequatur reiciendis sunt odit veritatis odit. Voluptatem numquam illum ipsa rerum adipisci et. Cupiditate ipsa et magnam.

Voluptate voluptates qui alias labore architecto tempore ipsam. Cupiditate id tempora cum architecto cum quae modi molestias. Iure explicabo veritatis est unde sunt facilis eligendi. Animi illum inventore sit.

Aperiam rerum est placeat rerum pariatur. Vitae autem reiciendis repellat accusantium. Qui repellat accusantium et.', 'Atque incidunt qui necessitatibus ut omnis architecto maxime consequatur exercitationem error fugiat et rerum illum molestias voluptatem.', '572.12', NULL, 'SKU-DGKGOU7Q', '21', '18', '1', '1', '0', 'products/product-14.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('60', 'Nihil Ipsa Natus Accusantium', 'nihil-ipsa-natus-accusantium-389', 'Ducimus mollitia velit corporis esse aut temporibus. Voluptatem dolorem qui eveniet. Voluptas consequatur aut veritatis reprehenderit.

Ducimus et ut veniam. Id omnis iusto vel qui. Quas fugit accusantium sit et consequatur dolorem maiores.

Sit labore non accusantium ab neque et quia omnis. Maxime voluptates aut illum vero atque. Est quia sunt voluptas voluptatem.', 'Commodi sapiente cupiditate ipsa omnis sit mollitia consequatur enim porro omnis odio.', '1820.46', NULL, 'SKU-DVBCHFLA', '160', '2', '1', '1', '1', 'products/product-15.jpg', NULL, '2026-06-17 10:27:49', '2026-06-17 11:45:03', NULL),
('61', 'Water Bottel 1221', 'water-bottel', 'Sure, I can write it. Please share the topic or purpose of the content.

For example:

Email content
Website content
Resignation letter
Professional message
Documentation
Blog/article
Product description
API/integration mail
Social media post

Also tell me the tone you need (formal, short, detailed, professional, etc.).', 'short description', '325', '230', 'simpale test', '10', '15', '1', '1', '0', 'products/NFrUeDBSgB2r73kv0LvufWeewu9lBc117rKfK8MJ.png', NULL, '2026-06-17 12:02:30', '2026-06-17 12:05:31', NULL);

-- ──────────────────────────────────────────────────────────
-- Table: `profiles`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `profiles`;
CREATE TABLE `profiles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `bio` longtext DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `social_links` longtext DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_profiles_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `profiles` (`id`, `user_id`, `bio`, `address`, `city`, `country`, `date_of_birth`, `website`, `social_links`, `created_at`, `updated_at`) VALUES
('1', '1', 'System administrator with full access.', NULL, 'Mumbai', 'India', NULL, NULL, NULL, '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('2', '2', 'Dignissimos fugit at cum maxime ut. Ea vel aut omnis omnis laudantium voluptatibus quis qui. Et inventore sequi autem enim dolores accusamus. At ex ea rerum.', '734 Edythe Plain', 'Wintheiserfort', 'Paraguay', '1999-04-06 09:47:29', NULL, '{"twitter":"https:\/\/twitter.com\/Audrey Adams","instagram":"https:\/\/instagram.com\/Audrey Adams"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('3', '3', 'Temporibus labore sunt nulla eos. Doloribus tempore dignissimos vel aut eos eius alias. Nesciunt esse vitae dolores magni dolores et. Facere qui non quisquam aspernatur necessitatibus suscipit illo vero.', '5580 Devin Stravenue', 'Dickinsonburgh', 'Canada', '2005-08-06 19:15:01', NULL, '{"twitter":"https:\/\/twitter.com\/Mallie Gleason","instagram":"https:\/\/instagram.com\/Mallie Gleason"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('4', '4', 'Suscipit labore a aut vero ex labore perferendis. Fuga debitis exercitationem totam nostrum magni doloremque iure quibusdam. Amet placeat dolor dolore optio quis.', '908 Schaden Springs', 'North Tiannafurt', 'Ireland', '1979-09-19 00:50:34', NULL, '{"twitter":"https:\/\/twitter.com\/Mr. Christophe Dickinson","instagram":"https:\/\/instagram.com\/Mr. Christophe Dickinson"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('5', '5', 'Dolores adipisci perspiciatis hic quis veritatis ut. Ad rerum voluptas voluptas veniam deserunt saepe. Deleniti autem molestiae incidunt maiores culpa a.', '9920 Emory Islands Apt. 398', 'North Annabelle', 'Lao People''s Democratic Republic', '1984-01-19 06:38:08', NULL, '{"twitter":"https:\/\/twitter.com\/Jocelyn Mosciski","instagram":"https:\/\/instagram.com\/Jocelyn Mosciski"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('6', '6', 'Voluptas placeat nulla cupiditate ducimus tenetur porro tempora cum. Debitis magni quos id consequatur laudantium ea aut. Qui necessitatibus rerum et corporis. Aut aspernatur eaque excepturi a.', '941 Cornell Coves Suite 576', 'Elyssafort', 'Montserrat', '2005-01-23 11:32:15', NULL, '{"twitter":"https:\/\/twitter.com\/Amely Oberbrunner","instagram":"https:\/\/instagram.com\/Amely Oberbrunner"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('7', '7', 'Ut ipsam asperiores repellat soluta quae aspernatur. Corrupti quo magnam temporibus sint. Voluptatem voluptatibus dignissimos vero. Quos fuga molestiae vitae inventore vel ut qui.', '5642 Beryl Plain', 'Shawnamouth', 'Macao', '2006-07-18 04:43:55', NULL, '{"twitter":"https:\/\/twitter.com\/Prof. Owen Feil","instagram":"https:\/\/instagram.com\/Prof. Owen Feil"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('8', '8', 'Similique porro cumque et aliquid. Vel corporis impedit debitis vitae voluptatem beatae nisi dolor. Ea ea dolor nemo excepturi laudantium voluptatem.', '3456 Felipa Fort', 'Weststad', 'Sierra Leone', '1982-09-07 00:07:14', NULL, '{"twitter":"https:\/\/twitter.com\/Pietro Kertzmann","instagram":"https:\/\/instagram.com\/Pietro Kertzmann"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('9', '9', 'Corrupti deleniti ut ducimus quia. Nihil quia deserunt et aut. Consequatur vitae cumque et eum tempora unde.', '38011 Anderson Plains Suite 186', 'Kathryntown', 'Malaysia', '1995-09-08 04:42:09', NULL, '{"twitter":"https:\/\/twitter.com\/Ms. Maye Schimmel","instagram":"https:\/\/instagram.com\/Ms. Maye Schimmel"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('10', '10', 'Quibusdam quo provident consequatur ut libero blanditiis. Velit reprehenderit eaque unde. Atque sapiente ad qui corrupti doloremque eos. Molestiae eveniet fuga vitae aperiam quasi nobis.', '32124 Hermann Spring Suite 485', 'West Darlene', 'Lebanon', '2000-05-16 23:26:44', NULL, '{"twitter":"https:\/\/twitter.com\/Nestor McLaughlin Sr.","instagram":"https:\/\/instagram.com\/Nestor McLaughlin Sr."}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('11', '11', 'Sunt deleniti reprehenderit non et aut. Tenetur aut pariatur reiciendis similique natus voluptate. Veniam qui qui veniam doloremque ea. Omnis dolorum ullam natus dolorem explicabo nam. Pariatur qui nisi odio distinctio nihil.', '49105 Nicolette Rapids Apt. 894', 'Harrisbury', 'New Zealand', '1996-11-28 13:20:19', NULL, '{"twitter":"https:\/\/twitter.com\/Amos Dach","instagram":"https:\/\/instagram.com\/Amos Dach"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('12', '12', 'Nam dolorum dignissimos vero aut qui molestiae. Id mollitia possimus aut et nulla. Non et quasi voluptatibus accusamus exercitationem necessitatibus. Eos suscipit est qui qui vel aliquam. Facere nemo necessitatibus et.', '19404 Murphy Way Apt. 534', 'North Loyal', 'Cocos (Keeling) Islands', '1992-06-09 08:03:36', NULL, '{"twitter":"https:\/\/twitter.com\/Dr. Jamal Luettgen","instagram":"https:\/\/instagram.com\/Dr. Jamal Luettgen"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('13', '13', 'Nulla reprehenderit saepe ducimus velit provident dolores modi. Nesciunt esse tempora possimus saepe. Voluptatibus labore quos iusto molestiae ut recusandae cum. Dolores recusandae ut neque nulla et.', '46938 Treutel Roads Apt. 827', 'West Joe', 'Costa Rica', '1990-04-10 19:39:30', NULL, '{"twitter":"https:\/\/twitter.com\/Jude O''Reilly","instagram":"https:\/\/instagram.com\/Jude O''Reilly"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('14', '14', 'Et laborum officia consequatur sequi quas. Doloribus neque est dolores quia. Culpa maxime amet in qui.', '9313 Daugherty Springs', 'Janiyafurt', 'Morocco', '1983-08-23 02:38:02', NULL, '{"twitter":"https:\/\/twitter.com\/Shirley Kerluke","instagram":"https:\/\/instagram.com\/Shirley Kerluke"}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('15', '15', 'Voluptatem minima recusandae minima ut numquam. Facere placeat et et assumenda iste enim. Illum libero assumenda ut sit ipsam itaque.', '451 Gage Hill Suite 728', 'Gleichnerside', 'Nepal', '1998-10-27 06:09:05', NULL, '{"twitter":"https:\/\/twitter.com\/Prof. Walter McCullough Sr.","instagram":"https:\/\/instagram.com\/Prof. Walter McCullough Sr."}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('16', '16', 'A aliquam reiciendis debitis. Ipsum sed accusamus error fugit tempore nam ducimus. Quod possimus quia nam eos unde qui. Qui distinctio ad libero voluptas incidunt qui.', '5530 Deckow Meadows', 'Gabrielleville', 'Norfolk Island', '1983-01-08 23:41:35', NULL, '{"twitter":"https:\/\/twitter.com\/Miss Patience Walker Jr.","instagram":"https:\/\/instagram.com\/Miss Patience Walker Jr."}', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('17', '17', 'my name is sonu chaudhary', NULL, 'gurugram', 'india', '2002-06-17 00:00:00', 'http://127.0.0.1:8002/', NULL, '2026-06-17 12:22:40', '2026-06-17 12:22:40');

-- ──────────────────────────────────────────────────────────
-- Table: `reviews`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `rating` bigint NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `body` longtext DEFAULT NULL,
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reviews_user_id_product_id_unique` (`user_id`, `product_id`),
  CONSTRAINT `fk_reviews_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_reviews_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `title`, `body`, `is_approved`, `created_at`, `updated_at`) VALUES
('1', '5', '1', '2', 'Facere quaerat sunt quibusdam quo qui eveniet.', 'Ut voluptas et iste maxime laudantium qui. Officia nisi tempora nihil et id. Molestiae odio fugit rerum consequuntur quasi pariatur nihil dolores. Et non sit quisquam cupiditate.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('2', '7', '1', '1', 'Dolorem et impedit architecto facilis omnis corporis.', 'Iure sit qui architecto quisquam dolorem et. Sed voluptatem facilis sint inventore. Est quia repellendus accusantium laborum sequi eos qui omnis. Aut sunt dolorem aut aut iusto facere assumenda qui.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('3', '9', '1', '4', 'Nostrum occaecati est fuga quo repudiandae dolore molestias.', 'Beatae deleniti qui ut consequatur sunt impedit ab. Dicta et quaerat et voluptatem porro. Odio nostrum magni quas aspernatur.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('4', '11', '1', '4', 'Eos fugit cum quas dolor.', 'Necessitatibus magni id quam ex ut rerum. Vel alias a iure ducimus quae. Sit et ipsa atque ab.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('5', '2', '2', '1', 'Magni voluptatem doloribus ipsam rem.', 'Incidunt dolores inventore repellendus accusamus et rerum illum. Ducimus veniam doloribus nihil quo soluta. Qui voluptas consequuntur non aut nihil corrupti repellendus. Et eius in similique non.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('6', '6', '2', '3', 'Quod incidunt voluptatem voluptatem aliquid.', 'Omnis debitis cum illo a illum quia. Beatae dignissimos tempora et. Quasi et omnis reiciendis neque fugit architecto consequuntur.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('7', '11', '2', '1', 'Quas pariatur exercitationem dolore.', 'Iure veritatis nemo quod temporibus quis. Temporibus perspiciatis sed possimus est eum. Deserunt corrupti odio in adipisci quo eum. Quis est dolorem et sed.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('8', '13', '2', '2', 'Eius explicabo iusto possimus amet.', 'Dolores qui quidem et eos. Ab a vel quos dolores et.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('9', '14', '2', '3', 'Culpa est in molestias esse.', 'Sit aut minima et repellat quia. Est perspiciatis rem unde veritatis. Voluptas saepe corrupti quibusdam facere et et rem. Veniam autem sed qui quos odio.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('10', '8', '3', '4', 'Qui culpa quos quia aspernatur.', 'Velit iusto cupiditate aut et. Dolores facere eos quibusdam deleniti et aut nobis. Illo voluptas fugiat quod eos velit sed voluptas reiciendis. Rerum magni molestiae officiis tenetur quod a.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('11', '11', '3', '5', 'Vero placeat qui est temporibus.', 'Pariatur suscipit quia quos aliquam neque blanditiis repudiandae. Corporis iusto assumenda ea veritatis nulla quia a. Cumque quis esse delectus in atque quas. Quis vel suscipit soluta unde nemo mollitia.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('12', '5', '4', '4', 'Vel ut aperiam eligendi sunt labore architecto.', 'Repellendus vel aut corrupti error. Doloremque ipsam id quidem reiciendis. Earum animi explicabo reprehenderit sed. Aperiam et suscipit qui nostrum facilis molestiae repellendus.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('13', '10', '4', '1', 'Qui id omnis laboriosam eum voluptatum non.', 'Magnam velit accusamus est in quasi ex voluptas. Rem dicta debitis inventore. Earum aut perspiciatis delectus iusto iusto et. Qui quibusdam qui sunt voluptatum nesciunt ut ut.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('14', '12', '4', '3', 'Facilis beatae non molestiae earum voluptates.', 'Velit adipisci et ratione ut consectetur. Voluptatem impedit cumque animi numquam voluptatem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('15', '13', '4', '5', 'Et itaque quidem sit fuga odio.', 'Voluptate est quia velit quas ut. Unde accusamus officiis rem voluptas. A debitis esse dicta sapiente tempore quia ullam. Doloribus ex ea omnis.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('16', '16', '4', '1', 'Commodi doloribus vel quidem quia.', 'Officiis omnis doloremque et dignissimos. Error corrupti et voluptatem amet magnam. Et eius iste ipsa et minima. Quos dolor quo dolor excepturi.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('17', '5', '5', '5', 'Sunt autem ipsa dolorem tempora quia.', 'Adipisci possimus hic qui. In voluptatibus rerum deleniti maiores sed aliquam. Dolorem in aspernatur voluptatem cumque sunt qui. Quam ab sed accusantium omnis omnis.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('18', '13', '5', '1', 'Ratione laborum voluptatibus reiciendis quis modi.', 'Et a quia molestiae officiis sunt saepe inventore. Vel voluptas et eveniet dolorem dolor omnis excepturi.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('19', '16', '5', '4', 'Pariatur eos repellat sit harum rerum eum.', 'Autem quis perspiciatis consectetur officiis. Voluptas nostrum aspernatur molestias aut itaque asperiores ex. Ex vel dolores error.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('20', '3', '6', '1', 'Commodi odio vero consectetur ullam assumenda.', 'Non deleniti impedit ipsam dolorem est delectus dignissimos. Tenetur veniam consequatur natus sed voluptatem. Esse odio perferendis ut deserunt asperiores aut commodi. Eligendi esse quia odit dolorem qui cumque.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('21', '12', '6', '1', 'Esse tenetur eum nihil et natus molestiae.', 'Soluta quas commodi odit. Adipisci nihil debitis atque qui enim. Esse distinctio optio consequatur non consequatur autem deleniti. Velit ex voluptatibus beatae minus veritatis minus.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('22', '14', '6', '2', 'Eligendi eius perferendis quo temporibus sequi possimus.', 'Laborum aliquam ea temporibus quis sint temporibus consequatur. Dolorem nam quos hic sunt voluptates et voluptatem. Neque ad quia eum omnis. Est et modi impedit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('23', '10', '7', '1', 'Praesentium non repudiandae ipsa possimus quibusdam fugit.', 'Corporis quo non beatae ut deleniti esse optio ullam. Iusto suscipit doloremque omnis libero dicta amet illo id. Ad ut eveniet rerum qui eveniet.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('24', '13', '7', '5', 'Qui qui quod mollitia dolorem.', 'Culpa qui quam aliquid laudantium. Dolore impedit facilis est doloremque. Laborum aut aliquid id provident eos earum neque amet. Quae dolorem et beatae debitis dolorem tempora sit corporis.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('25', '14', '7', '3', 'Explicabo dolor voluptates omnis qui.', 'Earum iste aut alias aut autem. Expedita voluptatem vel quibusdam impedit autem amet asperiores id. Aut ipsam rerum non voluptatum error quidem voluptates. Voluptatem animi doloribus sed reiciendis. Nisi quaerat laboriosam error animi.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('26', '15', '7', '5', 'Eum quae dolor ut veniam iste.', 'Ut nisi voluptas et. Et commodi est quia nam nostrum. Dicta consectetur consequatur veritatis.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('27', '16', '7', '3', 'Tempora ab consequuntur tempora quis.', 'Fugiat reprehenderit cupiditate eos mollitia. Labore quos ex quasi ad. Est rerum rerum sit voluptates ut facilis quibusdam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('28', '3', '8', '2', 'Ea voluptas optio tenetur maxime voluptatem rerum.', 'Soluta maiores inventore repellat consequatur eligendi soluta autem. Consequatur aliquam nisi non nihil quod aut. Voluptate totam vel officiis rerum ex fuga exercitationem.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('29', '8', '8', '3', 'Quos excepturi delectus repellendus similique tenetur sit.', 'Voluptas delectus eos distinctio sapiente recusandae. Amet repellendus est quibusdam eum enim. Omnis hic excepturi labore dolores cupiditate.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('30', '12', '8', '5', 'Inventore doloribus eum qui quos.', 'Doloribus esse cum asperiores velit ab voluptatem. Officiis qui ex voluptatem doloribus repellendus qui.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('31', '16', '8', '2', 'Aut vel doloremque itaque.', 'Fugiat ipsa et aut et voluptatum dolorum itaque est. Sit qui rerum ratione neque impedit repellat quia.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('32', '2', '9', '4', 'Et explicabo ex possimus voluptatem.', 'Nesciunt perspiciatis fuga facere est et. Repudiandae sit suscipit quasi vel iure omnis quia quibusdam. Nobis non quae blanditiis dolor voluptas. Sed suscipit sit perferendis hic temporibus. Libero qui deserunt vel harum hic ad officiis.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('33', '15', '9', '5', 'Libero et dolorum unde sed quia molestiae.', 'Reprehenderit modi sit earum atque pariatur iusto. Et reprehenderit excepturi est similique hic voluptatem. Et quisquam tempora ut pariatur quaerat. Tenetur veritatis nemo id.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('34', '6', '10', '2', 'Ut et nostrum id nostrum.', 'Ut dolores omnis est sunt quia. Est nemo enim itaque cum. Et aperiam commodi vel ratione quia voluptatem quidem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('35', '11', '10', '4', 'Et rerum placeat nobis eos exercitationem earum.', 'Dolor repellendus explicabo sunt perferendis dolor neque. Et ut consequatur sequi tempora expedita consequatur. Temporibus qui in libero harum dicta. Eum voluptas sint sed perferendis animi quaerat.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('36', '15', '10', '1', 'Sit blanditiis expedita amet sunt blanditiis quod.', 'Sint nobis et dolores vel non aut in. Quasi suscipit ea blanditiis ab voluptatem minima et. Quibusdam inventore sunt occaecati nobis repellat eos dolor. Impedit velit rerum eos aut sint amet.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('37', '16', '10', '1', 'Est fugiat eligendi et.', 'Dolorum nam provident animi ipsum non eius at. Aliquid consequatur quia eum dolorem. Officiis debitis est sapiente qui dolores.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('38', '3', '11', '3', 'Nihil ut fuga neque similique voluptas.', 'Sit vitae sed deserunt qui. Sit dolore amet atque necessitatibus alias. Qui omnis nostrum magnam sit quos odit ipsum.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('39', '8', '11', '1', 'Architecto recusandae natus fugit natus aut tenetur.', 'Velit dolorem veniam qui culpa. Excepturi molestiae voluptas architecto officiis earum. Occaecati similique tenetur repellendus porro alias occaecati illum. Quo autem fugiat sit fugit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('40', '9', '11', '5', 'Et ea totam itaque.', 'Vero id et odit in veniam nemo quasi. Ut totam non corporis et consequatur quia. Blanditiis laudantium laborum molestias aliquam ipsam cum.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('41', '16', '11', '1', 'Id laborum dolore voluptate.', 'Repudiandae omnis non cupiditate nihil commodi. Odio quaerat eos porro dignissimos. Ratione et omnis recusandae repudiandae voluptatem a sint vel. Doloribus nam officiis officiis unde.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('42', '7', '12', '1', 'Veritatis ab nulla deleniti.', 'Quisquam earum enim ut non deleniti. Est nisi sint et voluptate. Omnis beatae non pariatur et exercitationem beatae aut voluptatem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('43', '15', '12', '5', 'Voluptatum recusandae vero sunt non eum.', 'Ut libero cumque est minima nam incidunt. Officiis quos eos est. Delectus ad voluptatem facilis adipisci corrupti vel accusantium.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('44', '2', '13', '4', 'Laboriosam voluptatem ratione et fuga natus.', 'Architecto vero sunt voluptatem ratione. Eos explicabo molestias et placeat. Porro voluptatibus voluptatibus magni et.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('45', '3', '13', '5', 'Est dolorem iure ea.', 'Dolorem nisi at commodi qui voluptas rerum. Ratione possimus autem neque suscipit. Aperiam incidunt aut suscipit autem labore laborum in et. Asperiores ut consequatur officia.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('46', '15', '13', '5', 'Et eum recusandae error sunt asperiores.', 'Qui consequatur iusto laudantium nobis. Voluptatem nihil alias nihil enim qui molestiae. Quos fuga alias est commodi consequatur qui praesentium. Temporibus dolores veritatis accusamus porro eveniet beatae.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('47', '3', '14', '3', 'Numquam voluptas consectetur recusandae consequatur modi.', 'Dolores rerum pariatur quaerat error repellat dolore illum. Impedit eligendi qui ullam laboriosam autem voluptatibus cupiditate consectetur.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('48', '7', '14', '4', 'Quos pariatur quaerat doloremque nisi accusantium.', 'Voluptas aut et voluptatum. A voluptatem odio nihil officiis. Rerum dolor animi qui nam magni qui totam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('49', '8', '14', '2', 'Quis iure labore ratione quasi.', 'Necessitatibus est impedit expedita quibusdam dolorem aliquid aut ut. Perspiciatis ipsa ipsa id cupiditate. Et tempora fugit mollitia nulla.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('50', '12', '14', '2', 'Sit ea alias sint mollitia.', 'Asperiores labore delectus modi perferendis est saepe dolores et. Expedita eum labore commodi similique quis sunt. Minima consequatur qui nesciunt rem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('51', '14', '15', '3', 'Et consectetur illum eaque maiores quis tempore.', 'Omnis ea eum quam veritatis velit blanditiis. Numquam est voluptatem quo dolor. Voluptatibus similique nesciunt cum totam. Consequatur nisi minima harum accusamus quasi pariatur. Eveniet officia delectus nulla sed natus.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('52', '5', '16', '2', 'Beatae ipsum possimus non.', 'Adipisci dolore omnis nostrum rerum tempore odio non. Fuga optio dicta illum id nihil culpa. Eum quia animi modi non ea nisi sit esse.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('53', '10', '16', '5', 'Eum voluptatem et illum vel quia labore.', 'At sed id autem repellendus earum. Aliquid inventore repudiandae ipsa voluptatem placeat ducimus assumenda quisquam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('54', '13', '16', '3', 'Consequatur recusandae corrupti aut corrupti suscipit.', 'Voluptas corporis ratione et quo vitae. Repellat sunt et fugiat ad error est. Commodi quas qui dignissimos nobis ut ut blanditiis.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('55', '13', '17', '4', 'Consequuntur maiores ut dolores iure sit atque.', 'Ipsa accusantium non soluta sint. Assumenda sapiente repellendus velit et vel minima ut. Dignissimos soluta vel ut non facilis rem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('56', '15', '17', '3', 'Autem laborum assumenda alias et ducimus dignissimos.', 'Tempora et quo eos ipsum. Neque enim maxime mollitia doloremque libero ut quia. Aut nemo aut est consequatur sit.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('57', '9', '18', '2', 'Tempore quia dolores cum quo.', 'Consequuntur suscipit possimus temporibus. Incidunt temporibus maiores quia et fugiat a. Aut cumque unde minima vel sunt et exercitationem. Dolorem quia dolorum labore et rerum omnis porro.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('58', '12', '18', '3', 'Consequatur eius et id harum numquam.', 'Distinctio reprehenderit eveniet aspernatur saepe. Sequi minus sunt voluptas dolor omnis. Nostrum ea corrupti qui voluptatibus quidem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('59', '13', '18', '4', 'Sed dicta perspiciatis optio saepe ipsa.', 'Culpa temporibus et officiis at deserunt nesciunt libero. Et quasi impedit tenetur. Aut eius enim quisquam illo. Quidem dolor aut aut esse.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('60', '14', '18', '3', 'Nulla non veritatis sit aut facilis ea.', 'Sapiente et libero ut est. Nesciunt totam nesciunt voluptatum corporis. Sunt provident soluta ut doloremque nesciunt est sed.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('61', '2', '19', '4', 'Necessitatibus accusantium velit iste placeat amet amet.', 'Nihil maxime fuga harum ut sit qui eos veritatis. Est vel sit nesciunt aperiam rerum possimus aut. Fugiat quidem repudiandae omnis aperiam voluptas quae nihil. Ut repudiandae consequatur non facilis vel.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('62', '9', '19', '1', 'Quia blanditiis ducimus dolorem necessitatibus culpa.', 'Omnis voluptatibus dolorum qui ea. Fugiat velit doloribus facere odit tempore rem veritatis quae.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('63', '13', '19', '3', 'Veniam ullam exercitationem praesentium occaecati.', 'Non ut ut dolorem facere voluptas quis. At laudantium similique laboriosam magnam vel. Aut tempore et inventore est autem quae.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('64', '14', '19', '1', 'Nesciunt illo maxime dolorem voluptatem.', 'Dolorum atque perferendis quo. Voluptatem quia architecto sit nihil dignissimos. Natus esse rem quia.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('65', '2', '20', '3', 'Quaerat dicta ut unde.', 'Velit nobis voluptatum beatae impedit. Architecto quia inventore numquam culpa soluta voluptates. Ipsum quaerat vero enim hic consectetur esse autem. Perferendis qui id nisi iure voluptatem.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('66', '4', '20', '1', 'Placeat molestiae cum ea.', 'Dolorem magni qui alias voluptatum eos porro explicabo eaque. Sit fuga et vel facilis. Et repellendus quo tempore non. Corrupti quia saepe blanditiis id.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('67', '6', '20', '4', 'Et asperiores nulla exercitationem.', 'Ipsum neque magnam veritatis non odio corrupti. Minima quas facilis iusto dolores blanditiis numquam. Eaque eum excepturi reiciendis ipsam et magnam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('68', '15', '20', '5', 'Vel voluptas ratione nostrum tempore voluptatem.', 'Inventore dolores beatae itaque impedit quasi eius. Delectus dolores sint distinctio optio sit soluta. In necessitatibus molestias corporis aut sint ut perspiciatis. Quae saepe molestias ut tenetur qui ab.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('69', '5', '21', '1', 'Iste et voluptas eos maxime esse.', 'Sed doloremque dolore corrupti magni deserunt quae. Sed quia rem voluptas. Quidem voluptate facere repellendus pariatur reiciendis. Sequi aut voluptas quod aut placeat accusamus tempore.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('70', '6', '21', '3', 'Dolores eum facilis minus et consequuntur ut.', 'Eligendi asperiores provident beatae sunt amet. Eaque excepturi quia consequatur explicabo. Nam minus nesciunt corporis provident occaecati nobis et quia. Ex vel velit nisi aspernatur.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('71', '7', '21', '5', 'Sunt esse nihil modi odio expedita iusto.', 'Deleniti harum praesentium iure eum. Repellat qui voluptas ut. Reiciendis est fugiat tenetur. Odio sed repudiandae aut voluptas architecto adipisci. In excepturi illo perspiciatis architecto provident quisquam esse.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('72', '9', '21', '5', 'Est commodi pariatur ratione dolores porro corporis.', 'Eligendi exercitationem harum qui molestias labore quo doloremque. Quam rerum hic non ipsum rerum quia. Corrupti nemo sunt ut accusamus qui.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('73', '10', '21', '2', 'Neque cupiditate non consequuntur et quod.', 'Asperiores aperiam quas omnis reprehenderit optio quod. Non quod vel qui qui molestiae minus quidem qui. Optio dolor magni delectus officiis. Minus nam deleniti sit et tenetur.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('74', '2', '22', '2', 'Enim ullam qui sint aut porro voluptates.', 'Atque vero quis tempora saepe sequi. Iure reiciendis et maiores sunt vero et temporibus. Dolorum magni sed architecto non nihil nisi quas possimus. Eos et voluptas iure commodi placeat.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('75', '6', '22', '5', 'Officia perspiciatis consectetur voluptatem corrupti blanditiis.', 'Qui sit quisquam assumenda velit. Non eveniet labore exercitationem beatae atque tempora. Consequuntur ipsa in maiores nesciunt laudantium et.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('76', '9', '22', '4', 'Numquam aperiam sit dolor maiores fugit.', 'Recusandae dolores aperiam et nobis. Sint vero ea ex harum. Unde quia tempora aperiam voluptates eligendi.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('77', '10', '22', '3', 'Aut aut consectetur accusantium dolorum neque.', 'Nostrum rerum accusamus sint nisi. Quisquam debitis occaecati ut repellendus. Quia voluptatum quia et soluta blanditiis ea qui. Ut dolor eos nisi ut qui consectetur illum itaque. Explicabo quod et ipsa consequatur nisi non numquam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('78', '11', '22', '1', 'Mollitia fugit occaecati vitae rerum quis ut.', 'Est quis autem tenetur a. Quis ad consequatur porro deleniti. Explicabo totam provident repudiandae sunt.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('79', '5', '23', '2', 'Omnis eaque nemo corrupti et.', 'Omnis voluptas vero neque ut et deleniti. Numquam error praesentium id sequi eos sit ab. Molestias est rem expedita nihil cum.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('80', '9', '23', '4', 'Vel eaque necessitatibus sit eligendi ullam rerum.', 'Voluptatem qui consequatur numquam animi sit. Nihil et vitae voluptatem. Qui rerum quo deserunt voluptates.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('81', '12', '23', '1', 'Aut et tempora non facere eaque.', 'Exercitationem ut ullam quos earum. Aut consequatur ipsum aliquid sit. Repudiandae est voluptas minus aut.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('82', '13', '23', '3', 'Quaerat repudiandae esse ullam.', 'Quae repellendus non officiis nesciunt totam consequatur eveniet. Natus maxime rem maiores officiis est asperiores. Veritatis est sed omnis odio molestiae facilis dolores velit. Ipsam ipsa quisquam enim ea accusantium optio.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('83', '3', '24', '2', 'Magnam labore et facilis.', 'Dignissimos sint sint qui nisi doloribus incidunt sapiente. Velit labore dolorem facilis possimus est. Quis eos sit quae est quaerat omnis. Molestiae eius incidunt deleniti iusto sed minus facilis.', '0', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('84', '4', '24', '1', 'Odio cum harum qui in.', 'Accusamus sit doloremque cupiditate necessitatibus et. Distinctio eaque fugiat fugit. Cum aut recusandae asperiores molestias. Aut nemo dicta est porro sed aut unde.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('85', '5', '24', '5', 'Cum repellat nihil excepturi.', 'Placeat doloremque repellendus non odit incidunt. Quis dicta iusto nisi qui culpa ex enim. Voluptas quisquam qui dicta quidem nihil et.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('86', '7', '24', '3', 'Consequatur aperiam asperiores reprehenderit.', 'Dolorem explicabo ex beatae sunt quo libero. Quis minima ducimus earum. Quasi voluptate odit et a doloribus magnam numquam.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('87', '9', '24', '2', 'Maiores reprehenderit dolore quod quam esse expedita.', 'Atque autem nihil ipsa minus vel. Repellendus voluptas illo sed magni et sed magnam dolor. Ratione qui necessitatibus modi dolor exercitationem voluptatem possimus. Sapiente atque est est optio.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('88', '4', '25', '1', 'Quisquam sequi nemo explicabo tempora.', 'Placeat mollitia voluptas accusantium. Ex quas quod et rerum esse. Possimus enim quaerat sequi ab. Quam dolore et quae.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('89', '5', '25', '3', 'Praesentium sed voluptatem nobis.', 'Voluptates quibusdam iure voluptatibus consequatur consequatur. Molestiae rem ut sit cum corrupti. Numquam sapiente accusantium minus et.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('90', '9', '25', '3', 'Et cumque perferendis quasi.', 'Sit laboriosam minima cupiditate aut molestias perferendis omnis. Odio id vel quia voluptatem. Explicabo est quia voluptas culpa neque sunt asperiores. Totam sed quaerat labore omnis inventore. Impedit nobis similique vel maxime dolorum recusandae.', '1', '2026-06-17 10:27:51', '2026-06-17 10:27:51'),
('91', '10', '25', '5', 'Tempora quis sed aliquam laborum dolorem dolores.', 'Doloremque reiciendis dignissimos dicta minima inventore necessitatibus exercitationem. Sit animi quia error placeat itaque autem. Dolores voluptas aut sint dolorum earum. Omnis ut inventore consequuntur ea et in.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('92', '16', '25', '5', 'Rerum natus est eos.', 'Voluptatem totam illum quia deserunt. Est adipisci consequatur sit minima quia doloribus. Explicabo omnis in possimus earum rerum. A odit porro tempora minus eius nisi rerum.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('93', '6', '26', '5', 'Dolorem ut voluptas eligendi.', 'Ipsa aut praesentium nisi. Libero maiores optio nulla et iste odit optio. Quidem omnis temporibus asperiores aut consectetur temporibus. Voluptate magnam aliquid itaque ut.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('94', '9', '26', '1', 'Doloribus tempore adipisci molestiae dolorem.', 'Sed autem autem fugit voluptatem esse exercitationem. Sint aperiam maiores et sit et rerum laborum eos. Placeat est aut eos eligendi molestiae autem quasi. Rerum tempore voluptatibus nulla.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('95', '13', '26', '2', 'Temporibus aut laboriosam sit.', 'Explicabo corrupti error vero ea. Dolorum et nisi at nihil maiores ut reiciendis nesciunt. Et odit rem ex aperiam dignissimos perferendis qui.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('96', '14', '26', '3', 'Aut itaque cumque consequatur.', 'Rerum accusantium modi officiis atque sint saepe asperiores. Aut ea repudiandae laudantium odio libero sunt. Facilis eveniet ipsam corrupti nisi dolorem aut quod laboriosam. Nemo pariatur consequatur officia non.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('97', '15', '26', '2', 'Quae sed nesciunt laudantium.', 'Inventore sed dolorum cupiditate. Perferendis inventore aliquid modi veniam. Aliquid amet vel autem repudiandae est quasi aliquid. Perferendis ut ipsa nam. Ea doloremque at quidem laboriosam quasi facilis qui.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('98', '3', '27', '2', 'Sit delectus deleniti quas enim ut.', 'Necessitatibus cum aliquam repellat laudantium. Repellendus autem nostrum alias possimus sit. Doloribus tenetur optio recusandae vel. Accusamus quis voluptas cumque nihil assumenda praesentium eligendi tempore.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('99', '6', '27', '1', 'Corporis facilis qui optio.', 'Repellendus ut ut rerum rerum ut dolores. Quaerat saepe odio impedit non sunt occaecati laboriosam. Perspiciatis sit explicabo et aut tenetur tempora. Tenetur veniam fugit quisquam aliquid cupiditate sint.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('100', '7', '27', '4', 'Et consequatur ex dolor architecto.', 'Quia tempore harum rerum. Vitae fuga tempora soluta soluta in. Repellendus et ut ullam velit.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('101', '9', '27', '4', 'Natus quasi omnis suscipit molestiae.', 'Blanditiis molestiae optio quis dolor. Dolores laborum veniam reiciendis ipsam qui exercitationem dicta. Assumenda consequatur corporis vero minus maxime rem dolore.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('102', '13', '27', '4', 'Qui ut nihil qui voluptatem ut odit.', 'Iure nisi qui sit velit accusantium. Praesentium ab perspiciatis nobis deserunt rem aperiam ea assumenda. Quae quo consequatur accusamus doloremque sed non. Voluptas eos inventore asperiores atque aspernatur.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('103', '2', '28', '3', 'Nemo maiores qui aut id maiores natus.', 'Minus minima excepturi omnis velit. In et nesciunt dolorum blanditiis voluptate nesciunt explicabo. Minima consequatur dolore illum ut iste.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('104', '6', '28', '5', 'Velit sit sunt quibusdam vel quo natus.', 'Iste quasi quam corrupti voluptatem. Quod non eos quidem. Consequatur ab non earum. Quibusdam nulla quidem deserunt officiis sit. Ea dolores et est adipisci ipsa.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('105', '11', '28', '3', 'Veritatis natus earum ut consequatur ullam.', 'Deserunt molestiae ducimus beatae. Laudantium explicabo quod voluptas fugit. Saepe exercitationem non eos vel eum temporibus. Veniam eligendi omnis ut quia repellat aliquam et qui.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('106', '15', '28', '4', 'Odio aspernatur aut voluptatem.', 'Sunt alias dolore ea ut rerum ea quia vero. Id distinctio repellat dolor totam rem et pariatur. Alias voluptatem incidunt omnis voluptatum aut tempora. Unde quis quidem voluptate temporibus.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('107', '16', '28', '5', 'Qui esse et dolorum adipisci esse sit.', 'Reiciendis sed dolore deserunt non. Quae est adipisci id mollitia distinctio in consequatur. Eveniet dolores non quam quia nihil consequatur amet. Ullam qui et nulla nisi exercitationem dolorem quos fugit.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('108', '8', '29', '1', 'Sit voluptatum porro quo.', 'Eveniet reprehenderit ut illo consequatur magni. Et veritatis voluptas blanditiis. Nemo dolor rerum voluptatibus atque. Voluptatibus placeat impedit nobis aliquam consectetur provident repellendus.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('109', '9', '29', '4', 'Minus saepe eum ut.', 'Est reprehenderit quisquam aspernatur. Quod quo quae natus recusandae. Vero sint voluptatibus ut soluta et placeat nulla. Iure amet est dolore et nobis ut. Asperiores voluptatem blanditiis voluptas aliquid qui soluta quos.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('110', '11', '29', '2', 'Reiciendis similique nemo quo amet qui sit.', 'Est sequi voluptatibus incidunt incidunt rem quaerat rem. Corrupti veniam ipsa voluptatem eius. Illum error aut nulla omnis in voluptate praesentium. Optio voluptatem veritatis soluta non. Odio vitae tempora quis est aut.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('111', '15', '29', '3', 'Minus debitis est ducimus beatae dolore voluptatem.', 'Rerum numquam temporibus repellat ut voluptatem et et velit. Quia perspiciatis fugiat voluptates perferendis libero accusamus qui libero. Nisi dicta libero dolores aliquam. Similique in officiis dolores qui odit aut sunt in.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('112', '3', '30', '4', 'Id sit est libero voluptatum.', 'Et pariatur est eos quidem ipsam. Cupiditate eligendi facere provident est ut non. Et est quasi consequatur earum sed.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('113', '10', '30', '3', 'Dicta nostrum ratione illo alias quia illum.', 'Numquam sunt aut blanditiis et aperiam. Molestias non omnis enim porro. Est est sed quia sapiente non quod voluptate.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('114', '13', '30', '5', 'Omnis ea ad veritatis.', 'Animi voluptatem reprehenderit laboriosam repudiandae natus cumque. In quasi tempore fuga quis. Similique ut eos facere est. Qui pariatur sit delectus blanditiis. Omnis dignissimos dolores aliquam fugiat modi inventore.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('115', '12', '31', '3', 'Voluptas reprehenderit autem eaque praesentium possimus explicabo.', 'Excepturi cumque reprehenderit debitis harum. Velit quibusdam impedit consequatur eum. Magnam temporibus fugit esse quos exercitationem ratione sit. Delectus necessitatibus necessitatibus deserunt eius omnis qui nulla sed.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('116', '5', '32', '5', 'Quaerat ut consequatur ab rerum.', 'Nostrum velit sed nihil voluptates magnam. Reprehenderit odio ea quos quia debitis. Quia voluptatum pariatur cum neque quidem. Omnis earum minima maiores debitis velit aut dolorem.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('117', '12', '32', '5', 'Quia dignissimos voluptatem facilis.', 'Fugit vitae consectetur laborum qui libero. Et vero vero labore quis. Quaerat fuga voluptatibus facilis impedit commodi accusamus eos. Voluptas aliquam non voluptatem est.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('118', '5', '33', '3', 'Laboriosam quis facilis et consequatur commodi.', 'Aspernatur sequi autem quibusdam perferendis delectus. Non eveniet voluptas alias dolor. Ipsa vel dolorum optio et ad.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('119', '13', '33', '5', 'Exercitationem alias provident quisquam non porro qui.', 'Omnis aut est totam soluta repudiandae. Odio ratione ducimus perspiciatis voluptates enim iusto repudiandae. Fuga impedit ipsam commodi qui cupiditate recusandae perspiciatis.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('120', '15', '33', '5', 'At ab excepturi voluptatum.', 'Et provident optio adipisci impedit ab veritatis est. Inventore architecto eum quos. Qui voluptatem sit odio esse quia optio blanditiis molestias. Quo dignissimos libero quod omnis repudiandae deleniti.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('121', '16', '33', '1', 'Suscipit rem ratione veniam at deleniti.', 'Quibusdam eveniet quam ducimus sit. Excepturi alias est quam quis incidunt ullam. Sint non atque architecto iste. Qui laborum minus beatae fugiat commodi. Eligendi quia aperiam sint ad recusandae.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('122', '10', '34', '4', 'Tempore voluptatem omnis hic odit.', 'Repellat qui autem hic molestiae repudiandae rerum et necessitatibus. Officia praesentium dignissimos amet autem doloribus. Quo mollitia ipsum unde.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('123', '11', '34', '5', 'Illum non assumenda cupiditate et facilis corporis.', 'Quam beatae praesentium sint voluptatem inventore ut. Maiores aspernatur temporibus nihil minus autem iusto. Porro asperiores itaque dignissimos neque nemo corporis vitae repellat.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('124', '12', '34', '3', 'Porro porro voluptate et est enim suscipit.', 'Consequatur et occaecati aperiam est quibusdam magni. Quae nisi ipsam tempore magni saepe amet. Aut sit consequatur qui cum dolor. Qui assumenda autem molestias sint repellendus qui quia.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('125', '13', '34', '3', 'Asperiores inventore alias et fugit odit.', 'Et animi dolores labore repellat quasi esse dignissimos. Vel quis autem commodi non cum mollitia. Et id quo ducimus molestiae officia non voluptas.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('126', '16', '34', '5', 'Autem rerum ex velit tenetur.', 'Hic sunt consectetur cumque dolor quia enim qui. Quasi iure dolore esse rem hic est.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('127', '12', '35', '3', 'Illum possimus nobis dignissimos.', 'Dolorem deleniti similique eos quaerat. Placeat maxime accusantium sit natus occaecati. Eveniet et assumenda error molestiae quo laborum voluptatem sunt. Perspiciatis et maxime nam exercitationem molestias ab.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('128', '13', '35', '2', 'Explicabo aperiam fuga voluptas maiores accusamus et.', 'Nemo aliquid dolorem quis quos provident. Id voluptatem voluptate repellat totam.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('129', '9', '36', '2', 'Sunt non fugiat assumenda dignissimos quod.', 'Minima qui hic labore architecto officiis dicta. Facere mollitia quis deserunt animi sit perferendis. Quos velit consequuntur voluptate aut. Blanditiis et minima aspernatur hic nihil pariatur ullam rerum.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('130', '4', '37', '2', 'Animi quisquam fugit illo et.', 'Natus inventore quia voluptatem fuga quo aperiam distinctio. Eaque consequuntur repellat laudantium omnis.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('131', '6', '37', '5', 'In dolores voluptatum commodi.', 'Nemo non consequatur perspiciatis ut animi. Ipsam impedit soluta libero dolorum. Labore minus sed cupiditate eum quaerat. Debitis aut quos sint.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('132', '14', '37', '5', 'Iusto earum quos nostrum unde et.', 'Quo aliquid aut reiciendis perspiciatis eos. Dolorem ipsa optio voluptas totam officiis. Perferendis deserunt nulla similique quis alias.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('133', '14', '38', '4', 'Corporis enim natus autem qui accusantium minus.', 'Iste aut consequuntur enim dolorem veritatis iure quia. Ab non possimus ducimus delectus quia. Quo nulla et sunt consequuntur quia. Sunt quis repellat ipsam quasi ut facere.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('134', '10', '39', '5', 'Voluptas non vero perferendis.', 'Consectetur accusantium et ad distinctio dolorem accusamus ducimus. Velit nihil incidunt tenetur cumque et. Adipisci unde dicta culpa omnis impedit nemo id.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('135', '4', '40', '1', 'Architecto occaecati error qui laborum maxime.', 'Saepe neque et quae ex fugit totam. Odio ut qui et aut. Accusantium nulla est nulla aut labore et. Exercitationem aut autem delectus itaque et ducimus sint.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('136', '6', '40', '1', 'Perferendis iusto inventore ipsum voluptas sit.', 'Doloremque necessitatibus veniam et corrupti rerum consequatur. Incidunt magni beatae inventore quos. Ducimus esse qui fugit nam. Nemo non non iusto aperiam.', '0', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('137', '11', '40', '2', 'Hic et ut hic vero.', 'Velit nesciunt reiciendis perferendis fugiat alias rerum. Laboriosam quaerat velit minima quia sequi.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52'),
('138', '16', '40', '2', 'Veritatis omnis optio veritatis.', 'Inventore reiciendis sed id ut earum ipsum. Consequuntur et qui eum non culpa illo. Maxime quas et atque labore. Voluptas laudantium ea ut quo ex.', '1', '2026-06-17 10:27:52', '2026-06-17 10:27:52');

-- ──────────────────────────────────────────────────────────
-- Table: `role_has_permissions`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`permission_id`, `role_id`),
  UNIQUE KEY `sqlite_autoindex_role_has_permissions_1` (`permission_id`, `role_id`),
  CONSTRAINT `fk_role_has_permissions_role_id` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_role_has_permissions_permission_id` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
('1', '1'),
('2', '1'),
('3', '1'),
('4', '1'),
('5', '1'),
('6', '1'),
('7', '1'),
('8', '1'),
('9', '1'),
('10', '1'),
('11', '1'),
('12', '1'),
('13', '1'),
('14', '1'),
('15', '1'),
('1', '2'),
('5', '2'),
('9', '2');

-- ──────────────────────────────────────────────────────────
-- Table: `roles`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`, `guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
('1', 'admin', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47'),
('2', 'user', 'web', '2026-06-17 10:27:47', '2026-06-17 10:27:47');

-- ──────────────────────────────────────────────────────────
-- Table: `sessions`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` longtext DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_last_activity_index` (`last_activity`),
  KEY `sessions_user_id_index` (`user_id`),
  UNIQUE KEY `sqlite_autoindex_sessions_1` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('gfVlOBbV9LSm88fCJzSvbT3g7sgKXeSepb0qhl25', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJCdHA4N1V2emlnT0lZRjQ2RUFiNERrVTVDM1lMaXpNU1R3bFlBOFlLIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAyXC9ibG9nIiwicm91dGUiOiJibG9nLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', '1781694107'),
('5iLld6oXQvP0MwSnNo40fusZnaBzATu2xHbL48m6', '1', '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJISkFZaGdPRkY3WTBQSGUxdm9sc3lKMmNFS1ZBWGR1UjhTb0dSdHhIIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAyXC9ibG9nP3BhZ2U9MyIsInJvdXRlIjoiYmxvZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxLCJhdXRoIjp7InBhc3N3b3JkX2NvbmZpcm1lZF9hdCI6MTc4MTY5NTM5OX19', '1781698262'),
('NNKewGsUMzcnbXk4Re9lba4QInoGudYNInH4jNOu', '17', '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJGS3Z3Yk5GT3NHbjRNdmg2YjRlbmEwRE5vRnpmY0tPM3FuQXVOenNwIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDJcL2Jsb2ciLCJyb3V0ZSI6ImJsb2cuaW5kZXgifSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjE3LCJhdXRoIjp7InBhc3N3b3JkX2NvbmZpcm1lZF9hdCI6MTc4MTY5OTM3MX19', '1781699400');

-- ──────────────────────────────────────────────────────────
-- Table: `taggables`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `taggables`;
CREATE TABLE `taggables` (
  `tag_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `taggable_type` varchar(255) NOT NULL,
  `taggable_id` bigint NOT NULL,
  PRIMARY KEY (`tag_id`, `taggable_type`, `taggable_id`),
  KEY `taggables_taggable_type_taggable_id_index` (`taggable_type`, `taggable_id`),
  UNIQUE KEY `sqlite_autoindex_taggables_1` (`tag_id`, `taggable_id`, `taggable_type`),
  CONSTRAINT `fk_taggables_tag_id` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `taggables` (`tag_id`, `taggable_type`, `taggable_id`) VALUES
('1', 'App\Models\Product', '1'),
('3', 'App\Models\Product', '1'),
('15', 'App\Models\Product', '1'),
('1', 'App\Models\Product', '2'),
('4', 'App\Models\Product', '2'),
('7', 'App\Models\Product', '2'),
('11', 'App\Models\Product', '2'),
('4', 'App\Models\Product', '3'),
('14', 'App\Models\Product', '4'),
('2', 'App\Models\Product', '5'),
('6', 'App\Models\Product', '5'),
('11', 'App\Models\Product', '5'),
('1', 'App\Models\Product', '6'),
('5', 'App\Models\Product', '6'),
('9', 'App\Models\Product', '6'),
('11', 'App\Models\Product', '6'),
('1', 'App\Models\Product', '7'),
('3', 'App\Models\Product', '7'),
('9', 'App\Models\Product', '7'),
('11', 'App\Models\Product', '7'),
('7', 'App\Models\Product', '8'),
('11', 'App\Models\Product', '9'),
('1', 'App\Models\Product', '10'),
('5', 'App\Models\Product', '10'),
('8', 'App\Models\Product', '10'),
('9', 'App\Models\Product', '10'),
('5', 'App\Models\Product', '11'),
('2', 'App\Models\Product', '12'),
('4', 'App\Models\Product', '12'),
('7', 'App\Models\Product', '13'),
('2', 'App\Models\Product', '14'),
('3', 'App\Models\Product', '14'),
('8', 'App\Models\Product', '14'),
('13', 'App\Models\Product', '14'),
('12', 'App\Models\Product', '15'),
('7', 'App\Models\Product', '16'),
('7', 'App\Models\Product', '17'),
('13', 'App\Models\Product', '17'),
('2', 'App\Models\Product', '18'),
('7', 'App\Models\Product', '18'),
('10', 'App\Models\Product', '18'),
('13', 'App\Models\Product', '18'),
('7', 'App\Models\Product', '19'),
('10', 'App\Models\Product', '19'),
('10', 'App\Models\Product', '20'),
('12', 'App\Models\Product', '20'),
('8', 'App\Models\Product', '21'),
('11', 'App\Models\Product', '22'),
('15', 'App\Models\Product', '22'),
('10', 'App\Models\Product', '23'),
('13', 'App\Models\Product', '23'),
('14', 'App\Models\Product', '24'),
('4', 'App\Models\Product', '25'),
('10', 'App\Models\Product', '25'),
('11', 'App\Models\Product', '25'),
('13', 'App\Models\Product', '25'),
('7', 'App\Models\Product', '26'),
('8', 'App\Models\Product', '26'),
('12', 'App\Models\Product', '26'),
('14', 'App\Models\Product', '26'),
('5', 'App\Models\Product', '27'),
('12', 'App\Models\Product', '27'),
('1', 'App\Models\Product', '28'),
('6', 'App\Models\Product', '28'),
('8', 'App\Models\Product', '28'),
('14', 'App\Models\Product', '28'),
('1', 'App\Models\Product', '29'),
('3', 'App\Models\Product', '30'),
('7', 'App\Models\Product', '30'),
('9', 'App\Models\Product', '30'),
('10', 'App\Models\Product', '30'),
('2', 'App\Models\Product', '31'),
('3', 'App\Models\Product', '31'),
('3', 'App\Models\Product', '32'),
('4', 'App\Models\Product', '32'),
('9', 'App\Models\Product', '32'),
('2', 'App\Models\Product', '33'),
('5', 'App\Models\Product', '33'),
('7', 'App\Models\Product', '33'),
('9', 'App\Models\Product', '33'),
('3', 'App\Models\Product', '34'),
('6', 'App\Models\Product', '34'),
('12', 'App\Models\Product', '34'),
('7', 'App\Models\Product', '35'),
('9', 'App\Models\Product', '35'),
('11', 'App\Models\Product', '35'),
('10', 'App\Models\Product', '36'),
('5', 'App\Models\Product', '37'),
('6', 'App\Models\Product', '37'),
('8', 'App\Models\Product', '37'),
('10', 'App\Models\Product', '37'),
('2', 'App\Models\Product', '38'),
('6', 'App\Models\Product', '38'),
('14', 'App\Models\Product', '38'),
('15', 'App\Models\Product', '38'),
('5', 'App\Models\Product', '39'),
('15', 'App\Models\Product', '39'),
('11', 'App\Models\Product', '40'),
('5', 'App\Models\Product', '41'),
('6', 'App\Models\Product', '41'),
('12', 'App\Models\Product', '41'),
('1', 'App\Models\Product', '42'),
('8', 'App\Models\Product', '42'),
('12', 'App\Models\Product', '42'),
('3', 'App\Models\Product', '43'),
('9', 'App\Models\Product', '43'),
('1', 'App\Models\Product', '44'),
('10', 'App\Models\Product', '44'),
('11', 'App\Models\Product', '44'),
('2', 'App\Models\Product', '45'),
('3', 'App\Models\Product', '45'),
('14', 'App\Models\Product', '45'),
('4', 'App\Models\Product', '46'),
('11', 'App\Models\Product', '47'),
('13', 'App\Models\Product', '47'),
('4', 'App\Models\Product', '48'),
('4', 'App\Models\Product', '49'),
('11', 'App\Models\Product', '49'),
('3', 'App\Models\Product', '50'),
('5', 'App\Models\Product', '50'),
('8', 'App\Models\Product', '50'),
('13', 'App\Models\Product', '50'),
('4', 'App\Models\Product', '51'),
('7', 'App\Models\Product', '51'),
('10', 'App\Models\Product', '51'),
('13', 'App\Models\Product', '51'),
('11', 'App\Models\Product', '52'),
('3', 'App\Models\Product', '53'),
('4', 'App\Models\Product', '53'),
('5', 'App\Models\Product', '53'),
('11', 'App\Models\Product', '53'),
('3', 'App\Models\Product', '54'),
('4', 'App\Models\Product', '54'),
('12', 'App\Models\Product', '54'),
('14', 'App\Models\Product', '54'),
('2', 'App\Models\Product', '55'),
('10', 'App\Models\Product', '55'),
('13', 'App\Models\Product', '55'),
('14', 'App\Models\Product', '55'),
('9', 'App\Models\Product', '56'),
('10', 'App\Models\Product', '56'),
('7', 'App\Models\Product', '57'),
('8', 'App\Models\Product', '57'),
('9', 'App\Models\Product', '57'),
('3', 'App\Models\Product', '58'),
('5', 'App\Models\Product', '58'),
('10', 'App\Models\Product', '58'),
('12', 'App\Models\Product', '58'),
('6', 'App\Models\Product', '59'),
('10', 'App\Models\Product', '59'),
('12', 'App\Models\Product', '59'),
('13', 'App\Models\Product', '59'),
('12', 'App\Models\Product', '60'),
('3', 'App\Models\Post', '1'),
('14', 'App\Models\Post', '1'),
('9', 'App\Models\Post', '2'),
('12', 'App\Models\Post', '2'),
('14', 'App\Models\Post', '2'),
('10', 'App\Models\Post', '3'),
('2', 'App\Models\Post', '4'),
('7', 'App\Models\Post', '4'),
('13', 'App\Models\Post', '4'),
('9', 'App\Models\Post', '5'),
('12', 'App\Models\Post', '5'),
('2', 'App\Models\Post', '6'),
('3', 'App\Models\Post', '6'),
('4', 'App\Models\Post', '6'),
('10', 'App\Models\Post', '7'),
('1', 'App\Models\Post', '8'),
('7', 'App\Models\Post', '8'),
('13', 'App\Models\Post', '8'),
('3', 'App\Models\Post', '9'),
('5', 'App\Models\Post', '9'),
('6', 'App\Models\Post', '9'),
('9', 'App\Models\Post', '10'),
('11', 'App\Models\Post', '10'),
('14', 'App\Models\Post', '10'),
('6', 'App\Models\Post', '11'),
('11', 'App\Models\Post', '12'),
('2', 'App\Models\Post', '13'),
('6', 'App\Models\Post', '13'),
('9', 'App\Models\Post', '13'),
('3', 'App\Models\Post', '14'),
('9', 'App\Models\Post', '15'),
('5', 'App\Models\Post', '16'),
('11', 'App\Models\Post', '16'),
('15', 'App\Models\Post', '16'),
('1', 'App\Models\Post', '17'),
('5', 'App\Models\Post', '17'),
('12', 'App\Models\Post', '17'),
('7', 'App\Models\Post', '18'),
('9', 'App\Models\Post', '18'),
('14', 'App\Models\Post', '18'),
('5', 'App\Models\Post', '19'),
('7', 'App\Models\Post', '19'),
('11', 'App\Models\Post', '20'),
('12', 'App\Models\Post', '20'),
('15', 'App\Models\Post', '20'),
('6', 'App\Models\Post', '21'),
('14', 'App\Models\Post', '21');

INSERT INTO `taggables` (`tag_id`, `taggable_type`, `taggable_id`) VALUES
('2', 'App\Models\Post', '22'),
('4', 'App\Models\Post', '23'),
('10', 'App\Models\Post', '24'),
('5', 'App\Models\Post', '25'),
('12', 'App\Models\Post', '25'),
('6', 'App\Models\Post', '26'),
('15', 'App\Models\Post', '26'),
('1', 'App\Models\Post', '27'),
('5', 'App\Models\Post', '28'),
('15', 'App\Models\Post', '28'),
('6', 'App\Models\Post', '29'),
('4', 'App\Models\Post', '30'),
('5', 'App\Models\Post', '30'),
('12', 'App\Models\Post', '30'),
('2', 'App\Models\Post', '41'),
('11', 'App\Models\Post', '41'),
('10', 'App\Models\Post', '41'),
('2', 'App\Models\Post', '42'),
('6', 'App\Models\Post', '42'),
('2', 'App\Models\Post', '43'),
('11', 'App\Models\Post', '43'),
('2', 'App\Models\Product', '61'),
('6', 'App\Models\Product', '61'),
('8', 'App\Models\Product', '61'),
('4', 'App\Models\Product', '61'),
('9', 'App\Models\Product', '61'),
('11', 'App\Models\Product', '61'),
('12', 'App\Models\Product', '61'),
('15', 'App\Models\Product', '61'),
('3', 'App\Models\Product', '61'),
('1', 'App\Models\Product', '61'),
('10', 'App\Models\Product', '61'),
('13', 'App\Models\Product', '61'),
('5', 'App\Models\Product', '61'),
('14', 'App\Models\Product', '61'),
('7', 'App\Models\Product', '61');

-- ──────────────────────────────────────────────────────────
-- Table: `tags`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `tags`;
CREATE TABLE `tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `color` varchar(255) NOT NULL DEFAULT '#6c757d',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tags_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `tags` (`id`, `name`, `slug`, `color`, `created_at`, `updated_at`) VALUES
('1', 'New Arrival 1', 'new-arrival-1', '#651d29', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('2', 'Best Seller 2', 'best-seller-2', '#2e5408', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('3', 'Limited Edition 3', 'limited-edition-3', '#442f84', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('4', 'Eco-Friendly 4', 'eco-friendly-4', '#5d825f', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('5', 'Premium 5', 'premium-5', '#73f6ca', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('6', 'Budget 6', 'budget-6', '#7c26b7', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('7', 'Trending 7', 'trending-7', '#e13648', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('8', 'Clearance 8', 'clearance-8', '#ddaff4', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('9', 'Handmade 9', 'handmade-9', '#b24eae', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('10', 'Organic 10', 'organic-10', '#fafc68', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('11', 'Imported 11', 'imported-11', '#b207cd', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('12', 'Laravel 12', 'laravel-12', '#92ef62', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('13', 'PHP 13', 'php-13', '#b4ca3f', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('14', 'Technology 14', 'technology-14', '#54438d', '2026-06-17 10:27:48', '2026-06-17 10:27:48'),
('15', 'Lifestyle 15', 'lifestyle-15', '#e4f7db', '2026-06-17 10:27:48', '2026-06-17 10:27:48');

-- ──────────────────────────────────────────────────────────
-- Table: `users`
-- ──────────────────────────────────────────────────────────
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `avatar`, `phone`, `is_active`) VALUES
('1', 'Admin User', 'admin@admin.com', '2026-06-17 10:27:47', '$2y$12$ZeC7gkxwt6vlgRmT6toocuWSXlLgtoTcbfSQH1p/UhPKgKw.ptQOS', 'eu8BSPHuWc', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '1-786-504-8827', '1'),
('2', 'Audrey Adams', 'hertha11@example.net', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'Fgj8EMx8UL', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '423.388.9218', '1'),
('3', 'Mallie Gleason', 'dale.conroy@example.org', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'ZX48SHQGeh', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '(207) 383-5950', '1'),
('4', 'Mr. Christophe Dickinson', 'rudolph87@example.com', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', '7th7pWjApq', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '1-607-869-8097', '1'),
('5', 'Jocelyn Mosciski', 'yadira.kunze@example.net', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', '5HD2lol9Vy', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '(520) 382-6304', '1'),
('6', 'Amely Oberbrunner', 'jayce55@example.com', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'HDjzMvC0SE', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '+1.334.363.0199', '1'),
('7', 'Prof. Owen Feil', 'howard63@example.org', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', '863eSba7qn', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '1-283-617-1272', '1'),
('8', 'Pietro Kertzmann', 'craig72@example.org', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'q5gcBSmgki', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '650.461.6351', '1'),
('9', 'Ms. Maye Schimmel', 'lelia.brown@example.org', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'OCT5987QgO', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '(346) 403-5479', '1'),
('10', 'Nestor McLaughlin Sr.', 'kelli.emard@example.org', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'gHcxfvWW8q', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '743.621.4584', '1'),
('11', 'Amos Dach', 'lorna99@example.org', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'WWFnk2gmtO', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '+1.360.262.4021', '1'),
('12', 'Dr. Jamal Luettgen', 'dwaelchi@example.net', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', '9DAW7HL76x', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '+1.951.382.9996', '1'),
('13', 'Jude O''Reilly', 'mossie.hackett@example.com', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', '2qO7f83gqD', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '(909) 996-4094', '1'),
('14', 'Shirley Kerluke', 'leonardo.emmerich@example.net', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'cjHNlOzZQI', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '(630) 235-0141', '1'),
('15', 'Prof. Walter McCullough Sr.', 'marcus.zieme@example.net', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', 'nio15ETec0', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '512-589-6844', '1'),
('16', 'Miss Patience Walker Jr.', 'xleannon@example.org', '2026-06-17 10:27:48', '$2y$12$MITB.ytvXHtiVrQ8uPpAoeyQNtcmikxWMF..HRKdUEvGVjQ9A4ZDK', '3G5OQmN91U', '2026-06-17 10:27:48', '2026-06-17 10:27:48', NULL, '949-404-6200', '1'),
('17', 'Sonu Chaudhary', 'sonu.chaudhary@policyx.com', NULL, '$2y$12$QWS2TqPtcYL4Qfo3SiCpmeSAvAk4EYcpKhvx5SPFPsIduXNxaEa.2', NULL, '2026-06-17 12:17:15', '2026-06-17 12:23:12', 'avatars/l5VuFyj0E7EsbWVdaUATYuH81U2xrvEZB6RAq6AN.png', '8171726983', '1');


SET foreign_key_checks = 1;

-- ============================================================
-- Export complete: 27 tables, 985 rows
-- ============================================================
