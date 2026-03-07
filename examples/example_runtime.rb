#!/usr/bin/env ruby
# frozen_string_literal: true

$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))

require "glfw"

module GLFWExample
  module_function

  def with_glfw
    initialized = false

    GLFW.on_error do |code, description|
      warn "[GLFW #{code}] #{description}"
    end

    GLFW.init
    initialized = true
    yield
  ensure
    GLFW.terminate if initialized
  end

  def with_window(title:, width: 800, height: 600, monitor: nil, share: nil, **hints)
    window = nil

    with_glfw do
      window = GLFW::Window.new(width, height, title, monitor: monitor, share: share, **hints)
      yield window
    ensure
      window&.destroy
    end
  end

  def loop_until_closed(window, fps: 60)
    frame_duration = fps ? 1.0 / fps : nil

    until window.should_close?
      started_at = Process.clock_gettime(Process::CLOCK_MONOTONIC)

      yield if block_given?
      GLFW.poll_events

      next unless frame_duration

      elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC) - started_at
      sleep(frame_duration - elapsed) if elapsed < frame_duration
    end
  end

  def print_banner(title, lines = [])
    puts title
    puts("=" * title.length)
    Array(lines).each { |line| puts line }
    puts
  end

  def clear_screen
    print "\e[H\e[2J"
  end

  def format_video_mode(mode)
    "#{mode.width}x#{mode.height}@#{mode.refresh_rate}Hz"
  end
end
