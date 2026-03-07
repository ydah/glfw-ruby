#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "example_runtime"

GLFWExample.with_window(
  title: "Window Attributes",
  width: 960,
  height: 640,
  visible: true,
  resizable: true,
  decorated: true
) do |window|
  GLFWExample.print_banner("03 Window Attributes", [
    "Esc: close",
    "P: print current state",
    "T: update title with a timestamp",
    "Arrow keys: move the window",
    "= / -: resize the window",
    "1 / 2 / 3: set opacity",
    "F: toggle floating",
    "M / R / I: maximize, restore, iconify"
  ])

  window.make_context_current
  GLFW::API.glfwSwapInterval(1)

  print_state = lambda do
    puts "title=#{window.title.inspect}"
    puts "size=#{window.size.inspect} position=#{window.position.inspect}"
    puts "framebuffer=#{window.framebuffer_size.inspect} content_scale=#{window.content_scale.inspect}"
    puts "frame=#{window.frame_size.inspect} opacity=#{window.opacity.round(2)}"
    puts "decorated=#{window.decorated?} resizable=#{window.resizable?} " \
         "floating=#{window.floating?} focus_on_show=#{window.focus_on_show?}"
    puts
  end

  print_state.call

  window.on_resize do |_current_window, width, height|
    puts "resized to #{width}x#{height}"
  end

  window.on_focus do |_current_window, focused|
    puts "focused=#{focused}"
  end

  window.on_iconify do |_current_window, iconified|
    puts "iconified=#{iconified}"
  end

  window.on_maximize do |_current_window, maximized|
    puts "maximized=#{maximized}"
  end

  window.on_key do |current_window, key, _scancode, action, _mods|
    next unless action == :press || action == :repeat

    case key
    when GLFW::GLFW_KEY_ESCAPE
      current_window.should_close = true
    when GLFW::GLFW_KEY_P
      print_state.call
    when GLFW::GLFW_KEY_T
      current_window.title = "Window Attributes @ #{Time.now.strftime('%H:%M:%S')}"
      print_state.call
    when GLFW::GLFW_KEY_UP
      x, y = current_window.position
      current_window.position = [x, y - 20]
      print_state.call
    when GLFW::GLFW_KEY_DOWN
      x, y = current_window.position
      current_window.position = [x, y + 20]
      print_state.call
    when GLFW::GLFW_KEY_LEFT
      x, y = current_window.position
      current_window.position = [x - 20, y]
      print_state.call
    when GLFW::GLFW_KEY_RIGHT
      x, y = current_window.position
      current_window.position = [x + 20, y]
      print_state.call
    when GLFW::GLFW_KEY_EQUAL, GLFW::GLFW_KEY_KP_ADD
      width, height = current_window.size
      current_window.size = [width + 20, height + 20]
      print_state.call
    when GLFW::GLFW_KEY_MINUS, GLFW::GLFW_KEY_KP_SUBTRACT
      width, height = current_window.size
      current_window.size = [[width - 20, 240].max, [height - 20, 180].max]
      print_state.call
    when GLFW::GLFW_KEY_1
      current_window.opacity = 1.0
      print_state.call
    when GLFW::GLFW_KEY_2
      current_window.opacity = 0.8
      print_state.call
    when GLFW::GLFW_KEY_3
      current_window.opacity = 0.6
      print_state.call
    when GLFW::GLFW_KEY_F
      value = current_window.floating? ? GLFW::GLFW_FALSE : GLFW::GLFW_TRUE
      current_window.set_attrib(GLFW::GLFW_FLOATING, value)
      print_state.call
    when GLFW::GLFW_KEY_M
      current_window.maximize
    when GLFW::GLFW_KEY_R
      current_window.restore
    when GLFW::GLFW_KEY_I
      current_window.iconify
    end
  end

  GLFWExample.loop_until_closed(window) do
    window.swap_buffers
  end
end
