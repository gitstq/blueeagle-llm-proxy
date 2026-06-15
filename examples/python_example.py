"""
蓝鹰AI网关 (BlueEagle AI Gateway) - Python 调用示例
官方网站: https://ahg.codes
"""

from openai import OpenAI


def call_gpt4o():
    """调用 GPT-4o 模型"""
    client = OpenAI(
        api_key="YOUR_API_KEY",  # 替换为你的API Key
        base_url="https://ahg.codes/v1"
    )

    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "你是一个有帮助的AI助手。"},
            {"role": "user", "content": "请用中文介绍一下蓝鹰AI网关的优势。"}
        ],
        max_tokens=1024,
        temperature=0.7
    )

    print("=== GPT-4o 回复 ===")
    print(f"模型: {response.model}")
    print(f"内容: {response.choices[0].message.content}")
    print(f"Token用量: 输入={response.usage.prompt_tokens}, 输出={response.usage.completion_tokens}")
    print()


def call_claude():
    """调用 Claude 模型"""
    client = OpenAI(
        api_key="YOUR_API_KEY",
        base_url="https://ahg.codes/v1"
    )

    response = client.chat.completions.create(
        model="claude-4-sonnet",
        messages=[
            {"role": "user", "content": "Write a haiku about artificial intelligence."}
        ],
        max_tokens=256
    )

    print("=== Claude 4 Sonnet 回复 ===")
    print(f"内容: {response.choices[0].message.content}")
    print()


def call_gemini():
    """调用 Gemini 模型"""
    client = OpenAI(
        api_key="YOUR_API_KEY",
        base_url="https://ahg.codes/v1"
    )

    response = client.chat.completions.create(
        model="gemini-2.5-pro",
        messages=[
            {"role": "user", "content": "Explain the concept of neural networks in 3 sentences."}
        ],
        max_tokens=512
    )

    print("=== Gemini 2.5 Pro 回复 ===")
    print(f"内容: {response.choices[0].message.content}")
    print()


def call_streaming():
    """流式输出示例"""
    client = OpenAI(
        api_key="YOUR_API_KEY",
        base_url="https://ahg.codes/v1"
    )

    print("=== 流式输出 (GPT-4o-mini) ===")
    stream = client.chat.completions.create(
        model="gpt-4o-mini",
        messages=[
            {"role": "user", "content": "用中文写一个100字以内的短故事。"}
        ],
        stream=True
    )

    for chunk in stream:
        if chunk.choices[0].delta.content:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print("\n")


def list_models():
    """查询可用模型列表"""
    client = OpenAI(
        api_key="YOUR_API_KEY",
        base_url="https://ahg.codes/v1"
    )

    models = client.models.list()
    print("=== 可用模型列表 ===")
    for model in models.data[:20]:  # 只显示前20个
        print(f"  - {model.id}")
    print()


if __name__ == "__main__":
    print("🦅 蓝鹰AI网关 Python 调用示例")
    print("🌐 官方网站: https://ahg.codes\n")

    # 取消注释以运行各示例（需要有效的API Key）
    # call_gpt4o()
    # call_claude()
    # call_gemini()
    # call_streaming()
    # list_models()

    print("✅ 请将 YOUR_API_KEY 替换为你的实际API Key后运行")
    print("🔑 前往 https://ahg.codes 注册获取API Key（注册即送测试额度）")
