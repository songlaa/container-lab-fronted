# Images are built and signed by GitHub Actions (.github/workflows/release.yaml).
# To release a new version: git tag v1.1 && git push origin v1.1
# Local build for testing only:
docker build -t container-lab-frontend:dev .
