FROM python:3.12-slim

LABEL maintainer="Saeed Mohsin"
LABEL project="Docker Multi-Network Application"
LABEL component="Backend API"

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]