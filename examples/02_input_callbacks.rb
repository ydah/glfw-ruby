#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "example_runtime"

GLFWExample.with_window(title: "Input Callbacks", width: 900, height: 600, visible: true) do |window|
  GLFWExample.print_banner("02 Input Callbacks", [
    "Type, click, scroll, move the cursor, or drop files onto the window.",
    "Esc: close the window"
  ])

  window.make_context_current
  GLFW::API.glfwSwapInterval(1)

  last_cursor_report_at = 0.0

  window.on_key do |current_window, key, scancode, action, mods|
    puts "key=#{key} scancode=#{scancode} action=#{action} mods=0x#{mods.to_s(16)}"
    current_window.should_close = true if key == GLFW::GLFW_KEY_ESCAPE && action == :press
  end

  window.on_char do |_current_window, codepoint|
    character = codepoint.chr(Encoding::UTF_8)
    puts "char=#{character.inspect} codepoint=U+#{codepoint.to_s(16).upcase.rjust(4, '0')}"
  rescue RangeError
    puts "char=<invalid> codepoint=#{codepoint}"
  end

  window.on_mouse_button do |_current_window, button, action, mods|
    puts "mouse_button=#{button} action=#{action} mods=0x#{mods.to_s(16)}"
  end

  window.on_cursor_enter do |_current_window, entered|
    puts "cursor_enter=#{entered}"
  end

  window.on_cursor_pos do |_current_window, x, y|
    now = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    next if now - last_cursor_report_at < 0.10

    last_cursor_report_at = now
    puts format("cursor_pos=(%.1f, %.1f)", x, y)
  end

  window.on_scroll do |_current_window, xoffset, yoffset|
    puts format("scroll=(%.2f, %.2f)", xoffset, yoffset)
  end

  window.on_drop do |_current_window, paths|
    puts "drop=#{paths.join(', ')}"
  end

  GLFWExample.loop_until_closed(window) do
    window.swap_buffers
  end
end
