# TabPFGen — Docker workflow for running the inference notebook in JupyterLab.

IMAGE      ?= tabpfgen
TAG        ?= latest
HOST_PORT  ?= 8888
CACHE_VOL  ?= tabpfgen-cache

# Mount the project so notebook edits/outputs persist on the host, and keep a
# named volume for TabPFN weights so they download only once.
RUN_FLAGS = --rm -it \
	-p $(HOST_PORT):8888 \
	-v "$(CURDIR)":/workspace \
	-v $(CACHE_VOL):/workspace/.cache

.DEFAULT_GOAL := help

.PHONY: help build jupyter jupyter-gpu shell clean

help: ## Show this help
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  %-14s %s\n", $$1, $$2}'

build: ## Build the Docker image
	docker build -t $(IMAGE):$(TAG) .

jupyter: build ## Run JupyterLab (CPU); open http://localhost:$(HOST_PORT)
	@echo ">> JupyterLab: http://localhost:$(HOST_PORT)  (no token)"
	docker run $(RUN_FLAGS) $(IMAGE):$(TAG)

jupyter-gpu: build ## Run JupyterLab with GPU (needs NVIDIA Container Toolkit)
	@echo ">> JupyterLab (GPU): http://localhost:$(HOST_PORT)  (no token)"
	docker run --gpus all $(RUN_FLAGS) $(IMAGE):$(TAG)

shell: build ## Open a bash shell inside the image
	docker run $(RUN_FLAGS) $(IMAGE):$(TAG) bash

clean: ## Remove the image and the weights cache volume
	-docker rmi $(IMAGE):$(TAG)
	-docker volume rm $(CACHE_VOL)
