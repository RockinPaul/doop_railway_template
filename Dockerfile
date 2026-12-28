# syntax=docker/dockerfile:1
FROM alpine:3.22 AS source
ARG DOOP_TAG=v0.20.0
ADD https://github.com/doop-design/doop.git#${DOOP_TAG} /upstream
COPY doop-railway.patch /doop-railway.patch
RUN apk add --no-cache patch \
  && cd /upstream \
  && patch -p1 < /doop-railway.patch

# Use the same build and runtime stages as Doop's upstream Dockerfile.
FROM oven/bun:1.4.5 AS build
WORKDIR /app
COPY --from=source /upstream/package.json /upstream/bun.lock ./
RUN bun install --frozen-lockfile
COPY --from=source /upstream .
RUN bun scripts/register-addons.mjs
RUN bun run build

FROM oven/bun:1.4.5 AS deps
WORKDIR /app
COPY --from=source /upstream/package.json /upstream/bun.lock ./
RUN bun install --frozen-lockfile --production

FROM node:26.15.1-slim
WORKDIR /app
RUN apt-get update \
  && apt-get install -y --no-install-recommends chromium \
    fonts-liberation fonts-dejavu-core fonts-noto-color-emoji ghostscript util-linux \
  && rm -rf /var/lib/apt/lists/*

ENV NODE_ENV=production \
    HOME=/home/node \
    AUTH_IP_HEADERS=x-real-ip \
    HOST=:: \
    CHROME_PATH=/usr/bin/chromium \
    CHROME_NO_SANDBOX=1 \
    DOOP_CUSTOM_PROVIDER_PRIVATE_HOSTS=false \
    PORT=4400

COPY --from=source /upstream/package.json ./
COPY --from=deps /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
COPY --from=build /app/server ./server
COPY --from=build /app/shared ./shared
COPY --from=source /upstream/generated ./generated
COPY --chmod=755 doop-entrypoint.sh /usr/local/bin/doop-entrypoint
EXPOSE 4400
ENTRYPOINT ["/usr/local/bin/doop-entrypoint"]
CMD ["node", "server/index.ts"]
