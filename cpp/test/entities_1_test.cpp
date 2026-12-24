// Generated: 4 entity and direct tests as one program, so the
// SDK's headers are compiled once for all of them. Each test still builds
// alone as test/<name>.out, where SDK_TEST_GROUPED is not defined.

#define SDK_TEST_GROUPED

#include "moon_entity_test.cpp"
#include "moon_direct_test.cpp"
#include "planet_entity_test.cpp"
#include "planet_direct_test.cpp"

int main() {
  int failed = 0;
  failed |= sdktest::grouped(moon_entity_test::suite);
  failed |= sdktest::grouped(moon_direct_test::suite);
  failed |= sdktest::grouped(planet_entity_test::suite);
  failed |= sdktest::grouped(planet_direct_test::suite);
  return failed;
}
