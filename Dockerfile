FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates binutils file && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 https://github.com/rizinorg/cutter /opt/cutter || true
COPY . /app
RUN if [ -f requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi
ENV PORT=8787
EXPOSE 8787
CMD ["sh", "-c", "python3 cloud_mcp_server.py --port ${PORT:-8787}"]
