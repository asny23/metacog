FROM node:26.12.1-slim AS builder

WORKDIR /app
COPY package*.json .
RUN npm ci


FROM gcr.io/distroless/nodejs26-debian13:nonroot@sha256:96455baef11b178fc135b32206e3922c515dbed2400676c94f907f8f84e6abf6

WORKDIR /app
EXPOSE 3000
COPY --from=builder --chown=nonroot:nonroot /app /app
COPY --chown=nonroot:nonroot server.js .

CMD ["server.js"]
