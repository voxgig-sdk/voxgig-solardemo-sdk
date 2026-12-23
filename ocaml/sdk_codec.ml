(* VoxgigSolardemo SDK body codecs this model's points use; generated per model. *)

open Sdk_types

let codec () : codec = {
  cd_form = None;
  cd_multipart = None;
  cd_raw = None;
}

let multipart_boundary : (ctx -> string) option = None
