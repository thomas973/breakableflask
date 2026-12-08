FROM python:3.11-alpine

RUN apk update && apk upgrade --no-cache

RUN adduser -D appuser

WORKDIR /app

COPY requirements-build.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir setuptools==84.2.1 wheel==0.48.0 && \
    pip install --no-cache-dir -r requirements-build.txt

COPY . .

RUN chown -R appuser:appuser /app

USER appuser

EXPOSE 4000

CMD ["python", "main.py"]
