package voxgig.voxgigsolardemosdk.utility

import voxgig.voxgigsolardemosdk.core.Context

fun makeContext(ctxmap: MutableMap<String, Any?>?, basectx: Context?): Context {
  return Context(ctxmap, basectx)
}
