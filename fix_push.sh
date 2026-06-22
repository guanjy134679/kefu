#!/bin/bash
set -e
cd /d/kefu

echo "=== 1. 重置到根提交 ==="
ROOT=$(git rev-list --max-parents=0 HEAD)
git reset --soft "$ROOT"

echo "=== 2. 清空暂存区 ==="
git reset HEAD

echo "=== 3. 重新添加 (按 .gitignore 排除非代码文件) ==="
git add .

echo "=== 4. 检查暂存区文件数 ==="
STAGED=$(git diff --cached --name-only | wc -l)
echo "暂存文件: $STAGED"

echo "=== 5. 检查是否还有大文件漏网 ==="
git ls-files | grep -E '\.(jar|parquet|zip|png|jpg|ipynb|csv|class)$$' && echo "还有漏网之鱼!" || echo "干净，没有大文件"

echo "=== 6. 提交 ==="
git commit -m "chore: initial project setup with llm_backend"

echo "=== 7. 推送 ==="
git push -u origin master 2>&1

echo "=== 完成 ==="
