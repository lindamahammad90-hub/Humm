# Railway builds from the repository root; the app lives in lofi-platform/.
FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends nodejs npm git ca-certificates
WORKDIR /srv
COPY lofi-platform/ .
RUN pip install --no-cache-dir -r backend/requirements.txt
CMD ["python3", "start.py"]
