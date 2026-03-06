# frozen_string_literal: true

module GLFW
  module API
    extend FFI::Library

    typedef :pointer, :GLFWwindow
    typedef :pointer, :GLFWmonitor
    typedef :pointer, :GLFWcursor

    class GLFWvidmode < FFI::Struct
      layout :width, :int,
             :height, :int,
             :redBits, :int,
             :greenBits, :int,
             :blueBits, :int,
             :refreshRate, :int
    end

    class GLFWgammaramp < FFI::Struct
      layout :red, :pointer,
             :green, :pointer,
             :blue, :pointer,
             :size, :uint
    end

    class GLFWimage < FFI::Struct
      layout :width, :int,
             :height, :int,
             :pixels, :pointer
    end

    class GLFWgamepadstate < FFI::Struct
      layout :buttons, [:uchar, 15],
             :axes, [:float, 6]
    end

    class GLFWallocator < FFI::Struct
      layout :allocate, :pointer,
             :reallocate, :pointer,
             :deallocate, :pointer,
             :user, :pointer
    end

    callback :GLFWerrorfun, [:int, :string], :void
    callback :GLFWwindowposfun, [:GLFWwindow, :int, :int], :void
    callback :GLFWwindowsizefun, [:GLFWwindow, :int, :int], :void
    callback :GLFWwindowclosefun, [:GLFWwindow], :void
    callback :GLFWwindowrefreshfun, [:GLFWwindow], :void
    callback :GLFWwindowfocusfun, [:GLFWwindow, :int], :void
    callback :GLFWwindowiconifyfun, [:GLFWwindow, :int], :void
    callback :GLFWwindowmaximizefun, [:GLFWwindow, :int], :void
    callback :GLFWframebuffersizefun, [:GLFWwindow, :int, :int], :void
    callback :GLFWwindowcontentscalefun, [:GLFWwindow, :float, :float], :void
    callback :GLFWmousebuttonfun, [:GLFWwindow, :int, :int, :int], :void
    callback :GLFWcursorposfun, [:GLFWwindow, :double, :double], :void
    callback :GLFWcursorenterfun, [:GLFWwindow, :int], :void
    callback :GLFWscrollfun, [:GLFWwindow, :double, :double], :void
    callback :GLFWkeyfun, [:GLFWwindow, :int, :int, :int, :int], :void
    callback :GLFWcharfun, [:GLFWwindow, :uint], :void
    callback :GLFWcharmodsfun, [:GLFWwindow, :uint, :int], :void
    callback :GLFWdropfun, [:GLFWwindow, :int, :pointer], :void
    callback :GLFWmonitorfun, [:GLFWmonitor, :int], :void
    callback :GLFWjoystickfun, [:int, :int], :void
  end
end
