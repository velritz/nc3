<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');

try {
    // UPDATE THESE 4 LINES WITH YOUR MySQL INFO
    $host = 'localhost';
    $dbname = 'quiz_db';           // Your database name
    $username = 'root';            // Usually 'root' for local
    $password = '';                // Usually empty for local XAMPP/WAMP
    
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    $stmt = $pdo->prepare("SELECT * FROM flags ORDER BY RAND() LIMIT 15");
    $stmt->execute();
    $questions = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    echo json_encode($questions);
    
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(['error' => $e->getMessage()]);
}
?>