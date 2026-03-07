# frozen_string_literal: true

module GLFW
  module API
    attach_function :glfwVulkanSupported, [], :int
    attach_function :glfwGetRequiredInstanceExtensions, [:pointer], :pointer
    attach_function :glfwGetInstanceProcAddress, [:pointer, :string], :GLFWvkproc
    attach_function :glfwGetPhysicalDevicePresentationSupport, [:pointer, :pointer, :uint32], :int
    attach_function :glfwCreateWindowSurface, [:pointer, :GLFWwindow, :pointer, :pointer], :int
  end
end
