<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");

$host = 'localhost'; $user = 'root'; $pass = ''; $db = 'eventrek2';
$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    echo json_encode(["status" => "error", "message" => "DB Error"]); exit;
}

$action = $_GET['action'] ?? '';
$method = $_SERVER['REQUEST_METHOD'];

function jsonOut($data) { echo json_encode($data); exit; }

// --- AUTH ---
if ($action == 'login' && $method == 'POST') {
    $d = json_decode(file_get_contents("php://input"), true);
    $stmt = $conn->prepare("SELECT * FROM users WHERE email=? AND password=?");
    $stmt->bind_param("ss", $d['email'], $d['password']);
    $stmt->execute();
    $res = $stmt->get_result()->fetch_assoc();
    if ($res) jsonOut(["status" => "ok", "user" => $res]);
    else jsonOut(["status" => "error", "message" => "Email/Password salah"]);
}

if ($action == 'register_user' && $method == 'POST') {
    $d = json_decode(file_get_contents("php://input"), true);
    $check = $conn->query("SELECT id FROM users WHERE email='{$d['email']}'");
    if($check->num_rows > 0) jsonOut(["status"=>"error", "message"=>"Email sudah ada"]);
    
    $stmt = $conn->prepare("INSERT INTO users (name, email, password) VALUES (?, ?, ?)");
    $stmt->bind_param("sss", $d['name'], $d['email'], $d['password']);
    if ($stmt->execute()) jsonOut(["status" => "ok"]);
    else jsonOut(["status" => "error", "message" => "Gagal daftar"]);
}

// --- EVENTS ---
if ($action == 'list' && $method == 'GET') {
    $q = $_GET['q'] ?? '';
    // Logika: Jika search kosong, ambil semua upcoming. Jika ada search, cari di tabel events
    if ($q == "") {
        $sql = "SELECT * FROM view_upcoming_events ORDER BY date ASC";
    } else {
        $safe_q = $conn->real_escape_string($q);
        $sql = "SELECT * FROM events WHERE name LIKE '%$safe_q%' OR location LIKE '%$safe_q%' ORDER BY date ASC";
    }
    $res = $conn->query($sql);
    $data = [];
    while ($r = $res->fetch_assoc()) $data[] = $r;
    jsonOut($data);
}

// --- BOOKING / REGISTER EVENT ---
if ($action == 'register' && $method == 'POST') {
    $d = json_decode(file_get_contents("php://input"), true);
    $uid = intval($d['user_id']);
    $eid = intval($d['event_id']);

    // Cek double booking
    $cek = $conn->query("SELECT id FROM registration WHERE user_id=$uid AND event_id=$eid");
    if ($cek->num_rows > 0) jsonOut(["status" => "error", "message" => "Anda sudah terdaftar di event ini."]);

    // Insert (Trigger DB akan generate code unik)
    if ($conn->query("INSERT INTO registration (user_id, event_id) VALUES ($uid, $eid)")) {
        jsonOut(["status" => "ok", "message" => "Registrasi Berhasil!"]);
    } else {
        jsonOut(["status" => "error", "message" => "Gagal booking."]);
    }
}

// --- MY EVENTS (HISTORY) ---
if ($action == 'my_events' && $method == 'GET') {
    $uid = intval($_GET['user_id'] ?? 0);
    // Join tabel registration dan events
    $sql = "SELECT r.id as reg_id, r.code, r.created_at, e.name, e.date, e.location, e.price 
            FROM registration r 
            JOIN events e ON r.event_id = e.id 
            WHERE r.user_id = $uid 
            ORDER BY e.date ASC";
    
    $res = $conn->query($sql);
    $data = [];
    while ($r = $res->fetch_assoc()) $data[] = $r;
    jsonOut($data);
}

jsonOut(["status" => "error", "message" => "Action not found"]);
?>