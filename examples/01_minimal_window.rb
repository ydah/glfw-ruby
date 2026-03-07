#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "example_runtime"

GLFWExample.with_window(title: "Minimal Window", width: 800, height: 600, visible: true) do |window|
  GLFWExample.print_banner("01 Minimal Window", [
    "Esc: close the window",
    "Use the window close button to exit as well."
  ])

  window.make_context_current
  GLFW::API.glfwSwapInterval(1)

  window.on_key do |current_window, key, _scancode, action, _mods|
    current_window.should_close = true if key == GLFW::GLFW_KEY_ESCAPE && action == :press
  end

  window.on_close do |_current_window|
    puts "Close requested."
  end

  frame = 0

  GLFWExample.loop_until_closed(window) do
    frame += 1

    if (frame % 120).zero?
      seconds = format("%.1f", frame / 60.0)
      window.title = "Minimal Window (#{seconds}s)"
    end

    window.swap_buffers
  end
end
