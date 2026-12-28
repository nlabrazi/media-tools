# syntax=docker/dockerfile:1
ARG NODE_IMAGE=node:26-bookworm-slim

FROM ${NODE_IMAGE} AS runtime-base
WORKDIR /app

RUN apt-get update -qq \
  && apt-get install -y --no-install-recommends ca-certificates ffmpeg python3 python3-venv \
  && rm -rf /var/lib/apt/lists/* \
  && python3 -m venv /opt/yt-dlp \
  && /opt/yt-dlp/bin/pip install --no-cache-dir yt-dlp \
  && ln -s /opt/yt-dlp/bin/yt-dlp /usr/local/bin/yt-dlp \
  && chown node:node /app

FROM runtime-base AS base
USER node

COPY --chown=node:node package*.json .npmrc ./
RUN --mount=type=secret,id=npmrc,target=/home/node/.npmrc,uid=1000,gid=1000,mode=0400,required=true npm ci

COPY --chown=node:node . .

FROM base AS dev
ENV CHOKIDAR_USEPOLLING=true
ENV NODE_ENV=development
ENV NUXT_HOST=0.0.0.0
ENV NUXT_PORT=3000
ENV WATCHPACK_POLLING=true

RUN mkdir -p /app/.nuxt /app/node_modules/.cache /app/node_modules/.vite

EXPOSE 3000

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]

FROM base AS build
ENV NODE_ENV=production
RUN npm run build

FROM runtime-base AS prod
COPY --from=build --chown=node:node /app/.output ./.output
COPY --from=build --chown=node:node /app/package*.json ./

ENV NUXT_HOST=0.0.0.0
ENV NUXT_PORT=3000
ENV NODE_ENV=production

USER node

EXPOSE 3000

CMD ["node", ".output/server/index.mjs"]
