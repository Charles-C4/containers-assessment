# Stage 1: Build
FROM golang:1.25-alpine AS builder 

RUN apk add --no-cache git ca-certificates
WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

# Build static binary
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -o backend-api ./cmd/api

# Stage 2: Runtime
FROM gcr.io/distroless/base-debian12

WORKDIR /app

# COPY THE BINARY
COPY --from=builder /app/backend-api .

# THE FIX: Copy the .env file so config.LoadConfig(".") can find it
COPY --from=builder /app/.env . 

USER nonroot:nonroot
EXPOSE 8080

# NOTE: Since this is Distroless, we usually remove the Docker-level 
# HEALTHCHECK and let Kubernetes handle it later (Phase 2).
# If you NEED it here, you must use a 'busybox' or 'alpine' runtime instead.

ENTRYPOINT ["/app/backend-api"]