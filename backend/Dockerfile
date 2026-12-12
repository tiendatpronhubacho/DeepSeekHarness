FROM node:24.22.3-bookworm-slim

ENV NODE_ENV=production
ENV PORT=10000
# Keep V8's old-generation heap below Render Free's 512 MiB limit.
ENV NODE_OPTIONS="--max-old-space-size=320 --max-semi-space-size=8"

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /app/entrypoint.sh
RUN chmod 755 /app/entrypoint.sh

EXPOSE 10000

CMD ["/app/entrypoint.sh"]
