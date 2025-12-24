FROM python:3.11-slim

# Biar log langsung muncul dan pip lebih rapi
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install dependencies dulu biar layer cache kepake
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy source
COPY app ./app

# Expose port (Azure App Service biasanya akan route ke PORT env, tapi ini tetap useful)
EXPOSE 8000

# Gunicorn (prod) + uvicorn worker, bind ke PORT env kalau ada
CMD ["sh", "-c", "gunicorn -k uvicorn.workers.UvicornWorker -w 2 -b 0.0.0.0:${PORT:-8000} app.main:app"]
