FROM golang:1.25.7-alpine AS builder

WORKDIR /app

# Copy go.mod first for caching
COPY go.mod ./
RUN go mod download

# Copy all source code
COPY . .

CMD ["go", "run", "main.go"]
