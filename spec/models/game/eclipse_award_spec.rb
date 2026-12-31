describe Game::EclipseAward do
  describe "associations" do
    it { is_expected.to belong_to(:awardable) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:year) }
    it { is_expected.to validate_presence_of(:category) }

    describe "awardable_id" do
      subject(:existing_award) {
        awardable = create(:horse)
        described_class.create(year: 2000, category: "horse", awardable:)
      }

      it "is valid when unique" do
        existing_award.save
        award = existing_award.dup
        award.category = "2yo_colt"
        expect(award).to be_valid
      end

      it "is invalid when not unique" do
        existing_award.save
        award = existing_award.dup
        expect(award).not_to be_valid
        expect(award.errors.where(:awardable)).to eq([])
      end
    end
  end

  describe "scopes" do
    describe ".awardable_horse" do
      it "returns the correct value" do
        horse = described_class.create(year: 2020, category: "horse", awardable: create(:horse, id: 10))
        stable = described_class.create(year: 2020, category: "stable", awardable: create(:stable, id: 10))

        result = described_class.awardable_horse(10)
        expect(result).to include horse
        expect(result).not_to include stable
      end
    end

    describe ".awardable_stable" do
      it "returns the correct value" do
        horse = described_class.create(year: 2020, category: "horse", awardable: create(:horse, id: 10))
        stable = described_class.create(year: 2020, category: "stable", awardable: create(:stable, id: 10))

        result = described_class.awardable_stable(10)
        expect(result).to include stable
        expect(result).not_to include horse
      end
    end
  end

  describe "categories" do
    it "has the correct value" do
      expect(described_class::CATEGORIES).to eq(%w[
        2yo_colt 2yo_filly 3yo_colt 3yo_filly older_horse older_mare sprinter classic endurance turf_horse turf_mare
        sc_colt sc_filly sc_horse sc_mare horse stable breeder sire
      ])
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

