<?php
$pageTitle = $pageTitle ?? 'BAKOL EDAN';
$cartCount = array_sum($_SESSION['cart'] ?? []);
?>
<!doctype html><html lang="id"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#f2c64b"><link rel="manifest" href="manifest.json">
<title><?= e($pageTitle) ?> | BAKOL EDAN</title>
<link rel="stylesheet" href="assets/css/style.css">
</head><body>
<header class="topbar"><a class="brand" href="index.php"><img src="assets/images/logo/logo-bakol-edan.jpg" alt="Logo Bakol Edan"><span>BAKOL EDAN<small>Modal Nekat, Rasane Nikmat!</small></span></a>
<button class="menu-toggle" aria-label="Buka menu">☰</button>
<nav class="nav"><a href="index.php">Home</a><a href="produk.php">Varian Rasa</a><a href="tentang.php">Tentang Kami</a><a href="contact.php">Contact</a><a href="keranjang.php">Keranjang (<?= (int)$cartCount ?>)</a><a href="status-pesanan.php">Lacak Pesanan</a></nav></header>
<main>
