package voxgig.voxgigsolardemosdk.utility

import voxgig.voxgigsolardemosdk.core.Context
import voxgig.voxgigsolardemosdk.core.Helpers

fun resultHeaders(ctx: Context): voxgig.voxgigsolardemosdk.core.Result {
  val response = ctx.response
  val result = ctx.result

  if (result != null) {
    if (response != null && response.headers != null) {
      val hm = Helpers.toMapAny(response.headers)
      result.headers = hm ?: linkedMapOf()
    } else {
      result.headers = linkedMapOf()
    }
  }

  return result!!
}
