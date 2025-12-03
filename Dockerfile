FROM python:3.12-slim-bookworm
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

WORKDIR /app

COPY pyproject.toml uv.lock ./

RUN uv pip install --system --frozen -r pyproject.toml

COPY src/ ./src

CMD ["python", "src/main.py"]