describe Game::EclipseAwardContender do
  describe "validations" do
    subject(:contender) {
      awardable = create(:horse)
      described_class.new(year: 2000, category: "horse", voting_starts_at: Time.current, voting_ends_at: 5.minutes.from_now,
        record: "won lots", tie_breaker: false, awardable:)
    }

    it { is_expected.to validate_presence_of(:year) }
    it { is_expected.to validate_presence_of(:category) }
    it { is_expected.to validate_presence_of(:voting_starts_at) }
    it { is_expected.to validate_presence_of(:voting_ends_at) }
    it { is_expected.to validate_presence_of(:record) }

    describe "awardable_id" do
      it "is valid when unique" do
        contender.save
        contender2 = contender.dup
        contender2.category = "2yo_colt"
        expect(contender2).to be_valid
      end

      it "is invalid when not unique" do
        contender.save
        contender2 = contender.dup
        expect(contender2).not_to be_valid
        expect(contender2.errors.where(:awardable)).to eq([])
      end
    end

    describe "voting_ends_at" do
      it "is invalid when voting_ends_at is the same as voting_starts_at" do
        time = Time.current
        contender = described_class.new(voting_starts_at: time, voting_ends_at: time)
        expect(contender).not_to be_valid
        expect(contender.errors.full_messages).to include "Voting ends at must be greater than #{time}"
      end

      it "is valid when voting_ends_at is different to voting_starts_at" do
        time = Time.current
        contender = described_class.new(voting_starts_at: time, voting_ends_at: time + 5.minutes)
        expect(contender).not_to be_valid
        expect(contender.errors.where(:voting_ends_at)).to eq([])
      end
    end

    describe ".ransackable_attributes" do
      it "has the correct value" do
        expect(described_class.ransackable_attributes).to eq(%w[awardable_id awardable_type category year])
      end
    end

    describe ".ransackable_associations" do
      it "has the correct value" do
        expect(described_class.ransackable_associations).to eq(%w[awardable])
      end
    end
  end
end

