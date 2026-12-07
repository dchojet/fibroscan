"""Alias of the top-level ``forward`` module (kept at the repository root so that the existing
experiment scripts run unchanged). ``cwmwfe.forward is forward`` after import, so objects are shared."""
import sys as _sys

from cwmwfe._compat import ensure_root_on_path as _ensure

_ensure()
import forward as _impl  # noqa: E402

_sys.modules[__name__] = _impl
