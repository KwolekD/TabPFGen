# CPU image by default. TabPFN/torch also run on GPU when the container is
# started with `--gpus all` (see `make jupyter-gpu`).
FROM python:3.11-slim

# System deps: libgomp for xgboost/torch, git in case a dep builds from source.
RUN apt-get update && apt-get install -y --no-install-recommends \
        libgomp1 \
        git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

# Install Python deps first so the layer is cached across notebook edits.
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Cache dir for TabPFN weights (downloaded on first use, then offline).
ENV HF_HOME=/workspace/.cache/huggingface

COPY . .

EXPOSE 8888

# Token-less JupyterLab bound to all interfaces so it is reachable from the host.
# disable_check_xsrf + allow_origin let external clients (e.g. the VS Code
# Jupyter extension) start kernels via the REST API. Safe here because the
# server is only ever published to localhost. Drop these two flags if you plan
# to expose the port beyond your machine.
CMD ["jupyter", "lab", \
     "--ip=0.0.0.0", \
     "--port=8888", \
     "--no-browser", \
     "--allow-root", \
     "--ServerApp.token=", \
     "--ServerApp.password=", \
     "--ServerApp.disable_check_xsrf=True", \
     "--ServerApp.allow_origin=*", \
     "--ServerApp.root_dir=/workspace"]
