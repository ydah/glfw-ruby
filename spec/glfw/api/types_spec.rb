# frozen_string_literal: true

RSpec.describe "GLFW API Types" do
  describe GLFW::API::GLFWvidmode do
    it "has the correct layout" do
      members = GLFW::API::GLFWvidmode.members
      expect(members).to include(:width, :height, :redBits, :greenBits, :blueBits, :refreshRate)
    end

    it "can be instantiated" do
      mode = GLFW::API::GLFWvidmode.new
      expect(mode).to be_a(FFI::Struct)
    end
  end

  describe GLFW::API::GLFWgammaramp do
    it "has the correct layout" do
      members = GLFW::API::GLFWgammaramp.members
      expect(members).to include(:red, :green, :blue, :size)
    end
  end

  describe GLFW::API::GLFWimage do
    it "has the correct layout" do
      members = GLFW::API::GLFWimage.members
      expect(members).to include(:width, :height, :pixels)
    end
  end

  describe GLFW::API::GLFWgamepadstate do
    it "has the correct layout" do
      members = GLFW::API::GLFWgamepadstate.members
      expect(members).to include(:buttons, :axes)
    end
  end

  describe GLFW::API::GLFWallocator do
    it "has the correct layout" do
      members = GLFW::API::GLFWallocator.members
      expect(members).to include(:allocate, :reallocate, :deallocate, :user)
    end
  end
end
