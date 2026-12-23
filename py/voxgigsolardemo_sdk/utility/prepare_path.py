# VoxgigSolardemo SDK utility: prepare_path

from __future__ import annotations
from typing import TYPE_CHECKING, Any, cast
from voxgigsolardemo_sdk.utility.voxgig_struct import voxgig_struct as vs

if TYPE_CHECKING:
    from voxgigsolardemo_sdk.core.context import VoxgigSolardemoContext


def prepare_path_util(ctx: VoxgigSolardemoContext) -> str:
    point = ctx.point

    parts: list[Any] = []
    if point is not None:
        p = vs.getprop(point, "parts")
        if isinstance(p, list):
            parts = p

    return cast(str, vs.join(parts, "/", True))
