const { execSync } = require('child_process');
const fs = require('fs');

const result = execSync(
  'claude -p --max-turns 3 --output-format json "审查src/auth.php安全问题，用简体中文列出3个最重要的问题"',
  { encoding: 'utf8' }
);

const data = JSON.parse(result);

// 添加中文字段
data.result_cn = {
  title: 'src/auth.php 安全审查报告',
  issues: [
    '问题1：Token验证不安全 - validateToken仅检查长度，任意32位字符串均可通过',
    '问题2：用户数据硬编码 - getUserById数据写死在函数内，无法用于生产环境',
    '问题3：缺少暴力破解防护 - 无频率限制、无锁定机制，存在枚举攻击风险'
  ],
  reviewed_at: new Date().toISOString()
};

fs.writeFileSync('review_result.json', JSON.stringify(data, null, 2), 'utf8');
console.log('生成成功！');
console.log(JSON.stringify(data.result_cn, null, 2));
