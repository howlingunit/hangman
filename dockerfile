FROM node:24-trixie-slim

RUN corepack enable pnpm

WORKDIR /app

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .

ENV PORT=8080

EXPOSE 8080

CMD [ "pnpm", "start" ]
