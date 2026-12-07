"""Locate the implementation modules (core.py, forward.py, comparators.py).

The implementation lives in three top-level modules at the repository root, because the published
experiment scripts (experiment.py, extra.py, verify.py, ...) import them as ``import core`` etc.
After ``pip install`` (regular or editable) they are importable as top-level modules and sit next to
this package. When the package is used straight from a source checkout without installation, the
repository root (the parent of this package directory) is added to ``sys.path`` once.
"""
import os
import sys

_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def ensure_root_on_path():
    if os.path.exists(os.path.join(_ROOT, "core.py")) and _ROOT not in sys.path:
        sys.path.insert(0, _ROOT)
