-- Tertiary Institution Database Exercise

CREATE SCHEMA `tertiary_institution_exercise_1` ;

-- Create Students Table
CREATE TABLE `tertiary_institution_exercise_1`.`students` (
  `student_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `major` VARCHAR(100) NULL,
  `year_of_study` INT NULL,
  PRIMARY KEY (`student_id`));

-- Create Courses Table
CREATE TABLE `tertiary_institution_exercise_1`.`courses` (
  `course_id` INT NOT NULL AUTO_INCREMENT,
  `course_name` VARCHAR(100) NOT NULL,
  `department` VARCHAR(100) NULL,
  `credits` INT NULL,
  PRIMARY KEY (`course_id`));

-- Create Enrollments Table
CREATE TABLE `tertiary_institution_exercise_1`.`enrollments` (
  `enrollment_id` INT NOT NULL AUTO_INCREMENT,
  `student_id` INT NULL,
  `course_id` INT NULL,
  `enrollment_date` DATE NULL,
  PRIMARY KEY (`enrollment_id`));
  
-- Insert Data into Students
INSERT INTO `tertiary_institution_exercise_1`.`students` (`student_id`, `name`, `major`, `year_of_study`) VALUES ('1', 'Imaan Abrahams', 'Software Development', '2');
INSERT INTO `tertiary_institution_exercise_1`.`students` (`student_id`, `name`, `major`, `year_of_study`) VALUES ('2', 'Sarah Daniels', 'Information Technology', '1');
INSERT INTO `tertiary_institution_exercise_1`.`students` (`student_id`, `name`, `major`, `year_of_study`) VALUES ('3', 'Abdurahmaan Abrahams', 'Computer Science', '3');

-- Insert Data into Courses
INSERT INTO `tertiary_institution_exercise_1`.`courses` (`course_id`, `course_name`, `department`, `credits`) VALUES ('101', 'Data Systems', 'Information Technology', '15');
INSERT INTO `tertiary_institution_exercise_1`.`courses` (`course_id`, `course_name`, `department`, `credits`) VALUES ('102', 'Web Development', 'Computer Science', '20');
INSERT INTO `tertiary_institution_exercise_1`.`courses` (`course_id`, `course_name`, `department`, `credits`) VALUES ('103', 'Cybersecurity Fundamentals', 'Information Technology', '15');

-- Insert Data into Enrollments
INSERT INTO `tertiary_institution_exercise_1`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) VALUES ('1001', '1', '101', '2026-07-13');
INSERT INTO `tertiary_institution_exercise_1`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) VALUES ('1002', '2', '102', '2026-07-13');
INSERT INTO `tertiary_institution_exercise_1`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) VALUES ('1003', '3', '103', '2026-07-13');
INSERT INTO `tertiary_institution_exercise_1`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) VALUES ('1004', '4', '104', '2026-07-13');

ALTER TABLE `tertiary_institution_exercise_1`.`enrollments` 
CHANGE COLUMN `student_id` `student_id` INT NULL ;

  