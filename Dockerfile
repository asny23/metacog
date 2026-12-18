FROM node:26.15.1-slim AS builder

WORKDIR /app
COPY package*.json .
RUN npm ci


FROM gcr.io/distroless/nodejs26-debian13:nonroot@sha256:1999add58ac3e8267655ac284abb7a518edd4bc39c2d41fa77beb50844421661

WORKDIR /app
EXPOSE 3000
COPY --from=builder --chown=nonroot:nonroot /app /app
COPY --chown=nonroot:nonroot server.js .

CMD ["server.js"]
