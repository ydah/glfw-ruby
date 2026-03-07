#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "example_runtime"

PLATFORM_CONSTANTS = {
  GLFW::GLFW_PLATFORM_WIN32 => :win32,
  GLFW::GLFW_PLATFORM_COCOA => :cocoa,
  GLFW::GLFW_PLATFORM_WAYLAND => :wayland,
  GLFW::GLFW_PLATFORM_X11 => :x11,
  GLFW::GLFW_PLATFORM_NULL => :null
}.freeze

GLFWExample.with_glfw do
  runtime_version = GLFW.version.join(".")

  GLFWExample.print_banner("07 GLFW 3.4 Features", [
    "Loaded GLFW runtime: #{runtime_version}",
    "Binding constants: #{GLFW::GLFW_VERSION_MAJOR}.#{GLFW::GLFW_VERSION_MINOR}.#{GLFW::GLFW_VERSION_REVISION}"
  ])

  unless GLFW.version_at_least?(3, 4)
    puts "This runtime does not export GLFW 3.4-only entry points."
    puts "Try the example again with a GLFW 3.4 shared library."
    next
  end

  puts "Current platform: #{GLFW.platform}"
  puts
  puts "platform_supported? matrix:"

  PLATFORM_CONSTANTS.each do |constant, name|
    puts "  #{name}: #{GLFW.platform_supported?(constant)}"
  end

  puts

  window = GLFW::Window.new(640, 240, "GLFW 3.4 Feature Check", visible: false)

  begin
    puts "High-level title: #{window.title.inspect}"
    puts "Low-level glfwGetWindowTitle: #{GLFW::API.glfwGetWindowTitle(window.handle).inspect}"
  ensure
    window.destroy
  end
end
