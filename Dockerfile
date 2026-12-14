FROM python:3.12-slim
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*
RUN useradd --system --uid 10001 --no-create-home robot
WORKDIR /app
COPY robot-status/robot_status.py .
USER 10001
EXPOSE 8080
CMD ["python3", "robot_status.py"]
