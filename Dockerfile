FROM ubuntu:99.04  # INVALID: version doesn't exist

RUN apt-get update && apt-get install -y \
    python3 \
    nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN pip install -r requirements.txt  # INVALID: file doesn't exist

ENV DATABASE_URL=postgres://user:password@localhost/db  # INVALID: hardcoded credentials
ENV SECRET_KEY=super-secret-key-123  # INVALID: hardcoded secret
ENV DEBUG=true  # INVALID: debug in production

EXPOSE 80 443 8080 9000 3000  # INVALID: too many ports exposed

USER root  # INVALID: running as root

CMD ["python", "app.py", "--debug"]  # INVALID: debug flag in production

HEALTHCHECK NONE  # INVALID: no health check
