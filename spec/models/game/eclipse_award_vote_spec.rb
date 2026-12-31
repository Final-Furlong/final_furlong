describe Game::EclipseAwardVote do
  describe "validations" do
    it { is_expected.to validate_presence_of(:category) }
    it { is_expected.to validate_presence_of(:year) }

    describe "voter_id" do
      subject(:vote) {
        awardable = create(:horse)
        Game::EclipseAwardContender.create(year: 2000, category: "horse", voting_starts_at: Time.current, voting_ends_at: 5.minutes.from_now,
          record: "won lots", tie_breaker: false, awardable:)
      }

      it "is valid when unique" do
        vote.save
        vote2 = vote.dup
        vote2.category = "2yo_colt"
        expect(vote2).to be_valid
      end

      it "is invalid when not unique" do
        vote.save
        vote2 = vote.dup
        expect(vote2).not_to be_valid
        expect(vote2.errors.where(:voter)).to eq([])
      end
    end
  end
end

