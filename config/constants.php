<?php
/**
 * Application Constants
 * ExamPro - Exam Management System
 */

// User Roles
define('ROLE_SUPER_ADMIN', 1);
define('ROLE_ADMIN', 2);
define('ROLE_SUPERVISOR', 3);
define('ROLE_TEACHER', 4);
define('ROLE_STUDENT', 5);

const ROLE_NAMES = [
    ROLE_SUPER_ADMIN => 'Super Admin',
    ROLE_ADMIN => 'Admin',
    ROLE_SUPERVISOR => 'Supervisor',
    ROLE_TEACHER => 'Teacher',
    ROLE_STUDENT => 'Student'
];

// Question Types
define('Q_TYPE_MCQ', 1);
define('Q_TYPE_TRUE_FALSE', 2);
define('Q_TYPE_FILL_BLANK', 3);
define('Q_TYPE_SHORT_ANSWER', 4);
define('Q_TYPE_LONG_ANSWER', 5);
define('Q_TYPE_PROGRAMMING', 6);
define('Q_TYPE_IMAGE', 7);

const QUESTION_TYPES = [
    Q_TYPE_MCQ => 'Multiple Choice',
    Q_TYPE_TRUE_FALSE => 'True/False',
    Q_TYPE_FILL_BLANK => 'Fill in the Blank',
    Q_TYPE_SHORT_ANSWER => 'Short Answer',
    Q_TYPE_LONG_ANSWER => 'Long Answer',
    Q_TYPE_PROGRAMMING => 'Programming',
    Q_TYPE_IMAGE => 'Image Based'
];

// Difficulty Levels
define('DIFFICULTY_EASY', 1);
define('DIFFICULTY_MEDIUM', 2);
define('DIFFICULTY_HARD', 3);

const DIFFICULTY_LEVELS = [
    DIFFICULTY_EASY => 'Easy',
    DIFFICULTY_MEDIUM => 'Medium',
    DIFFICULTY_HARD => 'Hard'
];

// Exam Status
define('EXAM_DRAFT', 1);
define('EXAM_PUBLISHED', 2);
define('EXAM_ACTIVE', 3);
define('EXAM_COMPLETED', 4);
define('EXAM_CANCELLED', 5);

const EXAM_STATUSES = [
    EXAM_DRAFT => 'Draft',
    EXAM_PUBLISHED => 'Published',
    EXAM_ACTIVE => 'Active',
    EXAM_COMPLETED => 'Completed',
    EXAM_CANCELLED => 'Cancelled'
];

// Result Status
define('RESULT_PENDING', 1);
define('RESULT_EVALUATED', 2);
define('RESULT_PUBLISHED', 3);

// Attendance Status
define('ATTENDANCE_PRESENT', 1);
define('ATTENDANCE_ABSENT', 2);
define('ATTENDANCE_LATE', 3);

// Pagination
define('ITEMS_PER_PAGE', 10);
define('ITEMS_PER_PAGE_REPORT', 50);

// File Upload Limits
define('MAX_FILE_SIZE', 5242880); // 5MB
define('ALLOWED_UPLOAD_TYPES', ['jpg', 'jpeg', 'png', 'gif', 'pdf', 'doc', 'docx', 'xls', 'xlsx']);
?>