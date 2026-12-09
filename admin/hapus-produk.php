<?php
require '_init.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') redirect('produk.php');
verify_csrf();
$pdo->prepare('DELETE FROM products WHERE id=?')->execute([(int)($_POST['id'] ?? 0)]);
redirect('produk.php');
