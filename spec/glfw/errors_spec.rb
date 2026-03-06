# frozen_string_literal: true

RSpec.describe GLFW::Error do
  it "is a StandardError subclass" do
    expect(GLFW::Error).to be < StandardError
  end
end

RSpec.describe GLFW::LibraryNotFoundError do
  it "is a GLFW::Error subclass" do
    expect(GLFW::LibraryNotFoundError).to be < GLFW::Error
  end
end

RSpec.describe GLFW::InitError do
  it "is a GLFW::Error subclass" do
    expect(GLFW::InitError).to be < GLFW::Error
  end
end

RSpec.describe GLFW::NotSupportedError do
  it "is a GLFW::Error subclass" do
    expect(GLFW::NotSupportedError).to be < GLFW::Error
  end
end

RSpec.describe GLFW::APIError do
  it "is a GLFW::Error subclass" do
    expect(GLFW::APIError).to be < GLFW::Error
  end

  it "stores the error code" do
    error = GLFW::APIError.new(0x00010001, "test error")
    expect(error.code).to eq(0x00010001)
  end

  it "formats the message with error name" do
    error = GLFW::APIError.new(0x00010001, "test error")
    expect(error.message).to eq("[GLFW NOT_INITIALIZED] test error")
  end

  it "formats unknown error codes as hex" do
    error = GLFW::APIError.new(0xDEADBEEF, "unknown")
    expect(error.message).to eq("[GLFW 0xdeadbeef] unknown")
  end
end

RSpec.describe "GLFW error class hierarchy" do
  {
    GLFW::NotInitializedError => 0x00010001,
    GLFW::NoCurrentContextError => 0x00010002,
    GLFW::InvalidEnumError => 0x00010003,
    GLFW::InvalidValueError => 0x00010004,
    GLFW::OutOfMemoryError => 0x00010005,
    GLFW::APIUnavailableError => 0x00010006,
    GLFW::VersionUnavailableError => 0x00010007,
    GLFW::PlatformError => 0x00010008,
    GLFW::FormatUnavailableError => 0x00010009,
    GLFW::NoWindowContextError => 0x0001000A,
    GLFW::CursorUnavailableError => 0x0001000B,
    GLFW::FeatureUnavailableError => 0x0001000C,
    GLFW::FeatureUnimplementedError => 0x0001000D,
    GLFW::PlatformUnavailableError => 0x0001000E
  }.each do |klass, code|
    it "#{klass} is an APIError subclass and maps to code 0x#{code.to_s(16)}" do
      expect(klass).to be < GLFW::APIError
      expect(GLFW::ERROR_CLASS_MAP[code]).to eq(klass)
    end
  end
end
