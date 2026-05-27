# aisdk.slm

Local small language model (SLM) inference backend for the
[aisdk](https://github.com/YuLab-SMU/aisdk) ecosystem.

Provides a self-contained engine for running quantized **GGUF** models and
**ONNX**/**torch** models on local hardware, plus model discovery and weight
downloading. Usable on its own; integrates with `aisdk` when present.

## Installation

```r
# install.packages("remotes")
remotes::install_github("YuLab-SMU/aisdk.slm")
```

`torch` and `onnx` are optional (`Suggests`); install them only for the
backends you intend to use.

## Usage

```r
library(aisdk.slm)

# Discover local model files
list_local_models()

# Construct an engine
engine <- slm_engine("path/to/model.gguf", backend = "gguf")

# Download weights
download_model("repo/id", "model.gguf")
```
