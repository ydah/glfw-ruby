#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "example_runtime"

def connected_joysticks
  (0..GLFW::GLFW_JOYSTICK_LAST).map { |jid| GLFW::Joystick[jid] }.select(&:present?)
end

def format_axis_values(values)
  return "(none)" if values.empty?

  values.map { |value| format("%+.2f", value) }.join(", ")
end

def format_pressed_buttons(values)
  pressed = values.each_index.select { |index| values[index] == GLFW::GLFW_PRESS }
  pressed.empty? ? "(none)" : pressed.join(", ")
end

def print_joystick_snapshot(joystick)
  puts "[jid #{joystick.jid}] #{joystick.name || '(unnamed)'}"
  puts "  guid: #{joystick.guid || '(none)'}"
  puts "  axes: #{format_axis_values(joystick.axes)}"
  puts "  buttons: #{joystick.buttons.join(', ')}"
  puts "  hats: #{joystick.hats.join(', ')}"

  return unless joystick.gamepad?

  gamepad = joystick.gamepad
  state = gamepad&.state

  puts "  gamepad_name: #{gamepad&.name || '(unnamed)'}"

  if state
    puts "  pressed_buttons: #{format_pressed_buttons(state.buttons)}"
    puts "  gamepad_axes: #{format_axis_values(state.axes)}"
  else
    puts "  gamepad_state: unavailable"
  end
end

GLFWExample.with_glfw do
  recent_events = []

  GLFW::Joystick.on_connect do |joystick, event|
    name = joystick.name || "(unnamed)"
    recent_events << "[#{Time.now.strftime('%H:%M:%S')}] jid=#{joystick.jid} #{name} #{event}"
    recent_events.shift while recent_events.size > 5
  end

  loop do
    GLFW.poll_events
    joysticks = connected_joysticks

    GLFWExample.clear_screen
    GLFWExample.print_banner("06 Gamepad Inspector", [
      "Connect a joystick or gamepad to inspect its current state.",
      "Ctrl+C: exit"
    ])

    if joysticks.empty?
      puts "No joysticks detected."
    else
      joysticks.each do |joystick|
        print_joystick_snapshot(joystick)
        puts
      end
    end

    unless recent_events.empty?
      puts "Recent hotplug events:"
      recent_events.each { |event| puts "  #{event}" }
      puts
    end

    sleep 0.25
  end
rescue Interrupt
  puts "\nExiting gamepad inspector."
end
