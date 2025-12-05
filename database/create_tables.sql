-- =====================================================
-- Learn ColdFusion in a Week - CREATE TABLE Statements
-- Database: learncfinaweek
-- =====================================================

-- Create Database
CREATE DATABASE IF NOT EXISTS `learncfinaweek`;
USE `learncfinaweek`;

-- =====================================================
-- TABLE: resume
-- Stores work experience and education entries
-- =====================================================
DROP TABLE IF EXISTS `resume`;
CREATE TABLE `resume` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(100) NULL,
    `startDate` DATE NOT NULL,
    `endDate` DATE NULL,
    `details` TEXT NOT NULL,
    `type` VARCHAR(45) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- TABLE: skillset
-- Stores technical skills
-- =====================================================
DROP TABLE IF EXISTS `skillset`;
CREATE TABLE `skillset` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(45) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- TABLE: portfolio
-- Stores portfolio projects
-- =====================================================
DROP TABLE IF EXISTS `portfolio`;
CREATE TABLE `portfolio` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(100) NOT NULL,
    `summary` TEXT NULL,
    `website` VARCHAR(100) NULL,
    `image` VARCHAR(45) NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- TABLE: category
-- Stores blog post categories
-- =====================================================
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- TABLE: post
-- Stores blog posts
-- =====================================================
DROP TABLE IF EXISTS `post`;
CREATE TABLE `post` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(200) NOT NULL,
    `summary` TEXT NULL,
    `body` TEXT NULL,
    `dateposted` DATE NULL,
    `createddatetime` DATETIME NULL,
    `modifieddatetime` DATETIME NULL,
    `deleted` VARCHAR(100) NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- TABLE: postcategoryjn
-- Junction table for post-category relationship
-- =====================================================
DROP TABLE IF EXISTS `postcategoryjn`;
CREATE TABLE `postcategoryjn` (
    `postid` INT NOT NULL,
    `categoryid` INT NOT NULL,
    PRIMARY KEY (`postid`, `categoryid`),
    FOREIGN KEY (`postid`) REFERENCES `post`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`categoryid`) REFERENCES `category`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- TABLE: administrator
-- Stores admin users
-- =====================================================
DROP TABLE IF EXISTS `administrator`;
CREATE TABLE `administrator` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `firstname` VARCHAR(100) NOT NULL,
    `lastname` VARCHAR(100) NOT NULL,
    `emailaddress` VARCHAR(100) NOT NULL,
    `password` VARCHAR(200) NOT NULL,
    `salt` VARCHAR(200) NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- End of Script
-- =====================================================
