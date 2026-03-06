# frozen_string_literal: true

RSpec.describe GLFW::Joystick do
  describe ".[]" do
    it "creates a Joystick with the given ID" do
      js = described_class[GLFW::GLFW_JOYSTICK_1]
      expect(js).to be_a(described_class)
      expect(js.jid).to eq(GLFW::GLFW_JOYSTICK_1)
    end
  end

  describe "#present?" do
    it "returns a boolean" do
      js = described_class[GLFW::GLFW_JOYSTICK_1]
      expect(js.present?).to be(true).or be(false)
    end
  end
end
