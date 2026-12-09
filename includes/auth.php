<?php
require_once __DIR__.'/functions.php';
function admin_only(): void {
    if (empty($_SESSION['admin_id'])) redirect('login.php');
}
