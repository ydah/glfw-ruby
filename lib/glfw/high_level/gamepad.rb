# frozen_string_literal: true

module GLFW
  class GamepadState
    attr_reader :buttons, :axes

    def initialize(buttons, axes)
      @buttons = buttons
      @axes = axes
    end

    def button_pressed?(button)
      @buttons[button] == GLFW_PRESS
    end

    def axis_value(axis)
      @axes[axis]
    end
  end

  class Gamepad
    def initialize(jid)
      @jid = jid
    end

    def name
      API.glfwGetGamepadName(@jid)
    end

    def state
      gs = API::GLFWgamepadstate.new
      return nil unless API.glfwGetGamepadState(@jid, gs) == GLFW_TRUE

      buttons = gs[:buttons].to_a
      axes = gs[:axes].to_a
      GamepadState.new(buttons, axes)
    end

    def self.update_mappings(string)
      API.glfwUpdateGamepadMappings(string) == GLFW_TRUE
    end
  end
end
