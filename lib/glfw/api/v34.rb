# frozen_string_literal: true

module GLFW
  module API
    V34_FUNCTIONS = {
      glfwGetPlatform: [[], :int],
      glfwPlatformSupported: [[:int], :int],
      glfwGetWindowTitle: [[:GLFWwindow], :string],
      glfwInitAllocator: [[:pointer], :void],
      glfwInitVulkanLoader: [[:GLFWvkproc], :void]
    }.freeze

    def self.bind_v34_functions!
      V34_FUNCTIONS.each do |name, (args, ret)|
        attach_function name, args, ret
      rescue FFI::NotFoundError
        define_singleton_method(name) { |*_| raise GLFW::NotSupportedError, "#{name} requires GLFW 3.4+" }
      end
    end
  end
end
