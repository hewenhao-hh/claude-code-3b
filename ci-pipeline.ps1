# ================================================
# 模拟 GitHub Actions CI/CD 流水线
# 对应 .github/workflows/claude-review.yml
# ================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Claude Code CI/CD Pipeline (Local)" -ForegroundColor Cyan  
Write-Host "========================================" -ForegroundColor Cyan

# Step 1: 检查变更文件
Write-Host "`n[Step 1] 检查变更文件..." -ForegroundColor Yellow
$changedFiles = git diff --name-only HEAD~1 HEAD 2>$null
if (-not $changedFiles) { $changedFiles = "src/auth.php" }
Write-Host "变更文件: $changedFiles" -ForegroundColor Green

# Step 2: Claude审查代码
Write-Host "`n[Step 2] Claude审查代码 (claude -p --max-turns 3 --output-format json)..." -ForegroundColor Yellow
$reviewJson = claude -p --max-turns 3 --output-format json "Review src/auth.php for security issues. List top 3 issues briefly in English."
$reviewJson | Out-File -FilePath review_result.json -Encoding utf8
Write-Host "审查完成，结果已保存到 review_result.json" -ForegroundColor Green

# Step 3: 解析JSON结果（模拟jq处理）
Write-Host "`n[Step 3] 解析JSON结果..." -ForegroundColor Yellow
$data = $reviewJson | ConvertFrom-Json
Write-Host "审查结论:" -ForegroundColor Green
Write-Host $data.result
Write-Host "`n耗时: $($data.duration_ms)ms | Turns: $($data.num_turns) | 费用: `$$($data.total_cost_usd)" -ForegroundColor Gray

# Step 4: 判断是否通过
Write-Host "`n[Step 4] 判断流水线结果..." -ForegroundColor Yellow
if ($data.is_error -eq $false) {
    Write-Host "✅ Pipeline PASSED - 审查完成，无执行错误" -ForegroundColor Green
    exit 0
} else {
    Write-Host "❌ Pipeline FAILED - 审查执行出错" -ForegroundColor Red
    exit 1
}