# ascii-art-web-dockerize

A small Go web application that converts input text into ASCII art. The repository contains a lightweight web server, a set of built-in banner fonts, and templates to render results in the browser. The project is intended to be easy to run locally or inside a Docker container for simple deployment/testing.

### Dockerfile — brief explanation (what each step does and why it matters)
- `FROM golang:1.25.7-alpine` — uses the official Go image on Alpine Linux. Alpine keeps image size small and provides a build environment for Go.
- `WORKDIR /app` — sets the working directory inside the container so subsequent commands run in `/app`.
- `COPY go.mod ./` — copying `go.mod` first lets Docker cache module download steps when your dependency list doesn't change. This makes repeated builds much faster.
- `COPY . .` — copies the rest of the project into the container. This is necessary to compile the application and include embedded assets.
- `RUN go build -o app ./main.go` — compiles the Go application into a single `app` binary. By building inside the image you ensure the binary is compatible with the runtime environment.
- `EXPOSE 8080` — documents that the app listens on port 8080. This does not publish the port by itself; use `-p` when running the container.
- `CMD ["./app"]` — the default command the container runs: start the compiled server.

## Run with Docker

Build and run using the provided scripts or the docker CLI. Each action below shows the helper script (if included) and the equivalent docker CLI command. Use the sudo-prefixed command if your Docker requires root privileges or your user is not in the docker group.

Using the provided scripts (preferred convenience)
- Build image:
```sh
./build.sh
# if Docker requires root:
sudo ./build.sh
```
- Run container (detached, map port 8080):
```sh
./run.sh
# or with sudo:
sudo ./run.sh
```
- Stop:
```sh
./stop.sh
# or with sudo:
sudo ./stop.sh
```
- Remove image & container:
```sh
./remove.sh
# or with sudo:
sudo ./remove.sh
```
- Full cleanup (script) — removes image, container and dangling resources:
```sh
./garbage-collect.sh ascii-art-web
# or with sudo:
sudo ./garbage-collect.sh ascii-art-web
```

Direct docker CLI (no scripts) — exact commands
- Build the image:
```sh
docker build -t ascii-art-web .
# if Docker requires root:
sudo docker build -t ascii-art-web .
```
- Run the container (detached, map port 8080 -> 8080):
```sh
docker run -d --name ascii-art-web -p 8080:8080 ascii-art-web
# with sudo:
sudo docker run -d --name ascii-art-web -p 8080:8080 ascii-art-web
```
- Stop the running container:
```sh
docker stop ascii-art-web
# with sudo:
sudo docker stop ascii-art-web
```
- Remove the stopped container:
```sh
docker rm ascii-art-web
# with sudo:
sudo docker rm ascii-art-web
```
- Remove the image:
```sh
docker rmi ascii-art-web
# with sudo:
sudo docker rmi ascii-art-web
```
- Force remove container and image in one command:
```sh
docker rm -f ascii-art-web && docker rmi -f ascii-art-web
# with sudo:
sudo docker rm -f ascii-art-web && sudo docker rmi -f ascii-art-web
```
- Full Docker system cleanup (remove all unused images, containers, volumes):
```sh
docker system prune -a --volumes -f
# with sudo:
sudo docker system prune -a --volumes -f
```

Additional resources
- To run locally for development: `go run ./main.go`.
- If you want an even smaller production image, consider using a multi-stage build that copies the compiled binary into a minimal `scratch` or `alpine` runtime image.

License / contributors
- Contributors: `fcharles`, `mkangeth`, `ksilas` (see `Dockerfile` LABELs).
