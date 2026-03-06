# frozen_string_literal: true

require "ffi"

require_relative "glfw/version"
require_relative "glfw/errors"
require_relative "glfw/api/constants"
require_relative "glfw/loader"
require_relative "glfw/api/types"

module GLFW
  module API
    ffi_lib Loader.load!
  end
end

require_relative "glfw/api/init"
require_relative "glfw/api/window"
require_relative "glfw/api/monitor"
require_relative "glfw/api/input"
require_relative "glfw/api/context"
require_relative "glfw/api/vulkan"
require_relative "glfw/api/v34"

GLFW::API.bind_v34_functions!

require_relative "glfw/high_level/video_mode"
require_relative "glfw/high_level/gamma_ramp"
require_relative "glfw/high_level/image"
require_relative "glfw/high_level/gamepad"
require_relative "glfw/high_level/cursor"
require_relative "glfw/high_level/joystick"
require_relative "glfw/high_level/monitor"
require_relative "glfw/high_level/window"

module GLFW
  @callback_registry = {}
  @window_map = {}
  @user_error_callback = nil
  @error_callback = nil

  def self.init
    result = API.glfwInit
    raise InitError, "Failed to initialize GLFW" if result == GLFW_FALSE

    @error_callback = proc { |code, desc|
      if @user_error_callback
        @user_error_callback.call(code, desc)
      else
        warn "[GLFW Error 0x#{code.to_s(16)}]: #{desc}"
      end
    }
    API.glfwSetErrorCallback(@error_callback)
    true
  end

  def self.terminate
    @window_map.values.each do |win|
      warn "[GLFW] Window '#{win.title}' was not destroyed before terminate"
    end
    @window_map.clear
    @callback_registry.clear
    API.glfwTerminate
  end

  def self.version
    major = FFI::MemoryPointer.new(:int)
    minor = FFI::MemoryPointer.new(:int)
    rev = FFI::MemoryPointer.new(:int)
    API.glfwGetVersion(major, minor, rev)
    [major.read_int, minor.read_int, rev.read_int]
  end

  def self.version_at_least?(maj, min)
    v = version
    v[0] > maj || (v[0] == maj && v[1] >= min)
  end

  def self.poll_events
    API.glfwPollEvents
  end

  def self.wait_events(timeout: nil)
    if timeout
      API.glfwWaitEventsTimeout(timeout.to_f)
    else
      API.glfwWaitEvents
    end
  end

  def self.post_empty_event
    API.glfwPostEmptyEvent
  end

  def self.time
    API.glfwGetTime
  end

  def self.time=(t)
    API.glfwSetTime(t.to_f)
  end

  def self.clipboard
    API.glfwGetClipboardString(nil)
  end

  def self.clipboard=(text)
    API.glfwSetClipboardString(nil, text)
  end

  def self.on_error(&block)
    @user_error_callback = block
  end

  def self.platform
    PLATFORM_MAP[API.glfwGetPlatform]
  end

  def self.platform_supported?(platform_id)
    API.glfwPlatformSupported(platform_id) == GLFW_TRUE
  end

  def self.register_callback(type, handle, proc_obj)
    key = handle ? [type, handle.address] : [type, nil]
    @callback_registry[key] = proc_obj
  end

  def self.unregister_callbacks(handle)
    @callback_registry.delete_if { |k, _| k[1] == handle.address }
  end

  def self.register_window(window)
    @window_map[window.handle.address] = window
  end

  def self.unregister_window(window)
    @window_map.delete(window.handle.address)
  end

  def self.window_for(handle)
    @window_map[handle.address]
  end
end
