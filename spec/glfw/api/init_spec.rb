# frozen_string_literal: true

RSpec.describe "GLFW API Init" do
  describe "glfwGetVersionString" do
    it "returns a non-empty version string" do
      version_string = GLFW::API.glfwGetVersionString
      expect(version_string).to be_a(String)
      expect(version_string).not_to be_empty
    end
  end

  describe "glfwGetVersion" do
    it "returns valid version numbers" do
      major = FFI::MemoryPointer.new(:int)
      minor = FFI::MemoryPointer.new(:int)
      rev = FFI::MemoryPointer.new(:int)
      GLFW::API.glfwGetVersion(major, minor, rev)

      expect(major.read_int).to be >= 3
      expect(minor.read_int).to be >= 0
      expect(rev.read_int).to be >= 0
    end
  end

  describe "glfwGetError" do
    it "returns GLFW_NO_ERROR when no error has occurred" do
      desc = FFI::MemoryPointer.new(:pointer)
      code = GLFW::API.glfwGetError(desc)
      expect(code).to eq(GLFW::GLFW_NO_ERROR)
    end
  end
end
