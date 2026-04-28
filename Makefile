.EXPORT_ALL_VARIABLES:

VERSION ?= $(shell date +"%Y%m%d")
MINIO_VERSION ?= RELEASE.2024-01-18T22-51-28Z
REGISTRY ?= us-docker.pkg.dev/hasura-ddn/ddn

.PHONY: build-env-loader
build-env-loader:
	docker build --platform=linux/amd64 \
		--build-arg MINIO_VERSION=$(MINIO_VERSION) \
		-t $(REGISTRY)/minio:$(MINIO_VERSION)-env-loader \
		-f Dockerfile_EnvLoader .

.PHONY: push-env-loader
push-env-loader:
	docker push $(REGISTRY)/minio:$(MINIO_VERSION)-env-loader

.PHONY: env-loader
env-loader: build-env-loader push-env-loader
