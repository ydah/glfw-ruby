# frozen_string_literal: true

RSpec.describe GLFW::Image do
  describe ".from_rgba" do
    it "creates an Image from RGBA data" do
      data = "\xFF\x00\x00\xFF" * 4
      image = described_class.from_rgba(2, 2, data)

      expect(image.width).to eq(2)
      expect(image.height).to eq(2)
      expect(image.pixels).to be_a(FFI::MemoryPointer)
    end
  end

  describe "#to_struct" do
    it "returns a GLFWimage struct" do
      data = "\xFF\x00\x00\xFF" * 4
      image = described_class.from_rgba(2, 2, data)
      struct = image.to_struct

      expect(struct).to be_a(GLFW::API::GLFWimage)
      expect(struct[:width]).to eq(2)
      expect(struct[:height]).to eq(2)
    end
  end
end
