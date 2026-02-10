FROM golang:1.25.7-alpine
LABEL member1="fcharles" \
        member2="mkangeth"\
        member3="ksilas"\
        project="ascii-art-web-dockerize"

WORKDIR /app

# Copy go.mod first for caching
COPY go.mod ./

# Copy all source code
COPY . .

# Build binary
RUN go build -o app ./main.go

# Expose port
EXPOSE 8080

# Run app
CMD ["./app"]
