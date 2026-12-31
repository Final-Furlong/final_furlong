RSpec.describe Current do
  describe "#attribute access" do
    it "returns the current user" do
      described_class.user = user
      expect(described_class.user).to eq(user)
    end

    it "returns the current stable" do
      described_class.user = user
      expect(described_class.stable).to eq(stable)
    end

    it "returns the current request_id" do
      described_class.request_id = "req-123"
      expect(described_class.request_id).to eq("req-123")
    end

    it "returns the current user_agent" do
      described_class.user_agent = "Mozilla/5.0"
      expect(described_class.user_agent).to eq("Mozilla/5.0")
    end

    it "returns the current ip_address" do
      described_class.ip_address = "192.168.1.1"
      expect(described_class.ip_address).to eq("192.168.1.1")
    end

    it "returns nil for unset attributes" do
      expect(described_class).to have_attributes(
        user: nil,
        stable: nil,
        request_id: nil,
        user_agent: nil,
        ip_address: nil
      )
    end
  end

  describe "#user=" do
    it "sets the user" do
      described_class.user = user
      expect(described_class.user).to eq(user)
    end

    it "sets the stable from the user" do
      described_class.user = user
      expect(described_class.stable).to eq(stable)
    end

    it "sets Time.zone from user.setting.time_zone" do
      Time.use_zone "UTC" do
        zone = "America/New_York"
        Account::Setting.create(user:, time_zone: zone)

        described_class.user = user
        expect(Time.zone.name).to eq zone
      end
    end

    it "does not change Time.zone when setting is nil (no setting at all)" do
      Time.use_zone "UTC" do
        described_class.user = user
        expect(Time.zone.name).to eq("UTC")
      end
    end

    it "handles nil user gracefully" do
      expect { described_class.user = nil }.not_to raise_error
      expect(described_class.user).to be_nil
      expect(described_class.stable).to be_nil
    end
  end
end

