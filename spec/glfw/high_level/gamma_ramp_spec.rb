# frozen_string_literal: true

RSpec.describe GLFW::GammaRamp do
  describe "#initialize" do
    it "stores red, green, blue arrays and size" do
      ramp = described_class.new([0, 128, 255], [0, 128, 255], [0, 128, 255], 3)

      expect(ramp.red).to eq([0, 128, 255])
      expect(ramp.green).to eq([0, 128, 255])
      expect(ramp.blue).to eq([0, 128, 255])
      expect(ramp.size).to eq(3)
    end
  end

  describe "#to_struct" do
    it "returns a GLFWgammaramp struct" do
      ramp = described_class.new([0, 65535], [0, 65535], [0, 65535], 2)
      struct = ramp.to_struct

      expect(struct).to be_a(GLFW::API::GLFWgammaramp)
      expect(struct[:size]).to eq(2)
    end
  end
end
