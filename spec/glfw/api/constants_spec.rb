# frozen_string_literal: true

RSpec.describe "GLFW Constants" do
  describe "version macros" do
    it "defines GLFW version constants" do
      expect(GLFW::GLFW_VERSION_MAJOR).to eq(3)
      expect(GLFW::GLFW_VERSION_MINOR).to eq(4)
      expect(GLFW::GLFW_VERSION_REVISION).to eq(0)
    end
  end

  describe "boolean values" do
    it "defines GLFW_TRUE and GLFW_FALSE" do
      expect(GLFW::GLFW_TRUE).to eq(1)
      expect(GLFW::GLFW_FALSE).to eq(0)
    end
  end

  describe "key actions" do
    it "defines key action constants" do
      expect(GLFW::GLFW_RELEASE).to eq(0)
      expect(GLFW::GLFW_PRESS).to eq(1)
      expect(GLFW::GLFW_REPEAT).to eq(2)
    end
  end

  describe "key codes" do
    it "defines printable key codes" do
      expect(GLFW::GLFW_KEY_SPACE).to eq(32)
      expect(GLFW::GLFW_KEY_A).to eq(65)
      expect(GLFW::GLFW_KEY_Z).to eq(90)
      expect(GLFW::GLFW_KEY_0).to eq(48)
      expect(GLFW::GLFW_KEY_9).to eq(57)
    end

    it "defines function key codes" do
      expect(GLFW::GLFW_KEY_ESCAPE).to eq(256)
      expect(GLFW::GLFW_KEY_ENTER).to eq(257)
      expect(GLFW::GLFW_KEY_TAB).to eq(258)
      expect(GLFW::GLFW_KEY_F1).to eq(290)
      expect(GLFW::GLFW_KEY_F12).to eq(301)
    end

    it "defines GLFW_KEY_LAST" do
      expect(GLFW::GLFW_KEY_LAST).to eq(GLFW::GLFW_KEY_MENU)
    end
  end

  describe "modifier keys" do
    it "defines modifier key masks" do
      expect(GLFW::GLFW_MOD_SHIFT).to eq(0x0001)
      expect(GLFW::GLFW_MOD_CONTROL).to eq(0x0002)
      expect(GLFW::GLFW_MOD_ALT).to eq(0x0004)
      expect(GLFW::GLFW_MOD_SUPER).to eq(0x0008)
      expect(GLFW::GLFW_MOD_CAPS_LOCK).to eq(0x0010)
      expect(GLFW::GLFW_MOD_NUM_LOCK).to eq(0x0020)
    end
  end

  describe "mouse buttons" do
    it "defines mouse button constants" do
      expect(GLFW::GLFW_MOUSE_BUTTON_1).to eq(0)
      expect(GLFW::GLFW_MOUSE_BUTTON_8).to eq(7)
      expect(GLFW::GLFW_MOUSE_BUTTON_LAST).to eq(GLFW::GLFW_MOUSE_BUTTON_8)
      expect(GLFW::GLFW_MOUSE_BUTTON_LEFT).to eq(GLFW::GLFW_MOUSE_BUTTON_1)
      expect(GLFW::GLFW_MOUSE_BUTTON_RIGHT).to eq(GLFW::GLFW_MOUSE_BUTTON_2)
      expect(GLFW::GLFW_MOUSE_BUTTON_MIDDLE).to eq(GLFW::GLFW_MOUSE_BUTTON_3)
    end
  end

  describe "joystick IDs" do
    it "defines joystick constants" do
      expect(GLFW::GLFW_JOYSTICK_1).to eq(0)
      expect(GLFW::GLFW_JOYSTICK_16).to eq(15)
      expect(GLFW::GLFW_JOYSTICK_LAST).to eq(GLFW::GLFW_JOYSTICK_16)
    end
  end

  describe "gamepad buttons" do
    it "defines gamepad button constants" do
      expect(GLFW::GLFW_GAMEPAD_BUTTON_A).to eq(0)
      expect(GLFW::GLFW_GAMEPAD_BUTTON_CROSS).to eq(GLFW::GLFW_GAMEPAD_BUTTON_A)
      expect(GLFW::GLFW_GAMEPAD_BUTTON_B).to eq(1)
      expect(GLFW::GLFW_GAMEPAD_BUTTON_CIRCLE).to eq(GLFW::GLFW_GAMEPAD_BUTTON_B)
      expect(GLFW::GLFW_GAMEPAD_BUTTON_LAST).to eq(GLFW::GLFW_GAMEPAD_BUTTON_DPAD_LEFT)
    end
  end

  describe "gamepad axes" do
    it "defines gamepad axis constants" do
      expect(GLFW::GLFW_GAMEPAD_AXIS_LEFT_X).to eq(0)
      expect(GLFW::GLFW_GAMEPAD_AXIS_RIGHT_TRIGGER).to eq(5)
      expect(GLFW::GLFW_GAMEPAD_AXIS_LAST).to eq(GLFW::GLFW_GAMEPAD_AXIS_RIGHT_TRIGGER)
    end
  end

  describe "error codes" do
    it "defines error code constants" do
      expect(GLFW::GLFW_NO_ERROR).to eq(0)
      expect(GLFW::GLFW_NOT_INITIALIZED).to eq(0x00010001)
      expect(GLFW::GLFW_NO_CURRENT_CONTEXT).to eq(0x00010002)
      expect(GLFW::GLFW_INVALID_ENUM).to eq(0x00010003)
      expect(GLFW::GLFW_INVALID_VALUE).to eq(0x00010004)
      expect(GLFW::GLFW_OUT_OF_MEMORY).to eq(0x00010005)
      expect(GLFW::GLFW_API_UNAVAILABLE).to eq(0x00010006)
      expect(GLFW::GLFW_VERSION_UNAVAILABLE).to eq(0x00010007)
      expect(GLFW::GLFW_PLATFORM_ERROR).to eq(0x00010008)
      expect(GLFW::GLFW_FORMAT_UNAVAILABLE).to eq(0x00010009)
      expect(GLFW::GLFW_NO_WINDOW_CONTEXT).to eq(0x0001000A)
    end
  end

  describe "window hints" do
    it "defines window hint constants" do
      expect(GLFW::GLFW_FOCUSED).to eq(0x00020001)
      expect(GLFW::GLFW_RESIZABLE).to eq(0x00020003)
      expect(GLFW::GLFW_VISIBLE).to eq(0x00020004)
      expect(GLFW::GLFW_DECORATED).to eq(0x00020005)
      expect(GLFW::GLFW_FLOATING).to eq(0x00020007)
      expect(GLFW::GLFW_MAXIMIZED).to eq(0x00020008)
      expect(GLFW::GLFW_SAMPLES).to eq(0x0002100D)
    end
  end

  describe "OpenGL context" do
    it "defines context-related constants" do
      expect(GLFW::GLFW_CLIENT_API).to eq(0x00022001)
      expect(GLFW::GLFW_CONTEXT_VERSION_MAJOR).to eq(0x00022002)
      expect(GLFW::GLFW_CONTEXT_VERSION_MINOR).to eq(0x00022003)
      expect(GLFW::GLFW_OPENGL_PROFILE).to eq(0x00022008)
      expect(GLFW::GLFW_OPENGL_CORE_PROFILE).to eq(0x00032001)
      expect(GLFW::GLFW_OPENGL_COMPAT_PROFILE).to eq(0x00032002)
      expect(GLFW::GLFW_OPENGL_ANY_PROFILE).to eq(0)
    end
  end

  describe "hat states" do
    it "defines hat state constants" do
      expect(GLFW::GLFW_HAT_CENTERED).to eq(0)
      expect(GLFW::GLFW_HAT_UP).to eq(1)
      expect(GLFW::GLFW_HAT_RIGHT).to eq(2)
      expect(GLFW::GLFW_HAT_DOWN).to eq(4)
      expect(GLFW::GLFW_HAT_LEFT).to eq(8)
    end

    it "defines combined hat states" do
      expect(GLFW::GLFW_HAT_RIGHT_UP).to eq(GLFW::GLFW_HAT_RIGHT | GLFW::GLFW_HAT_UP)
      expect(GLFW::GLFW_HAT_RIGHT_DOWN).to eq(GLFW::GLFW_HAT_RIGHT | GLFW::GLFW_HAT_DOWN)
      expect(GLFW::GLFW_HAT_LEFT_UP).to eq(GLFW::GLFW_HAT_LEFT | GLFW::GLFW_HAT_UP)
      expect(GLFW::GLFW_HAT_LEFT_DOWN).to eq(GLFW::GLFW_HAT_LEFT | GLFW::GLFW_HAT_DOWN)
    end
  end

  describe "cursor modes" do
    it "defines cursor mode constants" do
      expect(GLFW::GLFW_CURSOR).to eq(0x00033001)
      expect(GLFW::GLFW_CURSOR_NORMAL).to eq(0x00034001)
      expect(GLFW::GLFW_CURSOR_HIDDEN).to eq(0x00034002)
      expect(GLFW::GLFW_CURSOR_DISABLED).to eq(0x00034003)
    end
  end

  describe "platform constants (3.4)" do
    it "defines platform type constants" do
      expect(GLFW::GLFW_ANY_PLATFORM).to eq(0x00060000)
      expect(GLFW::GLFW_PLATFORM_WIN32).to eq(0x00060001)
      expect(GLFW::GLFW_PLATFORM_COCOA).to eq(0x00060002)
      expect(GLFW::GLFW_PLATFORM_WAYLAND).to eq(0x00060003)
      expect(GLFW::GLFW_PLATFORM_X11).to eq(0x00060004)
      expect(GLFW::GLFW_PLATFORM_NULL).to eq(0x00060005)
    end

    it "defines the ANGLE platform init hint and compatibility alias" do
      expect(GLFW::GLFW_ANGLE_PLATFORM_TYPE).to eq(0x00050002)
      expect(GLFW::GLFW_ANGLE_PLATFORM_TYPE_HINT).to eq(GLFW::GLFW_ANGLE_PLATFORM_TYPE)
    end
  end

  describe "special values" do
    it "defines GLFW_DONT_CARE" do
      expect(GLFW::GLFW_DONT_CARE).to eq(-1)
    end
  end

  describe "ACTION_MAP" do
    it "maps integer actions to symbols" do
      expect(GLFW::ACTION_MAP[0]).to eq(:release)
      expect(GLFW::ACTION_MAP[1]).to eq(:press)
      expect(GLFW::ACTION_MAP[2]).to eq(:repeat)
    end
  end
end
