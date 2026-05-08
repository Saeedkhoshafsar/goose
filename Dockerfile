FROM golang:1.22-alpine AS builder
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
ARG TARGETOS
ARG TARGETARCH
ARG VERSION=dev
RUN CGO_ENABLED=0 GOOS=${TARGETOS:-linux} GOARCH=${TARGETARCH:-amd64} \
    go build -trimpath -ldflags "-s -w -X main.version=${VERSION}" \
    -o /out/goose-server ./cmd/server

FROM alpine:3.19
WORKDIR /app
COPY --from=builder /out/goose-server /app/goose-server
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
ARG SERVER_PORT=2083
EXPOSE ${SERVER_PORT}
ENTRYPOINT ["/app/entrypoint.sh"]
