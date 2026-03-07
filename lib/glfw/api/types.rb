# frozen_string_literal: true

module GLFW
  module API
    extend FFI::Library

    typedef :pointer, :GLFWwindow
    typedef :pointer, :GLFWmonitor
    typedef :pointer, :GLFWcursor
    typedef :pointer, :GLFWglproc
    typedef :pointer, :GLFWvkproc

    callback :GLFWallocatefun, [:size_t, :pointer], :pointer
    callback :GLFWreallocatefun, [:pointer, :size_t, :pointer], :pointer
    callback :GLFWdeallocatefun, [:pointer, :pointer], :void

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
      layout :allocate, :GLFWallocatefun,
             :reallocate, :GLFWreallocatefun,
             :deallocate, :GLFWdeallocatefun,
             :user, :pointer

      def self.build(allocate:, reallocate:, deallocate:, user: nil)
        allocator = new
        allocator.allocate = allocate
        allocator.reallocate = reallocate
        allocator.deallocate = deallocate
        allocator[:user] = user
        allocator
      end

      def allocate=(callback)
        @allocate_callback = callback
        self[:allocate] = callback
      end

      def reallocate=(callback)
        @reallocate_callback = callback
        self[:reallocate] = callback
      end

      def deallocate=(callback)
        @deallocate_callback = callback
        self[:deallocate] = callback
      end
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
