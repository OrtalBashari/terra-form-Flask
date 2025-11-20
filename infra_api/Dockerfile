FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .
COPY static /app/static

ENV AWS_REGION=us-east-1

EXPOSE 80

CMD ["python", "app.py"]
