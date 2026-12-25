FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 DATA_DIR=/data
WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY *.py compass.png ./

RUN useradd --uid 10001 bot && install -d -o bot /data
USER bot
VOLUME /data

# discord.py shuts down cleanly (and saves games) on SIGINT, not SIGTERM
STOPSIGNAL SIGINT
CMD ["python", "bot.py"]
