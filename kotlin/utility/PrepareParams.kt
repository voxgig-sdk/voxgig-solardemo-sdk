package voxgig.voxgigsolardemosdk.utility

import voxgig.voxgigsolardemosdk.core.Context
import voxgig.voxgigsolardemosdk.core.ParamDef

fun prepareParams(ctx: Context): MutableMap<String, Any?> {
  val utility = ctx.utility!!

  val out = linkedMapOf<String, Any?>()
  for (pd in ParamDef.list(ctx.point)) {
    val v = utility.param(ctx, pd)
    val name = pd.name
    if (v != null && !name.isNullOrEmpty()) {
      out[name] = v
    }
  }

  return out
}
