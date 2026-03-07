#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative "example_runtime"

GLFWExample.with_glfw do
  runtime_version = GLFW.version.join(".")
  platform_line = if GLFW.version_at_least?(3, 4)
                    "Current platform: #{GLFW.platform}"
                  else
                    "Current platform: unavailable on GLFW #{runtime_version}"
                  end

  GLFWExample.print_banner("04 Monitor Info", [
    "Loaded GLFW runtime: #{runtime_version}",
    platform_line
  ])

  monitors = GLFW::Monitor.all
  primary = GLFW::Monitor.primary

  if monitors.empty?
    puts "No monitors reported by GLFW."
    next
  end

  monitors.each_with_index do |monitor, index|
    marker = primary && primary.handle.address == monitor.handle.address ? "*" : " "
    mode = monitor.current_video_mode
    sample_modes = monitor.video_modes.uniq.first(5)

    puts "#{marker} Monitor #{index}: #{monitor.name || '(unnamed)'}"
    puts "  position: #{monitor.position.inspect}"
    puts "  workarea: #{monitor.workarea.inspect}"
    puts "  physical_size_mm: #{monitor.physical_size.inspect}"
    puts "  content_scale: #{monitor.content_scale.inspect}"
    puts "  current_mode: #{mode ? GLFWExample.format_video_mode(mode) : '(none)'}"
    puts "  sample_modes:"

    if sample_modes.empty?
      puts "    (none)"
    else
      sample_modes.each do |video_mode|
        puts "    - #{GLFWExample.format_video_mode(video_mode)}"
      end
    end

    puts
  end

  puts "* marks the primary monitor."
end
