# frozen_string_literal: true

RSpec.describe GLFW::Loader do
  describe ".detect_platform" do
    it "returns a valid platform symbol" do
      platform = GLFW::Loader.detect_platform
      expect(%i[linux darwin windows]).to include(platform)
    end
  end

  describe "SEARCH_PATHS" do
    it "defines paths for all platforms" do
      expect(GLFW::Loader::SEARCH_PATHS).to have_key(:linux)
      expect(GLFW::Loader::SEARCH_PATHS).to have_key(:darwin)
      expect(GLFW::Loader::SEARCH_PATHS).to have_key(:windows)
    end

    it "has non-empty paths for each platform" do
      GLFW::Loader::SEARCH_PATHS.each_value do |paths|
        expect(paths).not_to be_empty
      end
    end
  end

  describe ".load!" do
    it "returns a library path" do
      path = GLFW::Loader.load!
      expect(path).to be_a(String)
      expect(path).not_to be_empty
    end
  end
end
