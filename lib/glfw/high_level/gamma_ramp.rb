# frozen_string_literal: true

module GLFW
  class GammaRamp
    attr_reader :red, :green, :blue, :size

    def initialize(red, green, blue, size)
      @red = red
      @green = green
      @blue = blue
      @size = size
    end

    def self.from_struct(ptr)
      struct = API::GLFWgammaramp.new(ptr)
      size = struct[:size]
      red = struct[:red].read_array_of_uint16(size)
      green = struct[:green].read_array_of_uint16(size)
      blue = struct[:blue].read_array_of_uint16(size)
      new(red, green, blue, size)
    end

    def to_struct
      ramp = API::GLFWgammaramp.new
      ramp[:size] = @size
      ramp[:red] = FFI::MemoryPointer.new(:uint16, @size).tap { |p| p.write_array_of_uint16(@red) }
      ramp[:green] = FFI::MemoryPointer.new(:uint16, @size).tap { |p| p.write_array_of_uint16(@green) }
      ramp[:blue] = FFI::MemoryPointer.new(:uint16, @size).tap { |p| p.write_array_of_uint16(@blue) }
      ramp
    end
  end
end
