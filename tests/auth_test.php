<?php
// 简单测试脚本
require_once 'src/auth.php';

$tests = 0;
$passed = 0;

function assert_true($condition, $msg) {
    global $tests, $passed;
    $tests++;
    if ($condition) { $passed++; echo "[PASS] $msg\n"; }
    else { echo "[FAIL] $msg\n"; }
}

assert_true(getUserById(1)['name'] === 'Alice', 'getUserById returns correct user');
assert_true(getUserById(999) === null,           'getUserById returns null for missing');
assert_true(validateToken(str_repeat('a', 32)),  'validateToken accepts 32-char token');
assert_true(!validateToken('short'),             'validateToken rejects short token');

echo "\n$passed/$tests tests passed\n";
