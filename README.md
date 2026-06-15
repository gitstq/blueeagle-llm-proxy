<div align="center">

# 🦅 蓝鹰AI网关 | BlueEagle AI Gateway

### 全球顶尖大模型统一API网关 · 一站式接入所有主流AI模型
### The Unified API Gateway for All Leading AI Models

**🌐 官方网站：[https://ahg.codes](https://ahg.codes)**

[![0.09x Ultra Low Cost](https://img.shields.io/badge/Cost-0.09x_Official_Price-brightgreen?style=for-the-badge)](https://ahg.codes)
[![1:1 Recharge](https://img.shields.io/badge/Recharge-1%3A1_Rate-blue?style=for-the-badge)](https://ahg.codes)
[![100% Native Pool](https://img.shields.io/badge/Pool-100%25_Native_Official-orange?style=for-the-badge)](https://ahg.codes)
[![OpenAI Compatible](https://img.shields.io/badge/API-OpenAI_Compatible-purple?style=for-the-badge)](https://ahg.codes)
[![Free Trial](https://img.shields.io/badge/Trial-Free_Credits-success?style=for-the-badge)](https://ahg.codes)
[![Zero Migration](https://img.shields.io/badge/Migration-Zero_Code_Changes-cyan?style=for-the-badge)](https://ahg.codes)

> **"一个API，访问所有顶尖AI模型。仅需官方价格的9%。"**
> *"One API to access all leading AI models. Only 9% of official pricing."*

</div>

---

## 📖 项目简介 | About

**蓝鹰AI网关（BlueEagle AI Gateway）** 是一个高性能、低成本的AI大模型API中转服务。通过统一接口，开发者可以无缝访问 OpenAI GPT、Anthropic Claude、Google Gemini 等全球顶尖大模型，**无需修改任何现有代码**。

**BlueEagle AI Gateway** is a high-performance, ultra-low-cost API gateway for leading AI models. Access OpenAI GPT, Anthropic Claude, Google Gemini and more through a single unified API — **zero code changes required**.

🔥 **核心数据 | Key Metrics:**
- 💰 消耗倍率仅 **0.09x** — 仅为官方定价的 **9%**
- 💳 充值比例 **1:1** — 充1元人民币 = 1美元官方额度
- 🎯 100%原生官方号池，零掺假、零共享
- 🔄 多账号智能负载均衡 + 毫秒级故障切换
- ⏰ 额度永久有效，用多少付多少

---

## ✨ 核心优势 | Core Advantages

| 优势 | 说明 |
|------|------|
| 💰 **0.09x 极致低价** | 仅为官方价格的9%，GPT-4o单次对话低至几分钱 |
| 💳 **1:1 充值比例** | 充1元 = 1美元额度，汇率优势最大化 |
| 🎯 **100%原生号池** | 纯官方账号，无掺假、无共享、无二次中转 |
| 🔌 **零代码迁移** | 完全兼容OpenAI接口规范，改一个base_url即可 |
| ⚡ **智能负载均衡** | 多账号自动调度，毫秒级故障切换，99.9%可用性 |
| 🎁 **免费测试** | 注册即送测试额度，零风险体验全部功能 |
| ♾️ **额度永不过期** | 按量计费，用多少付多少，余额不清零 |
| 🔒 **安全可靠** | HTTPS加密传输，API Key独立隔离 |

---

## 📋 支持模型 | Supported Models

| 模型系列 | 支持状态 | 代表模型 |
|----------|----------|----------|
| **OpenAI GPT** | ✅ 已支持 | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-3.5-Turbo, o1, o3 |
| **Anthropic Claude** | ✅ 已支持 | Claude 4 Sonnet, Claude 4 Opus, Claude 3.5 Sonnet, Claude 3 Haiku |
| **Google Gemini** | ✅ 已支持 | Gemini 2.5 Pro, Gemini 2.5 Flash, Gemini 2.0 |
| **Antigravity** | ✅ 已支持 | Antigravity 全系列 |
| **DeepSeek** | 🔜 即将支持 | DeepSeek V3, DeepSeek R1 |
| **通义千问** | 🔜 即将支持 | Qwen-Max, Qwen-Plus |
| **Llama 3** | 🔜 即将支持 | Llama 3.1 405B, Llama 3.1 70B |

> 📌 持续更新中，更多模型即将上线！访问 [https://ahg.codes](https://ahg.codes) 获取最新列表。

---

## 🚀 快速开始 | Quick Start

### 1. 注册获取API Key

前往 [https://ahg.codes](https://ahg.codes) 注册账号，在控制台获取你的 API Key。注册即送免费测试额度！

### 2. 修改Base URL

将你现有的API调用中的 `base_url` 替换为：

```
https://ahg.codes/v1
```

### 3. 开始调用

#### cURL 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Hello from BlueEagle AI Gateway!"}
    ]
  }'
```

#### Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "user", "content": "Hello from BlueEagle AI Gateway!"}
    ]
)

print(response.choices[0].message.content)
```

#### Node.js 示例

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',
  baseURL: 'https://ahg.codes/v1'
});

const response = await client.chat.completions.create({
  model: 'gpt-4o',
  messages: [
    { role: 'user', content: 'Hello from BlueEagle AI Gateway!' }
  ]
});

console.log(response.choices[0].message.content);
```

#### Claude 模型调用示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="claude-4-sonnet",
    messages=[
        {"role": "user", "content": "用中文写一首关于蓝鹰的诗"}
    ]
)

print(response.choices[0].message.content)
```

#### Gemini 模型调用示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gemini-2.5-pro",
    messages=[
        {"role": "user", "content": "Explain quantum computing in simple terms"}
    ]
)

print(response.choices[0].message.content)
```

> 💡 **提示**：所有模型均通过统一的OpenAI兼容接口调用，无需安装额外的SDK！

---

## 💰 充值与计费 | Pricing & Billing

### 充值比例：1:1

| 充值金额 | 获得额度 | 等效官方价值 |
|----------|----------|-------------|
| ¥10 人民币 | $10 美元额度 | ~$111 美元官方费用 |
| ¥50 人民币 | $50 美元额度 | ~$556 美元官方费用 |
| ¥100 人民币 | $100 美元额度 | ~$1,111 美元官方费用 |

### 计费示例

以 GPT-4o 为例（官方价格：$2.5/百万输入Token，$10/百万输出Token）：

| 操作 | 官方费用 | 蓝鹰费用 | 节省 |
|------|---------|---------|------|
| 100万输入Token | $2.50 | $0.225 | **91%** |
| 100万输出Token | $10.00 | $0.90 | **91%** |
| 一次典型对话(约2K Token) | ~$0.02 | ~$0.002 | **91%** |

> ⏰ **额度永不过期**：充值的额度永久有效，不设任何有效期限制。

---

## ⚔️ 竞品对比 | Comparison

| 特性 | 蓝鹰AI网关 | 其他中转站 | 官方直连 |
|------|-----------|-----------|---------|
| **价格倍率** | **0.09x** | 0.3x ~ 1.0x | 1.0x |
| **充值比例** | **1:1** | 1:5 ~ 1:10 | 1:7+ |
| **号池质量** | **100%原生官方** | 混合/共享 | 原生官方 |
| **故障切换** | **毫秒级自动** | 手动/慢速 | N/A |
| **负载均衡** | **多账号智能** | 单点/简单 | N/A |
| **支持模型数** | **持续增加中** | 有限 | 各自独立 |
| **接口兼容** | **OpenAI兼容** | 部分兼容 | 各自不同 |
| **免费测试** | ✅ | ❌ 通常无 | ✅ 有限 |
| **额度过期** | **永不过期** | 30~90天 | 按月计费 |

---

## 🏗️ 项目结构 | Project Structure

```
blueeagle-ai-gateway/
├── README.md                    # 项目说明文档（本文件）
├── LICENSE                      # 开源许可证
├── examples/                    # 调用示例代码
│   ├── python_example.py        # Python 示例
│   ├── node_example.js          # Node.js 示例
│   └── curl_example.sh          # cURL 示例
└── .github/
    └── workflows/               # GitHub Actions
```

---

## 📞 联系与支持 | Contact & Support

- 🌐 **官方网站**：[https://ahg.codes](https://ahg.codes)
- 📧 **联系邮箱**：通过官网控制台提交工单
- 💬 **技术支持**：注册后通过控制台在线客服获取实时支持

---

## ⚠️ 免责声明 | Disclaimer

本项目为 **蓝鹰AI网关（BlueEagle AI Gateway）** 的宣传介绍仓库，旨在帮助开发者了解和使用该服务。

- 本仓库中所有API调用均需通过 [https://ahg.codes](https://ahg.codes) 官方注册获取合法API Key
- 请遵守各AI模型提供商的使用条款和当地法律法规
- 本服务仅提供API中转功能，不对用户生成的内容负责
- 价格信息以官网 [https://ahg.codes](https://ahg.codes) 实时数据为准

---

<div align="center">

**⭐ 如果这个项目对你有帮助，请给一个Star！⭐**

**If this project helps you, please give it a Star!**

[开始使用 | Get Started](https://ahg.codes)

</div>
