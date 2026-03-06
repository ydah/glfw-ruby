# frozen_string_literal: true

module GLFW
  class Image
    attr_reader :width, :height, :pixels

    def initialize(width, height, pixels)
      @width = width
      @height = height
      @pixels = pixels
    end

    def self.from_rgba(width, height, data)
      pixels = FFI::MemoryPointer.new(:uchar, data.bytesize)
      pixels.put_bytes(0, data)
      new(width, height, pixels)
    end

    def to_struct
      img = API::GLFWimage.new
      img[:width] = @width
      img[:height] = @height
      img[:pixels] = @pixels
      img
    end
  end
end
