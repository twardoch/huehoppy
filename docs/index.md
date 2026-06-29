---
layout: home
title: huehoppy
---

# huehoppy

Transfer the color palette from one image to another.

## Install

```bash
pip install huehoppy
```

## Quick start

```bash
huehoppy transfer source.jpg reference.jpg output.jpg
huehoppy transfer source.jpg reference.jpg output.jpg --algorithm reinhard
huehoppy list-algorithms
```

## Python API

```python
from huehoppy import HueHoppyManager
import numpy as np
from PIL import Image

manager = HueHoppyManager()
source = np.array(Image.open("source.jpg"))
reference = np.array(Image.open("reference.jpg"))
result = manager.transfer(source, reference, algorithm="reinhard")
Image.fromarray(result).save("output.jpg")
```

## Architecture

- `core/base.py` — abstract `ColorTransferAlgorithm` base class
- `core/manager.py` — algorithm registry and discovery
- `core/pipeline.py` — chains multiple algorithm steps sequentially
- `algorithms/reinhard/` — Reinhard 2001 Lab-space statistics transfer
- `cli.py` — Click-based CLI

## License

MIT © Terragon Labs
