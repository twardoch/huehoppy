# huehoppy

Transfer the color palette from one image to another. Give it a source photo and a reference image; get back the source recolored to match the reference's tones.

## What color transfer is

Color transfer moves the statistical color distribution of a reference image onto a source image. If your reference is a warm sunset and your source is a grey office photo, the output looks like that office bathed in golden light — same scene, different atmosphere.

It is useful for:

- Matching the color grade of photos taken under different lighting
- Generating varied training data for machine learning (same scene, many palettes)
- Applying a consistent look across a batch of images
- Creative grading without manual color work

## Install

```bash
pip install huehoppy
```

## Quick start

```bash
# Transfer colors from reference.jpg onto source.jpg
huehoppy transfer source.jpg reference.jpg output.jpg

# Use a specific algorithm
huehoppy transfer source.jpg reference.jpg output.jpg --algorithm reinhard

# List available algorithms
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

## Chaining algorithms

```python
from huehoppy.core.pipeline import Pipeline

pipeline = Pipeline()
pipeline.add_step("reinhard")           # first pass: overall palette
pipeline.add_step("reinhard", {"strength": 0.5})  # second pass: soften

result = pipeline.execute(source, reference)
```

## Algorithms

Each algorithm is a separate plugin. The base package includes Reinhard (2001), the classic lab-space statistics transfer. Additional algorithms can be added as plugins.

### Reinhard (2001)

The foundational algorithm. Converts both images to CIE Lab color space (a perceptual model where equal numeric distances correspond to equal perceived color differences), computes the mean and standard deviation of each channel, and shifts the source statistics to match the reference. Fast, deterministic, no ML required.

Lab color space separates luminance (L) from color (a = green-red axis, b = blue-yellow axis), which is why the transfer looks natural rather than just swapping RGB values wholesale.

## Architecture

- `core/base.py` — abstract `ColorTransferAlgorithm` base class. Every algorithm inherits from this and implements `transfer(source, reference) -> np.ndarray`.
- `core/manager.py` — discovers and loads algorithm plugins by name.
- `core/pipeline.py` — chains multiple algorithm steps sequentially.
- `algorithms/reinhard/` — Reinhard 2001 implementation.
- `cli.py` — Fire-based CLI wrapping the manager.

## License

MIT
