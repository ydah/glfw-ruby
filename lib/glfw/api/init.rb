# frozen_string_literal: true

module GLFW
  module API
    attach_function :glfwInit, [], :int
    attach_function :glfwTerminate, [], :void
    attach_function :glfwInitHint, [:int, :int], :void
    attach_function :glfwGetVersion, [:pointer, :pointer, :pointer], :void
    attach_function :glfwGetVersionString, [], :string
    attach_function :glfwGetError, [:pointer], :int
    attach_function :glfwSetErrorCallback, [:GLFWerrorfun], :pointer
  end
end
