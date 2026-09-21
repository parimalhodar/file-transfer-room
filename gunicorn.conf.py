# Gunicorn loads this file automatically when it sits in the working directory,
# so it applies even though Render's start command is a bare `gunicorn app:app`.
# (bind is left alone: gunicorn already defaults to 0.0.0.0:$PORT, which Render sets.)

# 🟢 Socket.IO needs an async worker. On the default sync worker every
# long-polling client holds the worker for ~25s and blocks everyone else.
worker_class = "eventlet"

# 🟢 Must stay 1: room_store is an in-memory dict, so a second worker would
# keep its own rooms and codes would appear to vanish at random.
workers = 1
