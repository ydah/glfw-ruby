# frozen_string_literal: true

module GLFW
  module API
    attach_function :glfwDefaultWindowHints, [], :void
    attach_function :glfwWindowHint, [:int, :int], :void
    attach_function :glfwWindowHintString, [:int, :string], :void
    attach_function :glfwCreateWindow, [:int, :int, :string, :GLFWmonitor, :GLFWwindow], :GLFWwindow
    attach_function :glfwDestroyWindow, [:GLFWwindow], :void
    attach_function :glfwWindowShouldClose, [:GLFWwindow], :int
    attach_function :glfwSetWindowShouldClose, [:GLFWwindow, :int], :void
    attach_function :glfwSetWindowTitle, [:GLFWwindow, :string], :void
    attach_function :glfwSetWindowIcon, [:GLFWwindow, :int, :pointer], :void
    attach_function :glfwGetWindowPos, [:GLFWwindow, :pointer, :pointer], :void
    attach_function :glfwSetWindowPos, [:GLFWwindow, :int, :int], :void
    attach_function :glfwGetWindowSize, [:GLFWwindow, :pointer, :pointer], :void
    attach_function :glfwSetWindowSize, [:GLFWwindow, :int, :int], :void
    attach_function :glfwSetWindowSizeLimits, [:GLFWwindow, :int, :int, :int, :int], :void
    attach_function :glfwSetWindowAspectRatio, [:GLFWwindow, :int, :int], :void
    attach_function :glfwGetFramebufferSize, [:GLFWwindow, :pointer, :pointer], :void
    attach_function :glfwGetWindowFrameSize, [:GLFWwindow, :pointer, :pointer, :pointer, :pointer], :void
    attach_function :glfwGetWindowContentScale, [:GLFWwindow, :pointer, :pointer], :void
    attach_function :glfwGetWindowOpacity, [:GLFWwindow], :float
    attach_function :glfwSetWindowOpacity, [:GLFWwindow, :float], :void
    attach_function :glfwIconifyWindow, [:GLFWwindow], :void
    attach_function :glfwRestoreWindow, [:GLFWwindow], :void
    attach_function :glfwMaximizeWindow, [:GLFWwindow], :void
    attach_function :glfwShowWindow, [:GLFWwindow], :void
    attach_function :glfwHideWindow, [:GLFWwindow], :void
    attach_function :glfwFocusWindow, [:GLFWwindow], :void
    attach_function :glfwRequestWindowAttention, [:GLFWwindow], :void
    attach_function :glfwGetWindowMonitor, [:GLFWwindow], :GLFWmonitor
    attach_function :glfwSetWindowMonitor, [:GLFWwindow, :GLFWmonitor, :int, :int, :int, :int, :int], :void
    attach_function :glfwGetWindowAttrib, [:GLFWwindow, :int], :int
    attach_function :glfwSetWindowAttrib, [:GLFWwindow, :int, :int], :void
    attach_function :glfwSetWindowUserPointer, [:GLFWwindow, :pointer], :void
    attach_function :glfwGetWindowUserPointer, [:GLFWwindow], :pointer
    attach_function :glfwSetWindowPosCallback, [:GLFWwindow, :GLFWwindowposfun], :pointer
    attach_function :glfwSetWindowSizeCallback, [:GLFWwindow, :GLFWwindowsizefun], :pointer
    attach_function :glfwSetWindowCloseCallback, [:GLFWwindow, :GLFWwindowclosefun], :pointer
    attach_function :glfwSetWindowRefreshCallback, [:GLFWwindow, :GLFWwindowrefreshfun], :pointer
    attach_function :glfwSetWindowFocusCallback, [:GLFWwindow, :GLFWwindowfocusfun], :pointer
    attach_function :glfwSetWindowIconifyCallback, [:GLFWwindow, :GLFWwindowiconifyfun], :pointer
    attach_function :glfwSetWindowMaximizeCallback, [:GLFWwindow, :GLFWwindowmaximizefun], :pointer
    attach_function :glfwSetFramebufferSizeCallback, [:GLFWwindow, :GLFWframebuffersizefun], :pointer
    attach_function :glfwSetWindowContentScaleCallback, [:GLFWwindow, :GLFWwindowcontentscalefun], :pointer
    attach_function :glfwPollEvents, [], :void
    attach_function :glfwWaitEvents, [], :void
    attach_function :glfwWaitEventsTimeout, [:double], :void
    attach_function :glfwPostEmptyEvent, [], :void
    attach_function :glfwSwapBuffers, [:GLFWwindow], :void
  end
end
