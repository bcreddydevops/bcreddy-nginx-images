# bcreddy-nginx-images

# Build Docker Images

```
docker build \
  -f Dockerfile \
  -t bcreddy-nginx-stable:v1 \
  ./stable

docker build \
  -f Dockerfile \
  -t bcreddy-nginx-blue:v1 \
  ./blue

docker build \
  -f Dockerfile \
  -t bcreddy-nginx-green:v1 \
  ./green

```
docker images

# Test Images Locally

```
docker run -d \
  --name nginx-stable \
  -p 8081:80 \
  bcreddy-nginx-stable:v1

docker run -d \
  --name nginx-blue \
  -p 8082:80 \
  bcreddy-nginx-blue:v1

docker run -d \
  --name nginx-green \
  -p 8083:80 \
  bcreddy-nginx-green:v1
```
## Push the images to GitHub Container Registry ##

ghcr.io/GITHUB_USERNAME/bcreddy-nginx-stable:v1
ghcr.io/GITHUB_USERNAME/bcreddy-nginx-blue:v1
ghcr.io/GITHUB_USERNAME/bcreddy-nginx-green:v1

```
docker tag bcreddy-nginx-stable:v1 \
  ghcr.io/GITHUB_USERNAME/bcreddy-nginx-stable:v1

docker tag bcreddy-nginx-blue:v1 \
  ghcr.io/GITHUB_USERNAME/bcreddy-nginx-blue:v1

docker tag bcreddy-nginx-green:v1 \
  ghcr.io/GITHUB_USERNAME/bcreddy-nginx-green:v1
```
```
docker push ghcr.io/GITHUB_USERNAME/bcreddy-nginx-stable:v1

docker push ghcr.io/GITHUB_USERNAME/bcreddy-nginx-blue:v1

docker push ghcr.io/GITHUB_USERNAME/bcreddy-nginx-green:v1
```

```
docker tag bcreddy-nginx-stable:v1 \
ghcr.io/bcreddydevops/bcreddy-nginx-stable:v1
docker tag bcreddy-nginx-blue:v1 \
ghcr.io/bcreddydevops/bcreddy-nginx-blue:v1
docker tag bcreddy-nginx-green:v1 \
ghcr.io/bcreddydevops/bcreddy-nginx-green:v1
```
docker images | grep ghcr.io

docker push ghcr.io/bcreddydevops/bcreddy-nginx-stable:v1
docker pull ghcr.io/bcreddydevops/bcreddy-nginx-blue:v1
docker images | grep ghcr.io
