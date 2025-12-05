-- =====================================================
-- Learn ColdFusion in a Week - Database Setup Script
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
-- INSERT DATA: resume
-- =====================================================
INSERT INTO `resume` (`title`, `startDate`, `endDate`, `details`, `type`) VALUES
('Junior Developer - Funkey Monkey Solutions', '2004-07-18', '2006-09-12', 'Lorem ipsum dolor sit amet, habitasse pretium dolor sociis. Nulla et facilisis interdum elit amet erat, consectetuer condimentum eaque, ante maecenas Suspendisse libero diam.', 'Work Experience'),
('Senior Developer - Hooligan Development', '2006-10-18', NULL, 'Lorem ipsum dolor sit amet, habitasse pretium dolor sociis. Nulla et facilisis interdum elit amet erat, consectetuer condimentum eaque, ante maecenas.', 'Work Experience'),
('NC State - Computer Science', '2000-09-07', '2004-04-05', 'Lorem ipsum dolor sit amet, adipiscing elit. egestas.Vivamus sit amet ligula non lectus cursus egestas amet ligula non lectus cursus egestas.', 'Education');

-- =====================================================
-- INSERT DATA: skillset
-- =====================================================
INSERT INTO `skillset` (`name`) VALUES
('ColdFusion'),
('HTML5'),
('CSS3'),
('MySQL'),
('JQuery');

-- =====================================================
-- INSERT DATA: portfolio
-- =====================================================
INSERT INTO `portfolio` (`title`, `summary`, `website`, `image`) VALUES
('Project Title 1', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam nisi erat, ornare vehicula convallis at, viverra quis sapien. Ut gravida risus in eros semper quis eleifend erat aliquet. Duis tincidunt urna sed quam tempus imperdiet. Aenean in cursus odio. Fusce ornare, elit vel malesuada commodo.', 'http://www.project1.com', 'portfolio1.png'),
('Project Title 2', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam nisi erat, ornare vehicula convallis at, viverra quis sapien. Ut gravida risus in eros semper quis eleifend erat aliquet. Duis tincidunt urna sed quam tempus imperdiet. Aenean in cursus odio. Fusce ornare, elit vel malesuada commodo.', 'http://www.project2.com', 'portfolio2.png'),
('Project Title 3', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam nisi erat, ornare vehicula convallis at, viverra quis sapien. Ut gravida risus in eros semper quis eleifend erat aliquet. Duis tincidunt urna sed quam tempus imperdiet. Aenean in cursus odio. Fusce ornare, elit vel malesuada commodo.', 'http://www.project3.com', 'portfolio3.png'),
('Project Title 4', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam nisi erat, ornare vehicula convallis at, viverra quis sapien. Ut gravida risus in eros semper quis eleifend erat aliquet. Duis tincidunt urna sed quam tempus imperdiet. Aenean in cursus odio. Fusce ornare, elit vel malesuada commodo.', 'http://www.project4.com', 'portfolio4.png');

-- =====================================================
-- INSERT DATA: category
-- =====================================================
INSERT INTO `category` (`name`) VALUES
('ColdFusion'),
('Development'),
('HTML5'),
('CSS3'),
('JQuery');

-- =====================================================
-- INSERT DATA: post
-- =====================================================
INSERT INTO `post` (`title`, `summary`, `body`, `dateposted`, `createddatetime`, `modifieddatetime`, `deleted`) VALUES
('WebSocket example with keyword highlighting',
'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce pulvinar erat eu metus egestas ut aliquet ante adipiscing. Maecenas eget laoreet dolor. Pellentesque sagittis nisl ac nulla semper facilisis pulvinar elit scelerisque. Nulla mollis fermentum eros a pulvinar. Mauris faucibus fringilla dolor, ut consectetur orci euismod eget. Phasellus ut dui ut tellus aliquam feugiat id at elit. Nulla facilisi. Suspendisse.',
'<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris id dignissim nunc. Mauris a massa sit amet dui sagittis ullamcorper sed at purus. Cras enim massa, laoreet vitae egestas ac, viverra eget lacus. Nam ac turpis id libero fringilla tempus. Sed sem dolor, vestibulum vitae iaculis id, dapibus quis dui. Praesent vel felis nisl, eget accumsan mauris. Vivamus neque eros, accumsan elementum dapibus sit amet, placerat a felis. Aliquam eget eros magna. Morbi quis iaculis tortor. Fusce vitae elit vel nunc suscipit pellentesque. In hac habitasse platea dictumst. Mauris pharetra lacinia mauris eu auctor. Morbi vitae est euismod elit pretium fringilla a vitae sem. Nam lectus ante, rhoncus vitae malesuada quis, pellentesque vitae nibh. Etiam congue metus sed libero cursus vitae rhoncus felis pellentesque. Maecenas tincidunt commodo est, eget imperdiet nibh commodo vel.</p><p>Sed augue arcu, bibendum sit amet viverra et, facilisis sed ipsum. Nullam orci quam, tincidunt a imperdiet at, lacinia vel risus. Aliquam quis scelerisque purus. Curabitur dui ligula, lobortis vitae viverra sit amet, eleifend id metus. Vivamus varius mi non quam interdum eu tincidunt arcu ullamcorper. In magna nisl, semper vitae ornare ac, bibendum vel lectus. Vivamus pulvinar urna vel libero scelerisque nec malesuada augue auctor. Morbi faucibus justo a odio sollicitudin scelerisque eu et diam. Nulla vel nisi quis augue egestas sollicitudin. Duis auctor libero eu massa volutpat dignissim. Phasellus commodo, arcu ac congue pretium, libero enim lobortis orci, id tempus libero nulla interdum lorem. Proin varius ipsum sit amet urna fermentum in laoreet leo faucibus. Mauris cursus, tellus eget auctor euismod, nunc dui rutrum urna, at auctor nunc mauris vel nisi. Etiam suscipit elit id nulla blandit ut faucibus felis interdum.</p>',
'2012-09-18', '2012-09-17 13:37:40', '2012-09-17 13:37:40', '0'),

('ColdFusion scheduled tasks',
'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce pulvinar erat eu metus egestas ut aliquet ante adipiscing. Maecenas eget laoreet dolor. Pellentesque sagittis nisl ac nulla semper facilisis pulvinar elit scelerisque. Nulla mollis fermentum eros a pulvinar. Mauris faucibus fringilla dolor, ut consectetur orci euismod eget. Phasellus ut dui ut tellus aliquam feugiat id at elit. Nulla facilisi. Suspendisse.',
'<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris id dignissim nunc. Mauris a massa sit amet dui sagittis ullamcorper sed at purus. Cras enim massa, laoreet vitae egestas ac, viverra eget lacus. Nam ac turpis id libero fringilla tempus. Sed sem dolor, vestibulum vitae iaculis id, dapibus quis dui. Praesent vel felis nisl, eget accumsan mauris. Vivamus neque eros, accumsan elementum dapibus sit amet, placerat a felis. Aliquam eget eros magna. Morbi quis iaculis tortor. Fusce vitae elit vel nunc suscipit pellentesque. In hac habitasse platea dictumst. Mauris pharetra lacinia mauris eu auctor. Morbi vitae est euismod elit pretium fringilla a vitae sem. Nam lectus ante, rhoncus vitae malesuada quis, pellentesque vitae nibh. Etiam congue metus sed libero cursus vitae rhoncus felis pellentesque. Maecenas tincidunt commodo est, eget imperdiet nibh commodo vel.</p><p>Sed augue arcu, bibendum sit amet viverra et, facilisis sed ipsum. Nullam orci quam, tincidunt a imperdiet at, lacinia vel risus. Aliquam quis scelerisque purus. Curabitur dui ligula, lobortis vitae viverra sit amet, eleifend id metus. Vivamus varius mi non quam interdum eu tincidunt arcu ullamcorper. In magna nisl, semper vitae ornare ac, bibendum vel lectus. Vivamus pulvinar urna vel libero scelerisque nec malesuada augue auctor.</p>',
'2012-09-01', '2012-09-01 10:37:40', '2012-09-01 13:40:50', '0'),

('ColdFusion Developer Week Recordings',
'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce pulvinar erat eu metus egestas ut aliquet ante adipiscing. Maecenas eget laoreet dolor. Pellentesque sagittis nisl ac nulla semper facilisis pulvinar elit scelerisque. Nulla mollis fermentum eros a pulvinar. Mauris faucibus fringilla dolor, ut consectetur orci euismod eget. Phasellus ut dui ut tellus aliquam feugiat id at elit. Nulla facilisi. Suspendisse.',
'<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris id dignissim nunc. Mauris a massa sit amet dui sagittis ullamcorper sed at purus. Cras enim massa, laoreet vitae egestas ac, viverra eget lacus. Nam ac turpis id libero fringilla tempus. Sed sem dolor, vestibulum vitae iaculis id, dapibus quis dui. Praesent vel felis nisl, eget accumsan mauris. Vivamus neque eros, accumsan elementum dapibus sit amet, placerat a felis. Aliquam eget eros magna. Morbi quis iaculis tortor. Fusce vitae elit vel nunc suscipit pellentesque. In hac habitasse platea dictumst. Mauris pharetra lacinia mauris eu auctor. Morbi vitae est euismod elit pretium fringilla a vitae sem. Nam lectus ante, rhoncus vitae malesuada quis, pellentesque vitae nibh. Etiam congue metus sed libero cursus vitae rhoncus felis pellentesque. Maecenas tincidunt commodo est, eget imperdiet nibh commodo vel.</p><p>Sed augue arcu, bibendum sit amet viverra et, facilisis sed ipsum. Nullam orci quam, tincidunt a imperdiet at, lacinia vel risus. Aliquam quis scelerisque purus. Curabitur dui ligula, lobortis vitae viverra sit amet, eleifend id metus.</p>',
'2012-08-23', '2012-08-03 08:02:00', '2012-08-19 22:54:12', '0');

-- =====================================================
-- INSERT DATA: postcategoryjn (Post-Category Relations)
-- =====================================================
INSERT INTO `postcategoryjn` (`postid`, `categoryid`) VALUES
(1, 1),  -- Post 1 -> ColdFusion
(1, 2),  -- Post 1 -> Development
(2, 2),  -- Post 2 -> Development
(3, 1),  -- Post 3 -> ColdFusion
(3, 3);  -- Post 3 -> HTML5

-- =====================================================
-- INSERT DATA: administrator
-- Default admin: admin@mywebsite.com / admin
-- =====================================================
INSERT INTO `administrator` (`firstname`, `lastname`, `emailaddress`, `password`, `salt`) VALUES
('Your', 'Name', 'admin@mywebsite.com', 'admin', '');

-- =====================================================
-- End of Script
-- =====================================================
