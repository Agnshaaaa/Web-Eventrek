<?php
$host = 'localhost';
$user = 'root';
$pass = '';
$db   = 'eventrek2'; // Nama database baru

$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) {
    die(json_encode(["error" => "Koneksi Gagal"]));
}
?>