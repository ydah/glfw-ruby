# frozen_string_literal: true

module GLFW
  class VideoMode
    attr_reader :width, :height, :red_bits, :green_bits, :blue_bits, :refresh_rate

    def initialize(width, height, red_bits, green_bits, blue_bits, refresh_rate)
      @width = width
      @height = height
      @red_bits = red_bits
      @green_bits = green_bits
      @blue_bits = blue_bits
      @refresh_rate = refresh_rate
    end

    def self.from_struct(struct)
      new(struct[:width], struct[:height], struct[:redBits],
          struct[:greenBits], struct[:blueBits], struct[:refreshRate])
    end

    def ==(other)
      other.is_a?(VideoMode) &&
        width == other.width && height == other.height &&
        red_bits == other.red_bits && green_bits == other.green_bits &&
        blue_bits == other.blue_bits && refresh_rate == other.refresh_rate
    end

    def to_s
      "#{width}x#{height}@#{refresh_rate}Hz (#{red_bits}/#{green_bits}/#{blue_bits})"
    end
  end
end
