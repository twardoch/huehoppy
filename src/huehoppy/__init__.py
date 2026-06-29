# this_file: src/huehoppy/__init__.py
"""
huehoppy: Advanced Color Transfer Tool

A unified and extensible color transfer library that consolidates the best features
of existing color transfer libraries while offering enhanced modularity, consistent API,
and sophisticated processing pipelines.
"""

from importlib.metadata import PackageNotFoundError, version

try:
    __version__ = version("huehoppy")
except PackageNotFoundError:
    __version__ = "unknown"

__author__ = "Terragon Labs"
__email__ = "contact@terragonlabs.com"
__license__ = "MIT"

# Public API
from .cli import main as cli_main
from .core import ColorTransferAlgorithm, HueHoppyManager, Pipeline

__all__ = [
    "ColorTransferAlgorithm",
    "HueHoppyManager",
    "Pipeline",
    "__version__",
    "cli_main",
]
