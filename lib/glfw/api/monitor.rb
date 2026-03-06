# frozen_string_literal: true

module GLFW
  module API
    attach_function :glfwGetMonitors, [:pointer], :pointer
    attach_function :glfwGetPrimaryMonitor, [], :GLFWmonitor
    attach_function :glfwGetMonitorPos, [:GLFWmonitor, :pointer, :pointer], :void
    attach_function :glfwGetMonitorWorkarea, [:GLFWmonitor, :pointer, :pointer, :pointer, :pointer], :void
    attach_function :glfwGetMonitorPhysicalSize, [:GLFWmonitor, :pointer, :pointer], :void
    attach_function :glfwGetMonitorContentScale, [:GLFWmonitor, :pointer, :pointer], :void
    attach_function :glfwGetMonitorName, [:GLFWmonitor], :string
    attach_function :glfwSetMonitorUserPointer, [:GLFWmonitor, :pointer], :void
    attach_function :glfwGetMonitorUserPointer, [:GLFWmonitor], :pointer
    attach_function :glfwSetMonitorCallback, [:GLFWmonitorfun], :pointer
    attach_function :glfwGetVideoModes, [:GLFWmonitor, :pointer], :pointer
    attach_function :glfwGetVideoMode, [:GLFWmonitor], :pointer
    attach_function :glfwSetGamma, [:GLFWmonitor, :float], :void
    attach_function :glfwGetGammaRamp, [:GLFWmonitor], :pointer
    attach_function :glfwSetGammaRamp, [:GLFWmonitor, :pointer], :void
  end
end
