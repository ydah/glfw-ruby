# frozen_string_literal: true

module GLFW
  class Cursor
    attr_reader :handle

    def initialize(handle)
      @handle = handle
    end

    def self.create(image, xhot, yhot)
      img_struct = image.to_struct
      handle = API.glfwCreateCursor(img_struct, xhot, yhot)
      raise GLFW::Error, "Failed to create cursor" if handle.null?

      new(handle)
    end

    def self.standard(shape)
      handle = API.glfwCreateStandardCursor(shape)
      raise GLFW::Error, "Failed to create standard cursor" if handle.null?

      new(handle)
    end

    def destroy
      API.glfwDestroyCursor(@handle)
      @handle = nil
    end
  end
end
