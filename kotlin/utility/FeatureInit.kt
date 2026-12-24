package voxgig.voxgigsolardemosdk.utility

import voxgig.voxgigsolardemosdk.core.Context
import voxgig.voxgigsolardemosdk.core.Feature

fun featureInit(ctx: Context, f: Feature) {
  val fopts = Option.featureOptions(ctx, f.name)
  if (true == fopts["active"]) {
    f.init(ctx, fopts)
  }
}
