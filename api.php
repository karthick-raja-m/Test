<?php
// INVALID: Multiple PHP security issues

$password = "admin123";  // INVALID: hardcoded

// INVALID: SQL injection
$user = $_GET['user'];
$query = "SELECT * FROM users WHERE name = '$user'";
$result = mysqli_query($conn, $query);

// INVALID: XSS
echo "Welcome, " . $_GET['name'];

// INVALID: Command injection
$file = $_GET['file'];
system("cat " . $file);

// INVALID: File inclusion
include($_GET['page'] . ".php");

// INVALID: Insecure deserialization
$data = unserialize($_COOKIE['data']);

// INVALID: Weak password hash
$hash = md5($password);

// INVALID: No CSRF protection
if ($_POST['action'] == 'delete') {
    deleteUser($_POST['id']);
}

// INVALID: Exposing errors
error_reporting(E_ALL);
ini_set('display_errors', 1);

// INVALID: Session fixation
session_start();
$_SESSION['user'] = $_GET['user'];
?>
