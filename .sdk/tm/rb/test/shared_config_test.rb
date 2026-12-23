# VoxgigSolardemo SDK: the shared config after every test.

require "minitest/autorun"
require_relative "../VoxgigSolardemo_sdk"

# Every client reads one config, so a test that wrote into it changed what
# each client after it read.
Minitest.after_run do
  unless VoxgigSolardemoConfig.shared_config == VoxgigSolardemoConfig.make_config
    abort("FAIL: a test changed the config every client shares")
  end
end
