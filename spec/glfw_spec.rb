# frozen_string_literal: true

RSpec.describe Glfw do
  it "has a version number" do
    expect(Glfw::VERSION).not_to be nil
  end

  it "does something useful" do
    expect(false).to eq(true)
  end
end
