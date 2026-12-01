FROM python:3.12-slim
WORKDIR /app
RUN useradd --uid 1000 appuser && mkdir /out && chown appuser:appuser /out
COPY logsum.py .
USER appuser
ENTRYPOINT ["python", "/app/logsum.py"]
