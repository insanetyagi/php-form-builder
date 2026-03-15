<?php
// Use Docker service name 'db' as host
$host = "db";                // MySQL container service name
$user = "bikerentaluser";    // from docker-compose.yml
$password = "bikerentalpass"; // from docker-compose.yml
$database = "form_builder";   // database name you initialized

// Connect to MySQL
$conn = mysqli_connect($host, $user, $password, $database);

// Check connection
if (!$conn) {
    die("Database connection failed: " . mysqli_connect_error());
}
?>