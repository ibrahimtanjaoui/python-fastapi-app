FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /code

COPY requirements.txt .
RUN python -m pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/
RUN adduser --uid 10001 --disabled-password --gecos "" appuser \
    && chgrp -R 0 /code \
    && chmod -R g+rX /code

USER 10001
EXPOSE 8000

CMD ["uvicorn", "app.mainn:app", "--host", "0.0.0.0", "--port", "8000"]
