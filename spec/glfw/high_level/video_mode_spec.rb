# frozen_string_literal: true

RSpec.describe GLFW::VideoMode do
  subject(:video_mode) { described_class.new(1920, 1080, 8, 8, 8, 60) }

  describe "#initialize" do
    it "sets all attributes" do
      expect(video_mode.width).to eq(1920)
      expect(video_mode.height).to eq(1080)
      expect(video_mode.red_bits).to eq(8)
      expect(video_mode.green_bits).to eq(8)
      expect(video_mode.blue_bits).to eq(8)
      expect(video_mode.refresh_rate).to eq(60)
    end
  end

  describe ".from_struct" do
    it "creates a VideoMode from a GLFWvidmode struct" do
      struct = GLFW::API::GLFWvidmode.new
      struct[:width] = 1280
      struct[:height] = 720
      struct[:redBits] = 8
      struct[:greenBits] = 8
      struct[:blueBits] = 8
      struct[:refreshRate] = 144

      vm = described_class.from_struct(struct)
      expect(vm.width).to eq(1280)
      expect(vm.height).to eq(720)
      expect(vm.refresh_rate).to eq(144)
    end
  end

  describe "#==" do
    it "returns true for equal video modes" do
      other = described_class.new(1920, 1080, 8, 8, 8, 60)
      expect(video_mode).to eq(other)
    end

    it "returns false for different video modes" do
      other = described_class.new(1280, 720, 8, 8, 8, 60)
      expect(video_mode).not_to eq(other)
    end
  end

  describe "#to_s" do
    it "returns a human-readable string" do
      expect(video_mode.to_s).to eq("1920x1080@60Hz (8/8/8)")
    end
  end
end
