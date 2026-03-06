# frozen_string_literal: true

module GLFW
  class Joystick
    attr_reader :jid

    def initialize(jid)
      @jid = jid
    end

    def self.[](jid)
      new(jid)
    end

    def present?
      API.glfwJoystickPresent(@jid) == GLFW_TRUE
    end

    def name
      API.glfwGetJoystickName(@jid)
    end

    def guid
      API.glfwGetJoystickGUID(@jid)
    end

    def axes
      count = FFI::MemoryPointer.new(:int)
      ptr = API.glfwGetJoystickAxes(@jid, count)
      return [] if ptr.null?

      ptr.read_array_of_float(count.read_int)
    end

    def buttons
      count = FFI::MemoryPointer.new(:int)
      ptr = API.glfwGetJoystickButtons(@jid, count)
      return [] if ptr.null?

      ptr.read_array_of_uchar(count.read_int).map { |b| ACTION_MAP[b] || b }
    end

    def hats
      count = FFI::MemoryPointer.new(:int)
      ptr = API.glfwGetJoystickHats(@jid, count)
      return [] if ptr.null?

      ptr.read_array_of_uchar(count.read_int)
    end

    def gamepad?
      API.glfwJoystickIsGamepad(@jid) == GLFW_TRUE
    end

    def gamepad
      return nil unless gamepad?

      Gamepad.new(@jid)
    end

    def self.on_connect(&block)
      cb = proc { |jid, event|
        block.call(new(jid), event == GLFW_CONNECTED ? :connected : :disconnected)
      }
      GLFW.register_callback(:joystick, nil, cb)
      API.glfwSetJoystickCallback(cb)
    end
  end
end
