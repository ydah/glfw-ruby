# frozen_string_literal: true

module GLFW
  module API
    attach_function :glfwGetInputMode, [:GLFWwindow, :int], :int
    attach_function :glfwSetInputMode, [:GLFWwindow, :int, :int], :void
    attach_function :glfwRawMouseMotionSupported, [], :int
    attach_function :glfwGetKeyName, [:int, :int], :string
    attach_function :glfwGetKeyScancode, [:int], :int
    attach_function :glfwGetKey, [:GLFWwindow, :int], :int
    attach_function :glfwGetMouseButton, [:GLFWwindow, :int], :int
    attach_function :glfwGetCursorPos, [:GLFWwindow, :pointer, :pointer], :void
    attach_function :glfwSetCursorPos, [:GLFWwindow, :double, :double], :void
    attach_function :glfwCreateCursor, [:pointer, :int, :int], :GLFWcursor
    attach_function :glfwCreateStandardCursor, [:int], :GLFWcursor
    attach_function :glfwDestroyCursor, [:GLFWcursor], :void
    attach_function :glfwSetCursor, [:GLFWwindow, :GLFWcursor], :void
    attach_function :glfwSetKeyCallback, [:GLFWwindow, :GLFWkeyfun], :pointer
    attach_function :glfwSetCharCallback, [:GLFWwindow, :GLFWcharfun], :pointer
    attach_function :glfwSetCharModsCallback, [:GLFWwindow, :GLFWcharmodsfun], :pointer
    attach_function :glfwSetMouseButtonCallback, [:GLFWwindow, :GLFWmousebuttonfun], :pointer
    attach_function :glfwSetCursorPosCallback, [:GLFWwindow, :GLFWcursorposfun], :pointer
    attach_function :glfwSetCursorEnterCallback, [:GLFWwindow, :GLFWcursorenterfun], :pointer
    attach_function :glfwSetScrollCallback, [:GLFWwindow, :GLFWscrollfun], :pointer
    attach_function :glfwSetDropCallback, [:GLFWwindow, :GLFWdropfun], :pointer
    attach_function :glfwJoystickPresent, [:int], :int
    attach_function :glfwGetJoystickAxes, [:int, :pointer], :pointer
    attach_function :glfwGetJoystickButtons, [:int, :pointer], :pointer
    attach_function :glfwGetJoystickHats, [:int, :pointer], :pointer
    attach_function :glfwGetJoystickName, [:int], :string
    attach_function :glfwGetJoystickGUID, [:int], :string
    attach_function :glfwSetJoystickUserPointer, [:int, :pointer], :void
    attach_function :glfwGetJoystickUserPointer, [:int], :pointer
    attach_function :glfwJoystickIsGamepad, [:int], :int
    attach_function :glfwUpdateGamepadMappings, [:string], :int
    attach_function :glfwGetGamepadName, [:int], :string
    attach_function :glfwGetGamepadState, [:int, :pointer], :int
    attach_function :glfwSetClipboardString, [:GLFWwindow, :string], :void
    attach_function :glfwGetClipboardString, [:GLFWwindow], :string
    attach_function :glfwGetTime, [], :double
    attach_function :glfwSetTime, [:double], :void
    attach_function :glfwGetTimerValue, [], :uint64
    attach_function :glfwGetTimerFrequency, [], :uint64
    attach_function :glfwSetJoystickCallback, [:GLFWjoystickfun], :pointer
  end
end
