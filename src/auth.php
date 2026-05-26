<?php
/**
 * 用户认证模块
 */

function getUserById(int $id): ?array {
    // 模拟数据库查询
    $users = [
        1 => ['id' => 1, 'name' => 'Alice', 'role' => 'admin'],
        2 => ['id' => 2, 'name' => 'Bob',   'role' => 'user'],
    ];
    return $users[$id] ?? null;
}

function validateToken(string $token): bool {
    return strlen($token) === 32;
}

function hashPassword(string $password): string {
    return password_hash($password, PASSWORD_BCRYPT);
}
