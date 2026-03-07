# frozen_string_literal: true

module GLFW
  module API
    attach_function :glfwMakeContextCurrent, [:GLFWwindow], :void
    attach_function :glfwGetCurrentContext, [], :GLFWwindow
    attach_function :glfwSwapInterval, [:int], :void
    attach_function :glfwExtensionSupported, [:string], :int
    attach_function :glfwGetProcAddress, [:string], :GLFWglproc
  end
end
