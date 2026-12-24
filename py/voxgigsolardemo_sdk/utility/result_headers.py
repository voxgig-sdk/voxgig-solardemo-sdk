# VoxgigSolardemo SDK utility: result_headers

from __future__ import annotations
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from voxgigsolardemo_sdk.core.context import VoxgigSolardemoContext
    from voxgigsolardemo_sdk.core.result import VoxgigSolardemoResult


def result_headers_util(ctx: VoxgigSolardemoContext) -> VoxgigSolardemoResult | None:
    response = ctx.response
    result = ctx.result

    if result is not None:
        if response is not None and response.headers is not None:
            if isinstance(response.headers, dict):
                result.headers = response.headers
            else:
                result.headers = {}
        else:
            result.headers = {}

    return result
