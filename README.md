# TabPFGen - inference reproduction (TabPFN v2)

Minimal reproduction of the TabPFGen augmentation experiment
([arXiv:2406.05216](https://arxiv.org/abs/2406.05216), Table 1) on 4 OpenML-CC18
datasets, using a **local TabPFN v2** checkpoint. TabPFGen generates synthetic
training rows (TabPFN + SGLD); we add them to the training set and check whether a
downstream classifier improves on a held-out test set.

## Run (Docker + JupyterLab)

```bash
make build
make jupyter        # build image + start JupyterLab at http://localhost:8888
# make jupyter-gpu  # same, with an NVIDIA GPU
```

Then open `TabPFGen_inference.ipynb` and run top to bottom.

## Model weights

The notebook loads a checkpoint from `models/` - **no API token** for the ungated
v2 model. See [models/README.md](models/README.md) to download it (or set
`TABPFN_TOKEN` in `.env` to let tabpfn download it automatically).

## Layout

```
TabPFGen_inference.ipynb   experiment notebook
models/                    TabPFN checkpoints (.ckpt git-ignored)
Dockerfile, Makefile       containerized JupyterLab
requirements.txt           Python dependencies
.env.example               optional TABPFN_TOKEN
```

## Note

A 4-dataset subset run with a third-party TabPFN v2 re-implementation
(`sebhaan/tabpfgen`), so absolute AUC differs from the paper (mean over 18
datasets). We check the *direction* of the effect: augmentation helps XGBoost,
most on the harder datasets.
