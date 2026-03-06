# frozen_string_literal: true

module GLFW
  class Window
    HINT_MAP = {
      resizable: GLFW_RESIZABLE,
      visible: GLFW_VISIBLE,
      decorated: GLFW_DECORATED,
      focused: GLFW_FOCUSED,
      auto_iconify: GLFW_AUTO_ICONIFY,
      floating: GLFW_FLOATING,
      maximized: GLFW_MAXIMIZED,
      center_cursor: GLFW_CENTER_CURSOR,
      transparent_framebuffer: GLFW_TRANSPARENT_FRAMEBUFFER,
      focus_on_show: GLFW_FOCUS_ON_SHOW,
      scale_to_monitor: GLFW_SCALE_TO_MONITOR,
      mouse_passthrough: GLFW_MOUSE_PASSTHROUGH,
      samples: GLFW_SAMPLES,
      refresh_rate: GLFW_REFRESH_RATE,
      stereo: GLFW_STEREO,
      srgb_capable: GLFW_SRGB_CAPABLE,
      doublebuffer: GLFW_DOUBLEBUFFER,
      client_api: GLFW_CLIENT_API,
      context_version_major: GLFW_CONTEXT_VERSION_MAJOR,
      context_version_minor: GLFW_CONTEXT_VERSION_MINOR,
      context_robustness: GLFW_CONTEXT_ROBUSTNESS,
      opengl_forward_compat: GLFW_OPENGL_FORWARD_COMPAT,
      opengl_debug_context: GLFW_OPENGL_DEBUG_CONTEXT,
      context_release_behavior: GLFW_CONTEXT_RELEASE_BEHAVIOR,
      context_no_error: GLFW_CONTEXT_NO_ERROR,
      context_creation_api: GLFW_CONTEXT_CREATION_API,
      red_bits: GLFW_RED_BITS,
      green_bits: GLFW_GREEN_BITS,
      blue_bits: GLFW_BLUE_BITS,
      alpha_bits: GLFW_ALPHA_BITS,
      depth_bits: GLFW_DEPTH_BITS,
      stencil_bits: GLFW_STENCIL_BITS,
      opengl_profile: GLFW_OPENGL_PROFILE
    }.freeze

    PROFILE_MAP = {
      any: GLFW_OPENGL_ANY_PROFILE,
      core: GLFW_OPENGL_CORE_PROFILE,
      compat: GLFW_OPENGL_COMPAT_PROFILE
    }.freeze

    attr_reader :handle

    def initialize(width, height, title, monitor: nil, share: nil, **hints)
      API.glfwDefaultWindowHints

      hints.each do |key, value|
        hint_const = HINT_MAP[key]
        raise ArgumentError, "Unknown hint: #{key}" unless hint_const

        if key == :opengl_profile && value.is_a?(Symbol)
          value = PROFILE_MAP[value] || raise(ArgumentError, "Unknown profile: #{value}")
        elsif value == true
          value = GLFW_TRUE
        elsif value == false
          value = GLFW_FALSE
        end

        API.glfwWindowHint(hint_const, value)
      end

      monitor_handle = monitor&.handle
      share_handle = share&.handle

      @handle = API.glfwCreateWindow(width, height, title, monitor_handle, share_handle)
      raise GLFW::Error, "Failed to create GLFW window" if @handle.null?

      @title = title
      @callbacks = {}
      GLFW.register_window(self)
    end

    def destroy
      GLFW.unregister_callbacks(@handle)
      GLFW.unregister_window(self)
      API.glfwDestroyWindow(@handle)
      @handle = nil
    end

    def title
      if GLFW.version_at_least?(3, 4)
        API.glfwGetWindowTitle(@handle)
      else
        @title
      end
    end

    def title=(t)
      @title = t
      API.glfwSetWindowTitle(@handle, t)
    end

    def size
      w = FFI::MemoryPointer.new(:int)
      h = FFI::MemoryPointer.new(:int)
      API.glfwGetWindowSize(@handle, w, h)
      [w.read_int, h.read_int]
    end

    def size=(wh)
      API.glfwSetWindowSize(@handle, wh[0], wh[1])
    end

    def position
      x = FFI::MemoryPointer.new(:int)
      y = FFI::MemoryPointer.new(:int)
      API.glfwGetWindowPos(@handle, x, y)
      [x.read_int, y.read_int]
    end

    def position=(xy)
      API.glfwSetWindowPos(@handle, xy[0], xy[1])
    end

    def framebuffer_size
      w = FFI::MemoryPointer.new(:int)
      h = FFI::MemoryPointer.new(:int)
      API.glfwGetFramebufferSize(@handle, w, h)
      [w.read_int, h.read_int]
    end

    def content_scale
      x = FFI::MemoryPointer.new(:float)
      y = FFI::MemoryPointer.new(:float)
      API.glfwGetWindowContentScale(@handle, x, y)
      [x.read_float, y.read_float]
    end

    def frame_size
      l = FFI::MemoryPointer.new(:int)
      t = FFI::MemoryPointer.new(:int)
      r = FFI::MemoryPointer.new(:int)
      b = FFI::MemoryPointer.new(:int)
      API.glfwGetWindowFrameSize(@handle, l, t, r, b)
      { left: l.read_int, top: t.read_int, right: r.read_int, bottom: b.read_int }
    end

    def opacity
      API.glfwGetWindowOpacity(@handle)
    end

    def opacity=(val)
      API.glfwSetWindowOpacity(@handle, val.to_f)
    end

    def should_close?
      API.glfwWindowShouldClose(@handle) == GLFW_TRUE
    end

    def should_close=(val)
      API.glfwSetWindowShouldClose(@handle, val ? GLFW_TRUE : GLFW_FALSE)
    end

    def focused?
      API.glfwGetWindowAttrib(@handle, GLFW_FOCUSED) == GLFW_TRUE
    end

    def iconified?
      API.glfwGetWindowAttrib(@handle, GLFW_ICONIFIED) == GLFW_TRUE
    end

    def maximized?
      API.glfwGetWindowAttrib(@handle, GLFW_MAXIMIZED) == GLFW_TRUE
    end

    def visible?
      API.glfwGetWindowAttrib(@handle, GLFW_VISIBLE) == GLFW_TRUE
    end

    def hovered?
      API.glfwGetWindowAttrib(@handle, GLFW_HOVERED) == GLFW_TRUE
    end

    def transparent_framebuffer?
      API.glfwGetWindowAttrib(@handle, GLFW_TRANSPARENT_FRAMEBUFFER) == GLFW_TRUE
    end

    def iconify
      API.glfwIconifyWindow(@handle)
    end

    def restore
      API.glfwRestoreWindow(@handle)
    end

    def maximize
      API.glfwMaximizeWindow(@handle)
    end

    def show
      API.glfwShowWindow(@handle)
    end

    def hide
      API.glfwHideWindow(@handle)
    end

    def focus
      API.glfwFocusWindow(@handle)
    end

    def request_attention
      API.glfwRequestWindowAttention(@handle)
    end

    def swap_buffers
      API.glfwSwapBuffers(@handle)
    end

    def make_context_current
      API.glfwMakeContextCurrent(@handle)
    end

    def set_size_limits(min_w, min_h, max_w, max_h)
      API.glfwSetWindowSizeLimits(@handle, min_w, min_h, max_w, max_h)
    end

    def set_aspect_ratio(numer, denom)
      API.glfwSetWindowAspectRatio(@handle, numer, denom)
    end

    def monitor
      ptr = API.glfwGetWindowMonitor(@handle)
      return nil if ptr.null?

      Monitor.new(ptr)
    end

    def set_fullscreen(monitor, width, height, refresh_rate: GLFW_DONT_CARE)
      API.glfwSetWindowMonitor(@handle, monitor.handle, 0, 0, width, height, refresh_rate)
    end

    def set_windowed(x, y, width, height)
      API.glfwSetWindowMonitor(@handle, nil, x, y, width, height, GLFW_DONT_CARE)
    end

    def get_attrib(attrib)
      API.glfwGetWindowAttrib(@handle, attrib)
    end

    def set_attrib(attrib, value)
      API.glfwSetWindowAttrib(@handle, attrib, value)
    end

    def decorated?
      get_attrib(GLFW_DECORATED) == GLFW_TRUE
    end

    def resizable?
      get_attrib(GLFW_RESIZABLE) == GLFW_TRUE
    end

    def floating?
      get_attrib(GLFW_FLOATING) == GLFW_TRUE
    end

    def auto_iconify?
      get_attrib(GLFW_AUTO_ICONIFY) == GLFW_TRUE
    end

    def focus_on_show?
      get_attrib(GLFW_FOCUS_ON_SHOW) == GLFW_TRUE
    end

    def mouse_passthrough?
      get_attrib(GLFW_MOUSE_PASSTHROUGH) == GLFW_TRUE
    end

    def set_icon(images)
      count = images.size
      structs_ptr = FFI::MemoryPointer.new(API::GLFWimage, count)
      images.each_with_index do |img, i|
        s = img.to_struct
        structs_ptr.put_bytes(i * API::GLFWimage.size, s.pointer.read_bytes(API::GLFWimage.size))
      end
      API.glfwSetWindowIcon(@handle, count, structs_ptr)
    end

    def clear_icon
      API.glfwSetWindowIcon(@handle, 0, nil)
    end

    def cursor=(cursor)
      API.glfwSetCursor(@handle, cursor&.handle)
    end

    def cursor_pos
      x = FFI::MemoryPointer.new(:double)
      y = FFI::MemoryPointer.new(:double)
      API.glfwGetCursorPos(@handle, x, y)
      [x.read_double, y.read_double]
    end

    def cursor_pos=(xy)
      API.glfwSetCursorPos(@handle, xy[0].to_f, xy[1].to_f)
    end

    def key(key_code)
      val = API.glfwGetKey(@handle, key_code)
      ACTION_MAP[val] || val
    end

    def mouse_button(button)
      val = API.glfwGetMouseButton(@handle, button)
      ACTION_MAP[val] || val
    end

    def input_mode(mode)
      API.glfwGetInputMode(@handle, mode)
    end

    def set_input_mode(mode, value)
      API.glfwSetInputMode(@handle, mode, value)
    end

    # Callbacks
    def on_key(&block)
      cb = proc { |_win_ptr, key, scancode, action, mods|
        block.call(self, key, scancode, ACTION_MAP[action] || action, mods)
      }
      register_and_set(:key, cb) { |c| API.glfwSetKeyCallback(@handle, c) }
    end

    def on_char(&block)
      cb = proc { |_win_ptr, codepoint|
        block.call(self, codepoint)
      }
      register_and_set(:char, cb) { |c| API.glfwSetCharCallback(@handle, c) }
    end

    def on_mouse_button(&block)
      cb = proc { |_win_ptr, button, action, mods|
        block.call(self, button, ACTION_MAP[action] || action, mods)
      }
      register_and_set(:mouse_button, cb) { |c| API.glfwSetMouseButtonCallback(@handle, c) }
    end

    def on_cursor_pos(&block)
      cb = proc { |_win_ptr, x, y|
        block.call(self, x, y)
      }
      register_and_set(:cursor_pos, cb) { |c| API.glfwSetCursorPosCallback(@handle, c) }
    end

    def on_cursor_enter(&block)
      cb = proc { |_win_ptr, entered|
        block.call(self, entered == GLFW_TRUE)
      }
      register_and_set(:cursor_enter, cb) { |c| API.glfwSetCursorEnterCallback(@handle, c) }
    end

    def on_scroll(&block)
      cb = proc { |_win_ptr, xoffset, yoffset|
        block.call(self, xoffset, yoffset)
      }
      register_and_set(:scroll, cb) { |c| API.glfwSetScrollCallback(@handle, c) }
    end

    def on_drop(&block)
      cb = proc { |_win_ptr, count, paths_ptr|
        paths = count.times.map { |i| paths_ptr.get_pointer(i * FFI::Pointer.size).read_string }
        block.call(self, paths)
      }
      register_and_set(:drop, cb) { |c| API.glfwSetDropCallback(@handle, c) }
    end

    def on_resize(&block)
      cb = proc { |_win_ptr, width, height|
        block.call(self, width, height)
      }
      register_and_set(:resize, cb) { |c| API.glfwSetWindowSizeCallback(@handle, c) }
    end

    def on_close(&block)
      cb = proc { |_win_ptr|
        block.call(self)
      }
      register_and_set(:close, cb) { |c| API.glfwSetWindowCloseCallback(@handle, c) }
    end

    def on_refresh(&block)
      cb = proc { |_win_ptr|
        block.call(self)
      }
      register_and_set(:refresh, cb) { |c| API.glfwSetWindowRefreshCallback(@handle, c) }
    end

    def on_focus(&block)
      cb = proc { |_win_ptr, focused|
        block.call(self, focused == GLFW_TRUE)
      }
      register_and_set(:focus, cb) { |c| API.glfwSetWindowFocusCallback(@handle, c) }
    end

    def on_iconify(&block)
      cb = proc { |_win_ptr, iconified|
        block.call(self, iconified == GLFW_TRUE)
      }
      register_and_set(:iconify, cb) { |c| API.glfwSetWindowIconifyCallback(@handle, c) }
    end

    def on_maximize(&block)
      cb = proc { |_win_ptr, maximized|
        block.call(self, maximized == GLFW_TRUE)
      }
      register_and_set(:maximize, cb) { |c| API.glfwSetWindowMaximizeCallback(@handle, c) }
    end

    def on_framebuffer_resize(&block)
      cb = proc { |_win_ptr, width, height|
        block.call(self, width, height)
      }
      register_and_set(:framebuffer_resize, cb) { |c| API.glfwSetFramebufferSizeCallback(@handle, c) }
    end

    def on_content_scale(&block)
      cb = proc { |_win_ptr, xscale, yscale|
        block.call(self, xscale, yscale)
      }
      register_and_set(:content_scale, cb) { |c| API.glfwSetWindowContentScaleCallback(@handle, c) }
    end

    private

    def register_and_set(type, cb)
      GLFW.register_callback(type, @handle, cb)
      yield cb
    end
  end
end
