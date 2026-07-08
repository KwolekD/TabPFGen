# Local TabPFN model checkpoints

Put the model weights (`.ckpt`) here. The notebook checks this folder first:

1. If a checkpoint for the selected `MODEL_VERSION` is present → it is used
   **offline, with no API token** (works for any version).
2. Else, if `TABPFN_TOKEN` is set → the notebook lets tabpfn download it.
3. Else → the notebook stops with a clear error.

## Download (v2 = default, one file, ~29 MB)

I downloaded the model from this site https://huggingface.co/Prior-Labs

## Other versions

Set `MODEL_VERSION` in the notebook and drop the matching file here.

| MODEL_VERSION | checkpoint file | HF repo |
|---|---|---|
| `v2`   | `tabpfn-v2-classifier-finetuned-zk73skhh.ckpt` | `Prior-Labs/TabPFN-v2-clf` |
| `v2.5` | `tabpfn-v2.5-classifier-v2.5_default.ckpt`     | `Prior-Labs/tabpfn_2_5` |
| `v2.6` | `tabpfn-v2.6-classifier-v2.6_default.ckpt`     | `Prior-Labs/tabpfn_2_6` |
| `v3`   | `tabpfn-v3-classifier-v3_default.ckpt`         | `Prior-Labs/tabpfn_3` |
