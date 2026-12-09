<?php
declare(strict_types=1);
if (session_status() !== PHP_SESSION_ACTIVE) session_start();
function e($value): string { return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); }
function rupiah($value): string { return 'Rp' . number_format((float)$value, 0, ',', '.'); }
function redirect(string $url): never { header('Location: '.$url); exit; }
function csrf_token(): string {
    if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32));
    return $_SESSION['csrf'];
}
function verify_csrf(): void {
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $token = $_POST['csrf'] ?? '';
        if (!hash_equals($_SESSION['csrf'] ?? '', $token)) {
            http_response_code(419); exit('Permintaan tidak valid. Muat ulang halaman.');
        }
    }
}
function setting(PDO $pdo, string $key, string $fallback=''): string {
    $s=$pdo->prepare('SELECT setting_value FROM settings WHERE setting_key=?');
    $s->execute([$key]); return (string)($s->fetchColumn() ?: $fallback);
}
function product_status(array $p): string { return ((int)$p['stock'] > 0 && $p['status'] === 'READY') ? 'READY' : 'SOLD OUT'; }
