RSpec.describe Account::StableNote do
  describe "validations" do
    describe "title" do
      it "is required" do
        expect(build(:stable_note, title: nil)).not_to be_valid
        expect(build(:stable_note, title: "")).not_to be_valid
      end

      it "is at least 3 characters long" do
        expect(build(:stable_note, title: "ab")).not_to be_valid
      end

      it "is at most 200 characters long" do
        expect(build(:stable_note, title: "a" * 201)).not_to be_valid
      end

      it "is valid when title is within the allowed range" do
        expect(build(:stable_note, title: "abc")).to be_valid
        expect(build(:stable_note, title: "a" * 200)).to be_valid
      end
    end

    describe "text" do
      it "is required" do
        expect(build(:stable_note, text: nil)).not_to be_valid
        expect(build(:stable_note, text: "")).not_to be_valid
      end
    end

    describe "private" do
      it "is valid when private is true" do
        expect(build(:stable_note, private: true)).to be_valid
      end

      it "is valid when private is false" do
        expect(build(:stable_note, private: false)).to be_valid
      end
    end

    describe "presence" do
      it "is invalid when both title and text are missing" do
        expect(build(:stable_note, title: nil, text: nil)).not_to be_valid
      end
    end
  end

  describe "associations" do
    it { is_expected.to belong_to(:stable) }
  end
end

