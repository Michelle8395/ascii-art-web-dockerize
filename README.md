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

Notes
- The app listens on port 8080. If that port is in use, change the host mapping when running (for example `-p 9090:8080`).
- Use sudo if your user isn't in the docker group or Docker requires elevated privileges.
- Scripts wrap these commands for convenience — inspect them if you need to customize options (ports, names, etc.).
