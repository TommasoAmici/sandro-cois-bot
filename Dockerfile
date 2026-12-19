FROM oven/bun:1.5.0 AS build

WORKDIR /opt/sandro-cois-bot/

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --ignore-scripts

COPY . ./
RUN bun compile src/index.ts \
  --outfile /opt/sandro-cois-bot/dist/sandro-cois-bot \
  --asset src/database/migrations

FROM debian:trixie-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/sandro-cois-bot/

COPY --from=build /opt/sandro-cois-bot/dist/sandro-cois-bot /usr/local/bin/sandro-cois-bot

CMD ["sandro-cois-bot"]
