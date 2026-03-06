# frozen_string_literal: true

module GLFW
  class Error < StandardError; end
  class LibraryNotFoundError < Error; end
  class InitError < Error; end
  class NotSupportedError < Error; end

  class APIError < Error
    attr_reader :code

    def initialize(code, message)
      @code = code
      super("[GLFW #{error_name(code)}] #{message}")
    end

    private

    def error_name(code)
      ERROR_CODE_NAMES[code] || "0x#{code.to_s(16).rjust(8, '0')}"
    end
  end

  ERROR_CODE_NAMES = {
    0x00010001 => "NOT_INITIALIZED",
    0x00010002 => "NO_CURRENT_CONTEXT",
    0x00010003 => "INVALID_ENUM",
    0x00010004 => "INVALID_VALUE",
    0x00010005 => "OUT_OF_MEMORY",
    0x00010006 => "API_UNAVAILABLE",
    0x00010007 => "VERSION_UNAVAILABLE",
    0x00010008 => "PLATFORM_ERROR",
    0x00010009 => "FORMAT_UNAVAILABLE",
    0x0001000A => "NO_WINDOW_CONTEXT",
    0x0001000B => "CURSOR_UNAVAILABLE",
    0x0001000C => "FEATURE_UNAVAILABLE",
    0x0001000D => "FEATURE_UNIMPLEMENTED",
    0x0001000E => "PLATFORM_UNAVAILABLE"
  }.freeze

  class NotInitializedError < APIError; end
  class NoCurrentContextError < APIError; end
  class InvalidEnumError < APIError; end
  class InvalidValueError < APIError; end
  class OutOfMemoryError < APIError; end
  class APIUnavailableError < APIError; end
  class VersionUnavailableError < APIError; end
  class PlatformError < APIError; end
  class FormatUnavailableError < APIError; end
  class NoWindowContextError < APIError; end
  class CursorUnavailableError < APIError; end
  class FeatureUnavailableError < APIError; end
  class FeatureUnimplementedError < APIError; end
  class PlatformUnavailableError < APIError; end

  ERROR_CLASS_MAP = {
    0x00010001 => NotInitializedError,
    0x00010002 => NoCurrentContextError,
    0x00010003 => InvalidEnumError,
    0x00010004 => InvalidValueError,
    0x00010005 => OutOfMemoryError,
    0x00010006 => APIUnavailableError,
    0x00010007 => VersionUnavailableError,
    0x00010008 => PlatformError,
    0x00010009 => FormatUnavailableError,
    0x0001000A => NoWindowContextError,
    0x0001000B => CursorUnavailableError,
    0x0001000C => FeatureUnavailableError,
    0x0001000D => FeatureUnimplementedError,
    0x0001000E => PlatformUnavailableError
  }.freeze
end
