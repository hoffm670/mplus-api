# DEPRECATED: mplus-api now runs via GitHub Actions (.github/workflows/daily_snapshot.yml).
# This Dockerfile is kept for historical reference only and is no longer actively deployed.
# Note: If revived, mount firebase-admin-key.json at runtime or use ADC rather than COPYing it into the image.

### Builder ###
FROM python:3.13-alpine3.24 AS builder

RUN apk add binutils

COPY requirements-frozen.txt requirements-frozen.txt
RUN pip3 install -r requirements-frozen.txt

COPY app /app

RUN pyinstaller --onefile /app/main.py


### Executor ###
FROM alpine:3.24

LABEL deprecated="true" \
      description="Deprecated: mplus-api now runs via GitHub Actions (.github/workflows/daily_snapshot.yml)."

ARG WORKDIR="/mplus-api"
WORKDIR $WORKDIR
COPY --from=builder /dist/main ${WORKDIR}
COPY log_conf.yaml firebase-admin-key.json ${WORKDIR}

ENV ENVIRONMENT='PROD'

ENTRYPOINT ["./main"]