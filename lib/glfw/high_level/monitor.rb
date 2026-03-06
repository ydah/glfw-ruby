# frozen_string_literal: true

module GLFW
  class Monitor
    attr_reader :handle

    def initialize(handle)
      @handle = handle
    end

    def self.all
      count = FFI::MemoryPointer.new(:int)
      ptr = API.glfwGetMonitors(count)
      return [] if ptr.null?

      n = count.read_int
      ptr.read_array_of_pointer(n).map { |p| new(p) }
    end

    def self.primary
      handle = API.glfwGetPrimaryMonitor
      return nil if handle.null?

      new(handle)
    end

    def name
      API.glfwGetMonitorName(@handle)
    end

    def position
      x = FFI::MemoryPointer.new(:int)
      y = FFI::MemoryPointer.new(:int)
      API.glfwGetMonitorPos(@handle, x, y)
      [x.read_int, y.read_int]
    end

    def workarea
      x = FFI::MemoryPointer.new(:int)
      y = FFI::MemoryPointer.new(:int)
      w = FFI::MemoryPointer.new(:int)
      h = FFI::MemoryPointer.new(:int)
      API.glfwGetMonitorWorkarea(@handle, x, y, w, h)
      { x: x.read_int, y: y.read_int, width: w.read_int, height: h.read_int }
    end

    def physical_size
      w = FFI::MemoryPointer.new(:int)
      h = FFI::MemoryPointer.new(:int)
      API.glfwGetMonitorPhysicalSize(@handle, w, h)
      [w.read_int, h.read_int]
    end

    def content_scale
      x = FFI::MemoryPointer.new(:float)
      y = FFI::MemoryPointer.new(:float)
      API.glfwGetMonitorContentScale(@handle, x, y)
      [x.read_float, y.read_float]
    end

    def video_modes
      count = FFI::MemoryPointer.new(:int)
      ptr = API.glfwGetVideoModes(@handle, count)
      return [] if ptr.null?

      n = count.read_int
      n.times.map do |i|
        struct = API::GLFWvidmode.new(ptr + i * API::GLFWvidmode.size)
        VideoMode.from_struct(struct)
      end
    end

    def current_video_mode
      ptr = API.glfwGetVideoMode(@handle)
      return nil if ptr.null?

      VideoMode.from_struct(API::GLFWvidmode.new(ptr))
    end

    def gamma=(val)
      API.glfwSetGamma(@handle, val.to_f)
    end

    def gamma_ramp
      ptr = API.glfwGetGammaRamp(@handle)
      return nil if ptr.null?

      GammaRamp.from_struct(ptr)
    end

    def gamma_ramp=(ramp)
      struct = ramp.to_struct
      API.glfwSetGammaRamp(@handle, struct)
    end

    def self.on_connect(&block)
      cb = proc { |monitor_ptr, event|
        block.call(new(monitor_ptr), event == GLFW_CONNECTED ? :connected : :disconnected)
      }
      GLFW.register_callback(:monitor, nil, cb)
      API.glfwSetMonitorCallback(cb)
    end
  end
end
