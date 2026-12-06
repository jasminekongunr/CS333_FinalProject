FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY finalproject.py .
COPY templates/ templates/
COPY static/ static/

EXPOSE 5000

CMD ["python", "finalproject.py"]
