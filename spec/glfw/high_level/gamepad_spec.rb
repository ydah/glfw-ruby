# frozen_string_literal: true

RSpec.describe GLFW::GamepadState do
  subject(:state) { described_class.new([1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0.0, 0.5, -0.5, 1.0, 0.0, 0.0]) }

  describe "#button_pressed?" do
    it "returns true for pressed buttons" do
      expect(state.button_pressed?(GLFW::GLFW_GAMEPAD_BUTTON_A)).to be true
    end

    it "returns false for released buttons" do
      expect(state.button_pressed?(GLFW::GLFW_GAMEPAD_BUTTON_X)).to be false
    end
  end

  describe "#axis_value" do
    it "returns the axis value" do
      expect(state.axis_value(GLFW::GLFW_GAMEPAD_AXIS_LEFT_X)).to eq(0.0)
      expect(state.axis_value(GLFW::GLFW_GAMEPAD_AXIS_LEFT_Y)).to eq(0.5)
    end
  end
end
