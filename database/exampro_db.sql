-- ExamPro Database Schema
-- MySQL Database for Exam Management System

CREATE DATABASE IF NOT EXISTS `exampro_db`;
USE `exampro_db`;

-- =============================================
-- USERS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `role_id` INT NOT NULL,
  `first_name` VARCHAR(50) NOT NULL,
  `last_name` VARCHAR(50) NOT NULL,
  `email` VARCHAR(100) UNIQUE NOT NULL,
  `phone` VARCHAR(20),
  `password` VARCHAR(255) NOT NULL,
  `photo` VARCHAR(255),
  `date_of_birth` DATE,
  `gender` ENUM('Male', 'Female', 'Other'),
  `address` TEXT,
  `city` VARCHAR(50),
  `state` VARCHAR(50),
  `postal_code` VARCHAR(10),
  `country` VARCHAR(50),
  `is_active` BOOLEAN DEFAULT 1,
  `last_login` DATETIME,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX `idx_email` (`email`),
  INDEX `idx_role_id` (`role_id`),
  INDEX `idx_is_active` (`is_active`)
);

-- =============================================
-- INSTITUTES TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `institutes` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `description` TEXT,
  `logo` VARCHAR(255),
  `website` VARCHAR(255),
  `email` VARCHAR(100),
  `phone` VARCHAR(20),
  `address` TEXT,
  `city` VARCHAR(50),
  `state` VARCHAR(50),
  `postal_code` VARCHAR(10),
  `country` VARCHAR(50),
  `principal_name` VARCHAR(100),
  `principal_email` VARCHAR(100),
  `established_year` YEAR,
  `is_active` BOOLEAN DEFAULT 1,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX `idx_name` (`name`)
);

-- =============================================
-- SUPER ADMINS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `super_admins` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL UNIQUE,
  `permissions` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
);

-- =============================================
-- ADMINS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `admins` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL UNIQUE,
  `institute_id` INT NOT NULL,
  `employee_id` VARCHAR(50) UNIQUE,
  `department` VARCHAR(100),
  `qualification` VARCHAR(150),
  `experience_years` INT,
  `permissions` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`institute_id`) REFERENCES `institutes`(`id`) ON DELETE CASCADE,
  INDEX `idx_institute_id` (`institute_id`)
);

-- =============================================
-- SUPERVISORS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `supervisors` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL UNIQUE,
  `institute_id` INT NOT NULL,
  `employee_id` VARCHAR(50) UNIQUE,
  `department` VARCHAR(100),
  `qualification` VARCHAR(150),
  `experience_years` INT,
  `assigned_exams` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`institute_id`) REFERENCES `institutes`(`id`) ON DELETE CASCADE,
  INDEX `idx_institute_id` (`institute_id`)
);

-- =============================================
-- TEACHERS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `teachers` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL UNIQUE,
  `institute_id` INT NOT NULL,
  `employee_id` VARCHAR(50) UNIQUE,
  `qualification` VARCHAR(150),
  `specialization` VARCHAR(100),
  `experience_years` INT,
  `salary` DECIMAL(10, 2),
  `department` VARCHAR(100),
  `bio` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`institute_id`) REFERENCES `institutes`(`id`) ON DELETE CASCADE,
  INDEX `idx_institute_id` (`institute_id`)
);

-- =============================================
-- STUDENTS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `students` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL UNIQUE,
  `institute_id` INT NOT NULL,
  `admission_number` VARCHAR(50) UNIQUE NOT NULL,
  `student_id_number` VARCHAR(50) UNIQUE NOT NULL,
  `photo` VARCHAR(255),
  `signature` VARCHAR(255),
  `parent_name` VARCHAR(100),
  `parent_email` VARCHAR(100),
  `parent_phone` VARCHAR(20),
  `emergency_contact` VARCHAR(20),
  `roll_number` VARCHAR(50),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`institute_id`) REFERENCES `institutes`(`id`) ON DELETE CASCADE,
  INDEX `idx_admission_number` (`admission_number`),
  INDEX `idx_institute_id` (`institute_id`)
);

-- =============================================
-- COURSES TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `courses` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `institute_id` INT NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(50) UNIQUE NOT NULL,
  `description` TEXT,
  `duration_months` INT,
  `total_fees` DECIMAL(10, 2),
  `total_marks` INT DEFAULT 100,
  `passing_marks` INT DEFAULT 40,
  `status` ENUM('Active', 'Inactive', 'Archived') DEFAULT 'Active',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`institute_id`) REFERENCES `institutes`(`id`) ON DELETE CASCADE,
  INDEX `idx_institute_id` (`institute_id`),
  INDEX `idx_status` (`status`)
);

-- =============================================
-- SUBJECTS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `subjects` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `course_id` INT NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(50) UNIQUE NOT NULL,
  `description` TEXT,
  `teacher_id` INT,
  `total_marks` INT DEFAULT 100,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`course_id`) REFERENCES `courses`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`teacher_id`) REFERENCES `teachers`(`id`) ON DELETE SET NULL,
  INDEX `idx_course_id` (`course_id`),
  INDEX `idx_teacher_id` (`teacher_id`)
);

-- =============================================
-- BATCHES TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `batches` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `course_id` INT NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `batch_code` VARCHAR(50) UNIQUE NOT NULL,
  `start_date` DATE NOT NULL,
  `end_date` DATE NOT NULL,
  `capacity` INT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`course_id`) REFERENCES `courses`(`id`) ON DELETE CASCADE,
  INDEX `idx_course_id` (`course_id`)
);

-- =============================================
-- STUDENT_BATCH TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `student_batch` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `student_id` INT NOT NULL,
  `batch_id` INT NOT NULL,
  `enrollment_date` DATE DEFAULT CURDATE(),
  `status` ENUM('Active', 'Inactive', 'Dropped', 'Graduated') DEFAULT 'Active',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`batch_id`) REFERENCES `batches`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_student_batch` (`student_id`, `batch_id`),
  INDEX `idx_batch_id` (`batch_id`)
);

-- =============================================
-- QUESTION TYPES TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `question_types` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL UNIQUE,
  `description` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- QUESTION BANK TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `question_bank` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `subject_id` INT NOT NULL,
  `question_type_id` INT NOT NULL,
  `question_text` LONGTEXT NOT NULL,
  `question_image` VARCHAR(255),
  `difficulty_level` ENUM('Easy', 'Medium', 'Hard') DEFAULT 'Medium',
  `marks` INT NOT NULL DEFAULT 1,
  `negative_marks` INT DEFAULT 0,
  `explanation` LONGTEXT,
  `category` VARCHAR(100),
  `tags` VARCHAR(255),
  `created_by` INT,
  `is_active` BOOLEAN DEFAULT 1,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`subject_id`) REFERENCES `subjects`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`question_type_id`) REFERENCES `question_types`(`id`),
  FOREIGN KEY (`created_by`) REFERENCES `users`(`id`) ON DELETE SET NULL,
  INDEX `idx_subject_id` (`subject_id`),
  INDEX `idx_difficulty_level` (`difficulty_level`),
  INDEX `idx_category` (`category`)
);

-- =============================================
-- QUESTION OPTIONS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `question_options` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `question_id` INT NOT NULL,
  `option_text` TEXT NOT NULL,
  `option_image` VARCHAR(255),
  `is_correct` BOOLEAN DEFAULT 0,
  `display_order` INT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`question_id`) REFERENCES `question_bank`(`id`) ON DELETE CASCADE,
  INDEX `idx_question_id` (`question_id`)
);

-- =============================================
-- EXAMS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `exams` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `subject_id` INT NOT NULL,
  `created_by` INT NOT NULL,
  `exam_name` VARCHAR(150) NOT NULL,
  `exam_code` VARCHAR(50) UNIQUE NOT NULL,
  `description` TEXT,
  `total_questions` INT NOT NULL,
  `total_marks` INT NOT NULL,
  `passing_marks` INT,
  `duration_minutes` INT NOT NULL,
  `exam_date` DATETIME,
  `status` ENUM('Draft', 'Published', 'Active', 'Completed', 'Cancelled') DEFAULT 'Draft',
  `shuffle_questions` BOOLEAN DEFAULT 0,
  `shuffle_options` BOOLEAN DEFAULT 0,
  `negative_marking` BOOLEAN DEFAULT 0,
  `show_result_immediately` BOOLEAN DEFAULT 0,
  `full_screen_required` BOOLEAN DEFAULT 1,
  `auto_submit` BOOLEAN DEFAULT 1,
  `instructions` LONGTEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`subject_id`) REFERENCES `subjects`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`created_by`) REFERENCES `users`(`id`) ON DELETE RESTRICT,
  INDEX `idx_subject_id` (`subject_id`),
  INDEX `idx_status` (`status`),
  INDEX `idx_exam_date` (`exam_date`)
);

-- =============================================
-- EXAM QUESTIONS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `exam_questions` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `exam_id` INT NOT NULL,
  `question_id` INT NOT NULL,
  `question_order` INT,
  `marks` INT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`question_id`) REFERENCES `question_bank`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_exam_question` (`exam_id`, `question_id`),
  INDEX `idx_exam_id` (`exam_id`)
);

-- =============================================
-- EXAM ALLOCATION TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `exam_allocation` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `exam_id` INT NOT NULL,
  `batch_id` INT NOT NULL,
  `allocated_date` DATE DEFAULT CURDATE(),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`batch_id`) REFERENCES `batches`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_exam_batch` (`exam_id`, `batch_id`),
  INDEX `idx_batch_id` (`batch_id`)
);

-- =============================================
-- EXAM RESPONSES TABLE (Student Answers)
-- =============================================
CREATE TABLE IF NOT EXISTS `exam_responses` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `exam_id` INT NOT NULL,
  `student_id` INT NOT NULL,
  `question_id` INT NOT NULL,
  `selected_option_id` INT,
  `text_answer` LONGTEXT,
  `is_reviewed` BOOLEAN DEFAULT 0,
  `is_marked_for_review` BOOLEAN DEFAULT 0,
  `answered_at` DATETIME,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`question_id`) REFERENCES `question_bank`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`selected_option_id`) REFERENCES `question_options`(`id`) ON DELETE SET NULL,
  INDEX `idx_exam_student` (`exam_id`, `student_id`),
  INDEX `idx_student_id` (`student_id`)
);

-- =============================================
-- EXAM ATTEMPTS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `exam_attempts` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `exam_id` INT NOT NULL,
  `student_id` INT NOT NULL,
  `start_time` DATETIME NOT NULL,
  `end_time` DATETIME,
  `status` ENUM('Started', 'Submitted', 'Incomplete', 'Absent') DEFAULT 'Started',
  `ip_address` VARCHAR(45),
  `device_info` VARCHAR(255),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  INDEX `idx_exam_student` (`exam_id`, `student_id`),
  INDEX `idx_start_time` (`start_time`)
);

-- =============================================
-- RESULTS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `results` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `exam_id` INT NOT NULL,
  `student_id` INT NOT NULL,
  `obtained_marks` INT,
  `total_marks` INT NOT NULL,
  `percentage` DECIMAL(5, 2),
  `grade` VARCHAR(5),
  `status` ENUM('Pass', 'Fail') DEFAULT 'Pass',
  `rank` INT,
  `result_status` ENUM('Pending', 'Evaluated', 'Published') DEFAULT 'Pending',
  `result_date` DATETIME,
  `published_date` DATETIME,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_exam_student_result` (`exam_id`, `student_id`),
  INDEX `idx_student_id` (`student_id`),
  INDEX `idx_status` (`status`),
  INDEX `idx_result_status` (`result_status`)
);

-- =============================================
-- SUBJECT WISE MARKS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `subject_wise_marks` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `result_id` INT NOT NULL,
  `subject_id` INT NOT NULL,
  `obtained_marks` INT,
  `total_marks` INT NOT NULL,
  `percentage` DECIMAL(5, 2),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`result_id`) REFERENCES `results`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`subject_id`) REFERENCES `subjects`(`id`) ON DELETE CASCADE,
  INDEX `idx_result_id` (`result_id`)
);

-- =============================================
-- CERTIFICATES TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `certificates` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `student_id` INT NOT NULL,
  `exam_id` INT NOT NULL,
  `certificate_number` VARCHAR(50) UNIQUE NOT NULL,
  `qr_code` VARCHAR(255),
  `digital_signature` VARCHAR(255),
  `issue_date` DATE DEFAULT CURDATE(),
  `expiry_date` DATE,
  `pdf_file` VARCHAR(255),
  `is_printed` BOOLEAN DEFAULT 0,
  `is_downloaded` BOOLEAN DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  INDEX `idx_student_id` (`student_id`),
  INDEX `idx_certificate_number` (`certificate_number`)
);

-- =============================================
-- ATTENDANCE TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `attendance` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `exam_id` INT NOT NULL,
  `student_id` INT NOT NULL,
  `supervisor_id` INT,
  `status` ENUM('Present', 'Absent', 'Late') DEFAULT 'Present',
  `attendance_date` DATE DEFAULT CURDATE(),
  `remarks` TEXT,
  `marked_at` DATETIME,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`supervisor_id`) REFERENCES `supervisors`(`id`) ON DELETE SET NULL,
  INDEX `idx_exam_student` (`exam_id`, `student_id`),
  INDEX `idx_attendance_date` (`attendance_date`)
);

-- =============================================
-- INCIDENT REPORTS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `incident_reports` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `exam_id` INT NOT NULL,
  `student_id` INT NOT NULL,
  `supervisor_id` INT NOT NULL,
  `incident_type` VARCHAR(100),
  `description` LONGTEXT NOT NULL,
  `severity` ENUM('Low', 'Medium', 'High', 'Critical') DEFAULT 'Medium',
  `action_taken` TEXT,
  `status` ENUM('Open', 'Resolved', 'Closed') DEFAULT 'Open',
  `reported_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `resolved_at` DATETIME,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`exam_id`) REFERENCES `exams`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`supervisor_id`) REFERENCES `supervisors`(`id`) ON DELETE RESTRICT,
  INDEX `idx_exam_id` (`exam_id`),
  INDEX `idx_status` (`status`)
);

-- =============================================
-- NOTIFICATIONS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `title` VARCHAR(150) NOT NULL,
  `message` TEXT NOT NULL,
  `type` VARCHAR(50),
  `related_id` INT,
  `related_type` VARCHAR(50),
  `is_read` BOOLEAN DEFAULT 0,
  `read_at` DATETIME,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  INDEX `idx_user_id` (`user_id`),
  INDEX `idx_is_read` (`is_read`)
);

-- =============================================
-- ACTIVITY LOGS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `activity_logs` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `action` VARCHAR(100) NOT NULL,
  `description` TEXT,
  `ip_address` VARCHAR(45),
  `user_agent` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  INDEX `idx_user_id` (`user_id`),
  INDEX `idx_created_at` (`created_at`)
);

-- =============================================
-- PAYMENTS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `payments` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `student_id` INT NOT NULL,
  `batch_id` INT NOT NULL,
  `amount` DECIMAL(10, 2) NOT NULL,
  `payment_date` DATE,
  `payment_method` VARCHAR(50),
  `transaction_id` VARCHAR(100) UNIQUE,
  `status` ENUM('Pending', 'Completed', 'Failed', 'Refunded') DEFAULT 'Pending',
  `receipt_number` VARCHAR(50) UNIQUE,
  `receipt_file` VARCHAR(255),
  `remarks` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`student_id`) REFERENCES `students`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`batch_id`) REFERENCES `batches`(`id`) ON DELETE RESTRICT,
  INDEX `idx_student_id` (`student_id`),
  INDEX `idx_status` (`status`)
);

-- =============================================
-- SETTINGS TABLE
-- =============================================
CREATE TABLE IF NOT EXISTS `settings` (
  `id` INT PRIMARY KEY AUTO_INCREMENT,
  `institute_id` INT,
  `setting_key` VARCHAR(100) NOT NULL,
  `setting_value` LONGTEXT,
  `description` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`institute_id`) REFERENCES `institutes`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_setting` (`institute_id`, `setting_key`)
);

-- =============================================
-- INSERT SAMPLE DATA
-- =============================================

INSERT INTO `question_types` (`name`, `description`) VALUES
('MCQ', 'Multiple Choice Question'),
('True/False', 'True or False Question'),
('Fill in the Blank', 'Fill in the Blank'),
('Short Answer', 'Short Answer Question'),
('Long Answer', 'Long Answer Question'),
('Programming', 'Programming Question'),
('Image Based', 'Image Based Question');

INSERT INTO `institutes` (`name`, `description`, `email`, `phone`, `city`, `state`, `country`, `established_year`) VALUES
('Global Institute of Excellence', 'Leading educational institute', 'info@gie.edu', '+91-9876543210', 'Delhi', 'Delhi', 'India', 2010);

INSERT INTO `users` (`role_id`, `first_name`, `last_name`, `email`, `phone`, `password`, `gender`) VALUES
(1, 'Admin', 'User', 'admin@exampro.com', '+91-9999999999', '$2y$12$6h2pMV/cAQHBNwGVnQEhfes8xKVYwvXYlf3Ql8nF3Zd0dKqF8Eyde', 'Male');

CREATE INDEX idx_created_at_desc ON exams(created_at DESC);
CREATE INDEX idx_exam_date_range ON exams(exam_date, status);
