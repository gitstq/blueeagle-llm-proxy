#!/bin/bash
# ============================================
# 蓝鹰AI网关 (BlueEagle AI Gateway) - cURL 调用示例
# 官方网站: https://ahg.codes
# ============================================

# ⚠️ 请将 YOUR_API_KEY 替换为你的实际API Key
API_KEY="YOUR_API_KEY"
BASE_URL="https://ahg.codes/v1"

echo "🦅 蓝鹰AI网关 cURL 调用示例"
echo "🌐 官方网站: https://ahg.codes"
echo ""

# ------------------------------------------
# 1. 调用 GPT-4o
# ------------------------------------------
echo "=== 调用 GPT-4o ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Say hello in 5 languages."}
    ],
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || echo "请安装 jq 或 python3 来格式化输出"

echo ""
echo ""

# ------------------------------------------
# 2. 调用 Claude 4 Sonnet
# ------------------------------------------
echo "=== 调用 Claude 4 Sonnet ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-4-sonnet",
    "messages": [
      {"role": "user", "content": "What is the meaning of life?"}
    ],
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || echo "请安装 jq 或 python3 来格式化输出"

echo ""
echo ""

# ------------------------------------------
# 3. 调用 Gemini 2.5 Pro
# ------------------------------------------
echo "=== 调用 Gemini 2.5 Pro ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "Explain quantum computing simply."}
    ],
    "max_tokens": 256
  }' | python3 -m json.tool 2>/dev/null || echo "请安装 jq 或 python3 来格式化输出"

echo ""
echo ""

# ------------------------------------------
# 4. 流式输出示例
# ------------------------------------------
echo "=== 流式输出 (GPT-4o-mini) ==="
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o-mini",
    "messages": [
      {"role": "user", "content": "用中文写一首五言绝句。"}
    ],
    "stream": true
  }'

echo ""
echo ""

# ------------------------------------------
# 5. 查询可用模型列表
# ------------------------------------------
echo "=== 查询可用模型列表 ==="
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" | python3 -m json.tool 2>/dev/null || echo "请安装 jq 或 python3 来格式化输出"

echo ""
echo "✅ 示例执行完毕"
echo "🔑 前往 https://ahg.codes 注册获取API Key（注册即送测试额度）"
