// prepare_auth utility - WHERE THE CREDENTIAL GOES.
//
// GENERATED, not templated: header, query or cookie, and under what name,
// is a fact about THIS API, and tm/ can only hold one answer.
//
// Do not hand-edit: change the model's security scheme (or
// main.kit.config.auth) and regenerate.

#pragma once

#include "../core/types.hpp"

namespace sdk {
namespace util {

SpecPtr prepareAuth(CtxPtr ctx);

}  // namespace util
}  // namespace sdk
