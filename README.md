# Container Security Training Frontend App 

App to list mysql users in a web front end. Used in trainings

## build
See build.sh

## run
In order to work there needs be also a MariaDB Image running

```bash
docker run --name mariadb -d -e MARIADB_ROOT_PASSWORD=my-secret-pw mariadb
export ip=$(docker inspect mariadb -f '{{ range.NetworkSettings.Networks }}{{ .IPAddress }}{{ end }}')
docker run -d --name frontend -e servername=$ip -e username=root -p 5000:5000 -e password=my-secret-pw quay.io/songlaa/container-lab-frontend
curl localhost:5000
docker stop frontend
docker rm frontend
docker stop mariadb
docker rm mariadb
```

in its own network (rootless mode)

```bash
docker network create rootless-net
docker run --name mariadb -d -e MARIADB_ROOT_PASSWORD=my-secret-pw --network rootless-net mariadb
docker run -d --name frontend -e servername=mariadb -e username=root -p 5000:5000 --network rootless-net -e password=my-secret-pw quay.io/songlaa/container-lab-frontend
curl localhost:5000
docker stop frontend
docker rm frontend
docker stop mariadb
docker rm mariadb
docker network rm rootless-net
````