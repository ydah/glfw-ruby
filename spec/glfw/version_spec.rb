# frozen_string_literal: true

RSpec.describe "GLFW::VERSION" do
  it "has a version number" do
    expect(GLFW::VERSION).not_to be_nil
  end

  it "is a valid semver string" do
    expect(GLFW::VERSION).to match(/\A\d+\.\d+\.\d+\z/)
  end
end
