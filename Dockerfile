FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    ttyd \
    bash \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 7681

CMD sh -c 'ttyd -p "${PORT:-7681}" -c "${AUTH_USER:-admin}:${AUTH_PASS:-123456}" -W bash'
