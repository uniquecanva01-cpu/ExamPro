<?php
/**
 * Database Configuration
 * ExamPro - Exam Management System
 */

// Database Credentials
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'exampro_db');
define('DB_PORT', 3306);

// MySQL Connection Charset
define('DB_CHARSET', 'utf8mb4');

// Application Settings
define('APP_NAME', 'ExamPro');
define('APP_VERSION', '1.0.0');
define('APP_URL', 'http://localhost/ExamPro');
define('UPLOAD_DIR', __DIR__ . '/../uploads/');
define('REPORT_DIR', __DIR__ . '/../reports/');
define('CERT_DIR', __DIR__ . '/../certificates/');

// Session Configuration
define('SESSION_TIMEOUT', 1800); // 30 minutes
define('REMEMBER_ME_DURATION', 604800); // 7 days

// Security
define('JWT_SECRET', 'ExamPro_Secure_Key_2024');
define('HASH_ALGO', 'bcrypt');

// Database Connection
try {
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME, DB_PORT);
    
    // Check connection
    if ($conn->connect_error) {
        die('Database Connection Failed: ' . $conn->connect_error);
    }
    
    // Set charset
    $conn->set_charset(DB_CHARSET);
    
    // Set timezone
    $conn->query("SET time_zone = '+00:00'");
    
} catch (Exception $e) {
    die('Connection Error: ' . $e->getMessage());
}

// Enable error reporting in development
if ($_ENV['APP_ENV'] !== 'production') {
    error_reporting(E_ALL);
    ini_set('display_errors', 1);
} else {
    error_reporting(E_ALL);
    ini_set('display_errors', 0);
}
?>