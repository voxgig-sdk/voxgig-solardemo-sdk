# VoxgigSolardemo SDK utility: prepare_auth

from __future__ import annotations
from typing import TYPE_CHECKING, Any

if TYPE_CHECKING:
    from voxgigsolardemo_sdk.core.context import VoxgigSolardemoContext
    from voxgigsolardemo_sdk.core.spec import VoxgigSolardemoSpec


# This SDK is configured with authentication off, so there is no credential
# to place. The function stays in the pipeline because make_spec calls it
# unconditionally.
def prepare_auth_util(ctx: VoxgigSolardemoContext) -> tuple[VoxgigSolardemoSpec | None, Any]:
    spec = ctx.spec
    if spec is None:
        return None, ctx.make_error("auth_no_spec",
            "Expected context spec property to be defined.")

    return spec, None
