# syntax=docker/dockerfile:1
FROM node:26-alpine AS build

WORKDIR /app

COPY package*.json .npmrc ./
RUN --mount=type=secret,id=npmrc,target=/root/.npmrc,required=true npm ci

COPY . .

RUN npm run build

FROM node:26-alpine

WORKDIR /app

RUN apk add --no-cache ca-certificates ffmpeg py3-pip python3 \
  && python3 -m venv /opt/yt-dlp \
  && /opt/yt-dlp/bin/pip install --no-cache-dir yt-dlp \
  && ln -s /opt/yt-dlp/bin/yt-dlp /usr/local/bin/yt-dlp

COPY --from=build --chown=node:node /app/.output ./.output
COPY --chown=node:node package*.json ./

ENV NUXT_HOST=0.0.0.0
ENV NUXT_PORT=3000
ENV NODE_ENV=production

USER node

EXPOSE 3000

CMD ["node", ".output/server/index.mjs"]
