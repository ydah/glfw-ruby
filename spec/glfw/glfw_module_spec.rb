# frozen_string_literal: true

RSpec.describe GLFW do
  describe ".version" do
    it "returns a 3-element array" do
      v = GLFW.version
      expect(v).to be_an(Array)
      expect(v.length).to eq(3)
      expect(v[0]).to be >= 3
    end
  end

  describe ".version_at_least?" do
    it "returns true for version 3.0" do
      expect(GLFW.version_at_least?(3, 0)).to be true
    end

    it "returns false for a very high version" do
      expect(GLFW.version_at_least?(99, 0)).to be false
    end
  end

  describe ".time" do
    it "returns a positive float" do
      expect(GLFW.time).to be_a(Float)
      expect(GLFW.time).to be >= 0
    end
  end

  describe ".time=" do
    it "sets the time" do
      GLFW.time = 1.0
      expect(GLFW.time).to be >= 1.0
    end
  end

  describe ".on_error" do
    it "accepts a block without error" do
      expect { GLFW.on_error { |_code, _desc| } }.not_to raise_error
    end
  end

  describe ".poll_events" do
    it "does not raise" do
      expect { GLFW.poll_events }.not_to raise_error
    end
  end

  describe ".post_empty_event" do
    it "does not raise" do
      expect { GLFW.post_empty_event }.not_to raise_error
    end
  end

  describe ".platform" do
    it "reflects whether the loaded GLFW runtime supports platform queries" do
      if GLFW.version_at_least?(3, 4)
        platform = GLFW.platform
        expect(%i[win32 cocoa wayland x11 null]).to include(platform)
      else
        expect { GLFW.platform }.to raise_error(GLFW::NotSupportedError, /glfwGetPlatform requires GLFW 3\.4\+/)
      end
    end
  end

  describe ".register_callback and .unregister_callbacks" do
    it "manages callbacks" do
      dummy_handle = FFI::MemoryPointer.new(:int)
      cb = proc {}
      GLFW.register_callback(:test, dummy_handle, cb)
      GLFW.unregister_callbacks(dummy_handle)
    end
  end
end
