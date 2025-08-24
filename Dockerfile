FROM python:3.11-slim as builder

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

WORKDIR /app

# Copy project files and install
COPY pyproject.toml uv.lock ./
COPY . .
RUN uv sync --frozen

FROM python:3.11-slim

# Copy uv from the builder stage
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

WORKDIR /app

# Copy the installed environment from builder
COPY --from=builder /app/.venv /app/.venv

# Copy source code
COPY --from=builder /app .

# Make sure we use the venv
ENV PATH="/app/.venv/bin:$PATH"

# Keep container alive without running weather.py automatically
CMD ["sleep", "infinity"]
