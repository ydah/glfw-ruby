# frozen_string_literal: true

RSpec.describe GLFW::Monitor do
  describe ".all" do
    it "returns an array of monitors" do
      monitors = described_class.all
      expect(monitors).to be_an(Array)
      monitors.each { |m| expect(m).to be_a(described_class) }
    end
  end

  describe ".primary" do
    it "returns a Monitor or nil" do
      primary = described_class.primary
      expect(primary).to be_a(described_class).or be_nil
    end
  end

  context "with primary monitor" do
    let(:monitor) { described_class.primary }

    before { skip "No primary monitor available" unless monitor }

    describe "#name" do
      it "returns a non-empty string" do
        expect(monitor.name).to be_a(String)
        expect(monitor.name).not_to be_empty
      end
    end

    describe "#position" do
      it "returns [x, y]" do
        pos = monitor.position
        expect(pos).to be_an(Array)
        expect(pos.length).to eq(2)
      end
    end

    describe "#workarea" do
      it "returns a hash with x, y, width, height" do
        wa = monitor.workarea
        expect(wa).to be_a(Hash)
        expect(wa).to have_key(:x)
        expect(wa).to have_key(:y)
        expect(wa).to have_key(:width)
        expect(wa).to have_key(:height)
      end
    end

    describe "#physical_size" do
      it "returns [width_mm, height_mm]" do
        ps = monitor.physical_size
        expect(ps).to be_an(Array)
        expect(ps.length).to eq(2)
      end
    end

    describe "#content_scale" do
      it "returns [xscale, yscale]" do
        cs = monitor.content_scale
        expect(cs).to be_an(Array)
        expect(cs.length).to eq(2)
        expect(cs[0]).to be_a(Float)
      end
    end

    describe "#video_modes" do
      it "returns an array of VideoMode" do
        modes = monitor.video_modes
        expect(modes).to be_an(Array)
        modes.each { |m| expect(m).to be_a(GLFW::VideoMode) }
      end
    end

    describe "#current_video_mode" do
      it "returns a VideoMode" do
        mode = monitor.current_video_mode
        expect(mode).to be_a(GLFW::VideoMode)
        expect(mode.width).to be > 0
        expect(mode.height).to be > 0
      end
    end
  end
end
