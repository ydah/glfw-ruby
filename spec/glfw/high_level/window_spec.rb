# frozen_string_literal: true

RSpec.describe GLFW::Window do
  describe "HINT_MAP" do
    it "maps common hint names to GLFW constants" do
      expect(GLFW::Window::HINT_MAP[:resizable]).to eq(GLFW::GLFW_RESIZABLE)
      expect(GLFW::Window::HINT_MAP[:visible]).to eq(GLFW::GLFW_VISIBLE)
      expect(GLFW::Window::HINT_MAP[:decorated]).to eq(GLFW::GLFW_DECORATED)
      expect(GLFW::Window::HINT_MAP[:context_version_major]).to eq(GLFW::GLFW_CONTEXT_VERSION_MAJOR)
      expect(GLFW::Window::HINT_MAP[:opengl_profile]).to eq(GLFW::GLFW_OPENGL_PROFILE)
    end
  end

  describe "PROFILE_MAP" do
    it "maps profile symbols to GLFW constants" do
      expect(GLFW::Window::PROFILE_MAP[:any]).to eq(GLFW::GLFW_OPENGL_ANY_PROFILE)
      expect(GLFW::Window::PROFILE_MAP[:core]).to eq(GLFW::GLFW_OPENGL_CORE_PROFILE)
      expect(GLFW::Window::PROFILE_MAP[:compat]).to eq(GLFW::GLFW_OPENGL_COMPAT_PROFILE)
    end
  end

  describe "#initialize and #destroy" do
    it "creates and destroys a window" do
      window = described_class.new(640, 480, "Test", visible: false)
      expect(window.handle).not_to be_nil
      expect(window.handle).not_to be_null
      window.destroy
    end
  end

  context "with a window" do
    let(:window) { described_class.new(640, 480, "Test Window", visible: false) }

    after { window.destroy }

    describe "#title" do
      it "returns the window title" do
        expect(window.title).to eq("Test Window")
      end
    end

    describe "#title=" do
      it "sets the window title" do
        window.title = "New Title"
        expect(window.title).to eq("New Title")
      end
    end

    describe "#size" do
      it "returns the window size" do
        size = window.size
        expect(size).to be_an(Array)
        expect(size.length).to eq(2)
      end
    end

    describe "#position" do
      it "returns the window position" do
        pos = window.position
        expect(pos).to be_an(Array)
        expect(pos.length).to eq(2)
      end
    end

    describe "#framebuffer_size" do
      it "returns the framebuffer size" do
        fb = window.framebuffer_size
        expect(fb).to be_an(Array)
        expect(fb.length).to eq(2)
      end
    end

    describe "#content_scale" do
      it "returns content scale factors" do
        scale = window.content_scale
        expect(scale).to be_an(Array)
        expect(scale.length).to eq(2)
        expect(scale[0]).to be_a(Float)
        expect(scale[1]).to be_a(Float)
      end
    end

    describe "#frame_size" do
      it "returns the frame size as a hash" do
        frame = window.frame_size
        expect(frame).to be_a(Hash)
        expect(frame).to have_key(:left)
        expect(frame).to have_key(:top)
        expect(frame).to have_key(:right)
        expect(frame).to have_key(:bottom)
      end
    end

    describe "#opacity" do
      it "returns a float value" do
        expect(window.opacity).to be_a(Float)
      end
    end

    describe "#should_close?" do
      it "returns false by default" do
        expect(window.should_close?).to be false
      end
    end

    describe "#should_close=" do
      it "sets the should close flag" do
        window.should_close = true
        expect(window.should_close?).to be true
      end
    end

    describe "attribute queries" do
      it "reports decorated status" do
        expect(window.decorated?).to be(true).or be(false)
      end

      it "reports resizable status" do
        expect(window.resizable?).to be(true).or be(false)
      end

      it "reports floating status" do
        expect(window.floating?).to be(true).or be(false)
      end

      it "reports focus_on_show status" do
        expect(window.focus_on_show?).to be(true).or be(false)
      end
    end

    describe "#make_context_current" do
      it "makes the window context current" do
        expect { window.make_context_current }.not_to raise_error
      end
    end

    describe "#swap_buffers" do
      it "swaps buffers without error" do
        window.make_context_current
        expect { window.swap_buffers }.not_to raise_error
      end
    end

    describe "#cursor_pos" do
      it "returns cursor position as an array of two floats" do
        pos = window.cursor_pos
        expect(pos).to be_an(Array)
        expect(pos.length).to eq(2)
      end
    end

    describe "#key" do
      it "returns a key state" do
        state = window.key(GLFW::GLFW_KEY_ESCAPE)
        expect([:press, :release]).to include(state)
      end
    end

    describe "#mouse_button" do
      it "returns a mouse button state" do
        state = window.mouse_button(GLFW::GLFW_MOUSE_BUTTON_LEFT)
        expect([:press, :release]).to include(state)
      end
    end

    describe "callbacks" do
      it "registers a key callback without error" do
        expect { window.on_key { |_w, _k, _s, _a, _m| } }.not_to raise_error
      end

      it "registers a char callback without error" do
        expect { window.on_char { |_w, _c| } }.not_to raise_error
      end

      it "registers a mouse button callback without error" do
        expect { window.on_mouse_button { |_w, _b, _a, _m| } }.not_to raise_error
      end

      it "registers a cursor position callback without error" do
        expect { window.on_cursor_pos { |_w, _x, _y| } }.not_to raise_error
      end

      it "registers a scroll callback without error" do
        expect { window.on_scroll { |_w, _x, _y| } }.not_to raise_error
      end

      it "registers a resize callback without error" do
        expect { window.on_resize { |_w, _width, _h| } }.not_to raise_error
      end

      it "registers a close callback without error" do
        expect { window.on_close { |_w| } }.not_to raise_error
      end

      it "registers a focus callback without error" do
        expect { window.on_focus { |_w, _f| } }.not_to raise_error
      end

      it "registers a framebuffer resize callback without error" do
        expect { window.on_framebuffer_resize { |_w, _width, _h| } }.not_to raise_error
      end

      it "registers a content scale callback without error" do
        expect { window.on_content_scale { |_w, _x, _y| } }.not_to raise_error
      end
    end

    describe "hint-based creation" do
      it "raises ArgumentError for unknown hints" do
        expect {
          described_class.new(100, 100, "Test", nonexistent_hint: 42)
        }.to raise_error(ArgumentError, /Unknown hint/)
      end
    end
  end
end
