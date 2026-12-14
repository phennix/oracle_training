FROM python:3.12-slim

# Avoid interactive prompts and keep Python output unbuffered
ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1

# 1. Install minimal system dependencies + SSH server
RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-server \
    curl \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /var/run/sshd

# 2. Create a non-root user for SSH (user: dev / pass: dev)
RUN useradd -m -s /bin/bash dev && \
    echo "dev:dev" | chpasswd

# 3. Install slim Python AI stack (LangChain, LangGraph, LiteLLM Proxy)
RUN pip install --no-cache-dir \
    langchain \
    langgraph \
    langchain-openai \
    "litellm[proxy]" \
    python-dotenv

# 4. Configure default env vars so SSH sessions automatically see LiteLLM
RUN echo 'export OPENAI_API_BASE="http://localhost:4000/v1"' >> /home/dev/.bashrc && \
    echo 'export OPENAI_API_KEY="sk-local-dev"' >> /home/dev/.bashrc

# 5. Copy LiteLLM config and startup script
WORKDIR /workspace
COPY litellm_config.yaml /app/litellm_config.yaml
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh && chown -R dev:dev /workspace

# Expose SSH (22), LiteLLM Proxy (4000), and HTTP App port (8000)
EXPOSE 22 4000 8000

ENTRYPOINT ["/app/entrypoint.sh"]
