#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "example_runtime"

def checkerboard_rgba(size, color_a, color_b, cell_size: 4)
  data = String.new(capacity: size * size * 4, encoding: Encoding::BINARY)

  size.times do |y|
    size.times do |x|
      color = ((x / cell_size) + (y / cell_size)).even? ? color_a : color_b
      data << color.pack("C4")
    end
  end

  data
end

def crosshair_rgba(size, foreground, border)
  center = size / 2
  data = String.new(capacity: size * size * 4, encoding: Encoding::BINARY)

  size.times do |y|
    size.times do |x|
      color =
        if x == center || y == center
          foreground
        elsif x.zero? || y.zero? || x == size - 1 || y == size - 1
          border
        else
          [0, 0, 0, 0]
        end

      data << color.pack("C4")
    end
  end

  data
end

GLFWExample.with_window(title: "Custom Cursor and Icon", width: 840, height: 520, visible: true) do |window|
  GLFWExample.print_banner("05 Custom Cursor and Icon", [
    "Esc: close",
    "C: toggle custom and standard cursors",
    "I: toggle custom window icons"
  ])

  window.make_context_current
  GLFW::API.glfwSwapInterval(1)

  icon_16 = GLFW::Image.from_rgba(16, 16, checkerboard_rgba(16, [255, 138, 0, 255], [32, 32, 32, 255]))
  icon_32 = GLFW::Image.from_rgba(32, 32, checkerboard_rgba(32, [255, 196, 64, 255], [16, 16, 16, 255], cell_size: 8))
  cursor_image = GLFW::Image.from_rgba(24, 24, crosshair_rgba(24, [80, 220, 255, 255], [255, 255, 255, 255]))

  custom_cursor = GLFW::Cursor.create(cursor_image, 12, 12)
  standard_cursor = GLFW::Cursor.standard(GLFW::GLFW_POINTING_HAND_CURSOR)

  window.set_icon([icon_16, icon_32])
  window.cursor = custom_cursor

  using_custom_cursor = true
  icon_enabled = true

  window.on_key do |current_window, key, _scancode, action, _mods|
    next unless action == :press

    case key
    when GLFW::GLFW_KEY_ESCAPE
      current_window.should_close = true
    when GLFW::GLFW_KEY_C
      using_custom_cursor = !using_custom_cursor
      current_window.cursor = using_custom_cursor ? custom_cursor : standard_cursor
      puts "Cursor is now #{using_custom_cursor ? 'custom' : 'standard'}."
    when GLFW::GLFW_KEY_I
      icon_enabled = !icon_enabled

      if icon_enabled
        current_window.set_icon([icon_16, icon_32])
        puts "Custom icon restored."
      else
        current_window.clear_icon
        puts "Window icon cleared."
      end
    end
  end

  GLFWExample.loop_until_closed(window) do
    window.swap_buffers
  end
ensure
  custom_cursor&.destroy
  standard_cursor&.destroy
end
