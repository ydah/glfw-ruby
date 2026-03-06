# frozen_string_literal: true

RSpec.describe GLFW::Cursor do
  describe ".standard" do
    it "creates a standard cursor" do
      cursor = described_class.standard(GLFW::GLFW_ARROW_CURSOR)
      expect(cursor.handle).not_to be_null
      cursor.destroy
    end
  end

  describe ".create" do
    it "creates a custom cursor from an image" do
      data = "\xFF\xFF\xFF\xFF" * (16 * 16)
      image = GLFW::Image.from_rgba(16, 16, data)
      cursor = described_class.create(image, 0, 0)
      expect(cursor.handle).not_to be_null
      cursor.destroy
    end
  end

  describe "#destroy" do
    it "destroys the cursor and sets handle to nil" do
      cursor = described_class.standard(GLFW::GLFW_ARROW_CURSOR)
      cursor.destroy
      expect(cursor.handle).to be_nil
    end
  end
end
