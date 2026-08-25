CREATE DATABASE php_exercise_5;

USE php_exercise_5;

CREATE TABLE `php_exercise_5`.`users` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NULL,
  `email` VARCHAR(100) NULL,
  `message` TEXT(100) NULL,
  PRIMARY KEY (`user_id`));

INSERT INTO `php_exercise_5`.`users` (`user_id`, `name`, `email`, `message`) 
VALUES ('01', 'Abdurahmaan', 'abdurahmaanabrahams@icloud.com', 'Hello There');

