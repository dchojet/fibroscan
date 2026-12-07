"""Alias of the top-level ``core`` module (kept at the repository root so that the existing
experiment scripts run unchanged). ``cwmwfe.core is core`` after import, so objects are shared."""
import sys as _sys

from cwmwfe._compat import ensure_root_on_path as _ensure

_ensure()
import core as _impl  # noqa: E402

_sys.modules[__name__] = _impl
