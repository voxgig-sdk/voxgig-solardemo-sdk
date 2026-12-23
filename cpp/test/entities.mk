# Generated beside the test/entities_<k>_test.cpp programs: the entity and
# direct tests they include, read by the Makefile through
# `-include test/entities.mk`, which builds those tests in their groups
# rather than as programs of their own. Do not hand-edit - regenerate.

ENTITY_GROUP_SRCS := test/entities_1_test.cpp
GROUPED_TEST_SRCS := \
  test/moon_entity_test.cpp \
  test/moon_direct_test.cpp \
  test/planet_entity_test.cpp \
  test/planet_direct_test.cpp
