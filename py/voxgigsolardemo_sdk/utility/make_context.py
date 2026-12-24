# VoxgigSolardemo SDK utility: make_context

from __future__ import annotations
from typing import Any

from voxgigsolardemo_sdk.core.context import VoxgigSolardemoContext


def make_context_util(ctxmap: dict[str, Any] | None,
                      basectx: VoxgigSolardemoContext | None) -> VoxgigSolardemoContext:
    return VoxgigSolardemoContext(ctxmap, basectx)
