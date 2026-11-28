FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim

ENV PYTHONUNBUFFERED=1
ENV MALLOC_ARENA_MAX=2
ENV PATH="/app/.venv/bin:/root/.local/bin:$PATH"

WORKDIR /app
COPY . .

RUN command -v uv >/dev/null 2>&1 || (curl -LsSf https://astral.sh/uv/install.sh | sh)
RUN uv lock
RUN uv sync --locked
RUN chmod +x start.sh

CMD ["bash", "start.sh"]
