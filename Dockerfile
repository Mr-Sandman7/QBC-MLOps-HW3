FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --target=/install -r requirements.txt
COPY src/ src/
COPY pyproject.toml .
# Install package physically into /install
RUN pip install --no-cache-dir --target=/install .

FROM python:3.11-slim
WORKDIR /app
COPY --from=builder /install /usr/local/lib/python3.11/site-packages
EXPOSE 8000
CMD ["python", "-m", "uvicorn", "airbnb_serving.app:app", "--host", "0.0.0.0", "--port", "8000"]
