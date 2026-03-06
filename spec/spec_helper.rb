# frozen_string_literal: true

require "glfw"

RSpec.configure do |config|
  config.example_status_persistence_file_path = ".rspec_status"
  config.disable_monkey_patching!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end

  config.define_derived_metadata(file_path: %r{/integration/}) do |metadata|
    metadata[:requires_display] = true
  end

  config.before(:suite) do
    GLFW.init
  end

  config.after(:suite) do
    GLFW.terminate
  end
end
