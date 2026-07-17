<?php
/**
 * Global Helper Functions
 * ExamPro - Exam Management System
 */

require_once 'db.php';
require_once 'constants.php';

/**
 * Sanitize user input
 */
function sanitize($data) {
    global $conn;
    return $conn->real_escape_string(trim($data));
}

/**
 * Validate email format
 */
function isValidEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

/**
 * Hash password using bcrypt
 */
function hashPassword($password) {
    return password_hash($password, PASSWORD_BCRYPT, ['cost' => 12]);
}

/**
 * Verify password
 */
function verifyPassword($password, $hash) {
    return password_verify($password, $hash);
}

/**
 * Generate unique ID
 */
function generateUniqueID($prefix = '') {
    return $prefix . uniqid() . time();
}

/**
 * Generate random string
 */
function generateRandomString($length = 16) {
    return bin2hex(random_bytes($length / 2));
}

/**
 * Check if user is logged in
 */
function isLoggedIn() {
    return isset($_SESSION['user_id']) && !empty($_SESSION['user_id']);
}

/**
 * Get current user role
 */
function getUserRole() {
    return $_SESSION['role'] ?? null;
}

/**
 * Check if user has specific role
 */
function hasRole($roles) {
    if (!isLoggedIn()) return false;
    $userRole = getUserRole();
    if (is_array($roles)) {
        return in_array($userRole, $roles);
    }
    return $userRole === $roles;
}

/**
 * Redirect to URL
 */
function redirect($url) {
    header('Location: ' . $url);
    exit();
}

/**
 * Get base URL
 */
function baseUrl($path = '') {
    return APP_URL . '/' . ltrim($path, '/');
}

/**
 * Format date
 */
function formatDate($date, $format = 'Y-m-d H:i:s') {
    $timestamp = strtotime($date);
    return date($format, $timestamp);
}

/**
 * Get time ago
 */
function timeAgo($date) {
    $timestamp = strtotime($date);
    $diff = time() - $timestamp;
    
    if ($diff < 60) return $diff . ' seconds ago';
    if ($diff < 3600) return floor($diff / 60) . ' minutes ago';
    if ($diff < 86400) return floor($diff / 3600) . ' hours ago';
    if ($diff < 604800) return floor($diff / 86400) . ' days ago';
    
    return formatDate($date, 'd M Y');
}

/**
 * Calculate percentage
 */
function calculatePercentage($obtained, $total) {
    if ($total == 0) return 0;
    return round(($obtained / $total) * 100, 2);
}

/**
 * Get grade based on percentage
 */
function getGrade($percentage) {
    if ($percentage >= 90) return 'A+';
    if ($percentage >= 80) return 'A';
    if ($percentage >= 70) return 'B+';
    if ($percentage >= 60) return 'B';
    if ($percentage >= 50) return 'C';
    return 'F';
}

/**
 * Check if file upload is valid
 */
function isValidUpload($file) {
    if (!isset($file['tmp_name']) || empty($file['tmp_name'])) {
        return false;
    }
    
    if ($file['size'] > MAX_FILE_SIZE) {
        return false;
    }
    
    $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
    return in_array($ext, ALLOWED_UPLOAD_TYPES);
}

/**
 * Save uploaded file
 */
function saveUploadedFile($file, $directory) {
    if (!isValidUpload($file)) {
        return false;
    }
    
    if (!is_dir($directory)) {
        mkdir($directory, 0755, true);
    }
    
    $filename = generateRandomString() . '_' . basename($file['name']);
    $filepath = $directory . $filename;
    
    if (move_uploaded_file($file['tmp_name'], $filepath)) {
        return $filename;
    }
    
    return false;
}

/**
 * Log activity
 */
function logActivity($userId, $action, $description, $ipAddress = null) {
    global $conn;
    
    if ($ipAddress === null) {
        $ipAddress = $_SERVER['REMOTE_ADDR'] ?? '';
    }
    
    $sql = "INSERT INTO activity_logs (user_id, action, description, ip_address, created_at) 
            VALUES (?, ?, ?, ?, NOW())";
    
    if ($stmt = $conn->prepare($sql)) {
        $stmt->bind_param('isss', $userId, $action, $description, $ipAddress);
        return $stmt->execute();
    }
    
    return false;
}

/**
 * Send email
 */
function sendEmail($to, $subject, $message, $headers = null) {
    if ($headers === null) {
        $headers = "MIME-Version: 1.0" . "\r\n";
        $headers .= "Content-type: text/html; charset=UTF-8" . "\r\n";
        $headers .= "From: " . APP_NAME . " <noreply@exampro.com>" . "\r\n";
    }
    
    return mail($to, $subject, $message, $headers);
}

/**
 * Generate PDF (placeholder - requires TCPDF or similar library)
 */
function generatePDF($content, $filename) {
    // Implementation would use TCPDF library
    return true;
}

/**
 * Generate QR Code
 */
function generateQRCode($data) {
    // Implementation would use QR Code library
    return true;
}
?>