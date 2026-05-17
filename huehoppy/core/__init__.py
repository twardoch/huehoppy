"""Core components for huehoppy color transfer framework."""

from .base import AlgorithmMetadata, ColorTransferAlgorithm
from .manager import HueHoppyManager
from .pipeline import Pipeline

__all__ = [
    "AlgorithmMetadata",
    "ColorTransferAlgorithm",
    "HueHoppyManager",
    "Pipeline",
]
