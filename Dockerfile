FROM python:3.9-slim

WORKDIR /app

COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

EXPOSE 5000

# Run as non-root user for better security
USER 1000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]