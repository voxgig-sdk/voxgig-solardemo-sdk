// prepare_auth utility - WHERE THE CREDENTIAL GOES.
//
// GENERATED, not templated: header, query or cookie, and under what name,
// is a fact about THIS API, and tm/ can only hold one answer.
//
// Do not hand-edit: change the model's security scheme (or
// main.kit.config.auth) and regenerate.

#include "prepare_auth.hpp"

#include <string>

#include "option.hpp"
#include "../core/sdk.hpp"

namespace sdk {
namespace util {

// This SDK is configured with authentication off, so there is no credential
// to place.
// The function stays in the pipeline because makeSpec calls it
// unconditionally and uses the Spec it returns.
SpecPtr prepareAuth(CtxPtr ctx) {
  SpecPtr spec = ctx->spec;
  if (!spec) throw ctx->makeError("auth_no_spec", "Expected context spec property to be defined.");

  return spec;
}

}  // namespace util
}  // namespace sdk
