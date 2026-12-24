// Generated crate root of the entity and direct tests: one test binary for
// every entity. A test's name starts with its file's module, so
// `cargo test <entity>_direct_test` runs one entity's direct tests.

#[path = "../common/mod.rs"]
mod common;

mod moon_entity_test;
mod moon_direct_test;
mod planet_entity_test;
mod planet_direct_test;
