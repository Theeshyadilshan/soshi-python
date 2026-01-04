# Use official slim Python image
FROM python:3.11-slim

# Install uv (from Astral SH image)
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set working directory
WORKDIR /app

# Install build dependencies first
COPY pyproject.toml uv.lock ./

# Upgrade pip and install project in editable mode
RUN pip install --upgrade pip setuptools wheel \
    && pip install -e .

# Copy the rest of the application code
COPY . .

# Expose the port your app will run on
EXPOSE 8000

# FastAPI run command (uses uv for faster startup)
CMD ["fastapi", "run", "main.py", "--port", "8000", "--host", "0.0.0.0"]
