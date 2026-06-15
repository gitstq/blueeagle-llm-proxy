/**
 * 蓝鹰AI网关 (BlueEagle AI Gateway) - Node.js 调用示例
 * 官方网站: https://ahg.codes
 */

import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY', // 替换为你的API Key
  baseURL: 'https://ahg.codes/v1',
});

// 调用 GPT-4o
async function callGPT4o() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: '介绍一下蓝鹰AI网关的核心优势。' },
    ],
    max_tokens: 1024,
    temperature: 0.7,
  });

  console.log('=== GPT-4o 回复 ===');
  console.log(`模型: ${response.model}`);
  console.log(`内容: ${response.choices[0].message.content}`);
  console.log(`Token用量: 输入=${response.usage.prompt_tokens}, 输出=${response.usage.completion_tokens}`);
  console.log();
}

// 调用 Claude
async function callClaude() {
  const response = await client.chat.completions.create({
    model: 'claude-4-sonnet',
    messages: [
      { role: 'user', content: 'Write a short poem about technology.' },
    ],
    max_tokens: 256,
  });

  console.log('=== Claude 4 Sonnet 回复 ===');
  console.log(`内容: ${response.choices[0].message.content}`);
  console.log();
}

// 调用 Gemini
async function callGemini() {
  const response = await client.chat.completions.create({
    model: 'gemini-2.5-pro',
    messages: [
      { role: 'user', content: 'Explain machine learning in simple terms.' },
    ],
    max_tokens: 512,
  });

  console.log('=== Gemini 2.5 Pro 回复 ===');
  console.log(`内容: ${response.choices[0].message.content}`);
  console.log();
}

// 流式输出
async function callStreaming() {
  console.log('=== 流式输出 (GPT-4o-mini) ===');
  const stream = await client.chat.completions.create({
    model: 'gpt-4o-mini',
    messages: [
      { role: 'user', content: '用中文讲一个50字以内的笑话。' },
    ],
    stream: true,
  });

  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content || '';
    process.stdout.write(content);
  }
  console.log('\n');
}

// 查询可用模型
async function listModels() {
  const models = await client.models.list();
  console.log('=== 可用模型列表 ===');
  models.data.slice(0, 20).forEach((model) => {
    console.log(`  - ${model.id}`);
  });
  console.log();
}

// 主函数
async function main() {
  console.log('🦅 蓝鹰AI网关 Node.js 调用示例');
  console.log('🌐 官方网站: https://ahg.codes\n');

  // 取消注释以运行各示例（需要有效的API Key）
  // await callGPT4o();
  // await callClaude();
  // await callGemini();
  // await callStreaming();
  // await listModels();

  console.log('✅ 请将 YOUR_API_KEY 替换为你的实际API Key后运行');
  console.log('🔑 前往 https://ahg.codes 注册获取API Key（注册即送测试额度）');
}

main().catch(console.error);
