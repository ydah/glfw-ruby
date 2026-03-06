# frozen_string_literal: true

require "rbconfig"

module GLFW
  module Loader
    SEARCH_PATHS = {
      linux: %w[libglfw.so.3 libglfw.so],
      darwin: %w[libglfw.3.dylib libglfw.dylib /opt/homebrew/lib/libglfw.3.dylib
                 /usr/local/lib/libglfw.3.dylib],
      windows: %w[glfw3.dll glfw3_64.dll]
    }.freeze

    def self.load!
      platform = detect_platform
      paths = SEARCH_PATHS[platform].dup

      if ENV["GLFW_LIB_PATH"]
        paths.unshift(ENV["GLFW_LIB_PATH"])
      end

      lib_path = paths.find { |p| loadable?(p) }
      raise GLFW::LibraryNotFoundError, <<~MSG unless lib_path
        GLFW shared library not found.
        Searched: #{paths.join(", ")}
        Set GLFW_LIB_PATH environment variable to specify the library location.
      MSG

      lib_path
    end

    def self.detect_platform
      case RbConfig::CONFIG["host_os"]
      when /linux/i then :linux
      when /darwin/i then :darwin
      when /mswin|mingw|cygwin/i then :windows
      else raise GLFW::Error, "Unsupported platform: #{RbConfig::CONFIG["host_os"]}"
      end
    end

    def self.loadable?(path)
      FFI::DynamicLibrary.open(path, FFI::DynamicLibrary::RTLD_LAZY)
      true
    rescue LoadError
      false
    end
  end
end
