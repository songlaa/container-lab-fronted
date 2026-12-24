# Container Security Training Frontend App 

App to list mysql users in a web front end. Used in trainings

## build

Images are built, signed (cosign keyless) and pushed to `ghcr.io/songlaa/container-lab-frontend` by
[GitHub Actions](.github/workflows/release.yaml) when a `v*` tag is pushed (semver, e.g. `v1.0.0` -> `:1.0` and `:1.0.0`).

The base image (`python:3.9-slim`) is outdated on purpose: the container training lets trainees update it
and run it as non-root.

Verify the signature:

```bash
cosign verify ghcr.io/songlaa/container-lab-frontend:1.0 \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-identity-regexp '^https://github.com/songlaa/container-lab-fronted/'
```

## run
In order to work there needs be also a MariaDB Image running

```bash
docker run --name mariadb -d -e MARIADB_ROOT_PASSWORD=my-secret-pw mariadb:12.3
export ip=$(docker inspect mariadb -f '{{ range.NetworkSettings.Networks }}{{ .IPAddress }}{{ end }}')
docker run -d --name frontend -e servername=$ip -e username=root -p 5000:5000 -e password=my-secret-pw ghcr.io/songlaa/container-lab-frontend:1.0
curl localhost:5000
docker stop frontend
docker rm frontend
docker stop mariadb
docker rm mariadb
```

in its own network (rootless mode)

```bash
docker network create rootless-net
docker run --name mariadb -d -e MARIADB_ROOT_PASSWORD=my-secret-pw --network rootless-net mariadb:12.3
docker run -d --name frontend -e servername=mariadb -e username=root -p 5000:5000 --network rootless-net -e password=my-secret-pw ghcr.io/songlaa/container-lab-frontend:1.0
curl localhost:5000
docker stop frontend
docker rm frontend
docker stop mariadb
docker rm mariadb
docker network rm rootless-net
```