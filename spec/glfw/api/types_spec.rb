# frozen_string_literal: true

RSpec.describe "GLFW API Types" do
  describe "named function pointer types" do
    it "defines generic OpenGL and Vulkan proc pointer typedefs" do
      expect(GLFW::API.find_type(:GLFWglproc)).to eq(GLFW::API.find_type(:pointer))
      expect(GLFW::API.find_type(:GLFWvkproc)).to eq(GLFW::API.find_type(:pointer))
    end
  end

  describe "allocator callback types" do
    it "registers the allocator callback signatures" do
      expect(GLFW::API.find_type(:GLFWallocatefun)).to be_a(FFI::CallbackInfo)
      expect(GLFW::API.find_type(:GLFWreallocatefun)).to be_a(FFI::CallbackInfo)
      expect(GLFW::API.find_type(:GLFWdeallocatefun)).to be_a(FFI::CallbackInfo)
    end
  end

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

    it "builds an allocator struct with retained callbacks" do
      allocator = GLFW::API::GLFWallocator.build(
        allocate: proc { |_size, _user| FFI::Pointer::NULL },
        reallocate: proc { |pointer, _size, _user| pointer },
        deallocate: proc { |_pointer, _user| nil },
        user: FFI::Pointer::NULL
      )

      expect(allocator[:allocate]).to be_a(FFI::Function)
      expect(allocator[:reallocate]).to be_a(FFI::Function)
      expect(allocator[:deallocate]).to be_a(FFI::Function)
      expect(allocator[:user]).to eq(FFI::Pointer::NULL)
    end
  end
end
