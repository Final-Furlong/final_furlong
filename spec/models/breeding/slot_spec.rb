RSpec.describe Breeding::Slot do
  describe "validations" do
    it { is_expected.to validate_presence_of(:month) }
    it { is_expected.to validate_presence_of(:start_day) }
    it { is_expected.to validate_presence_of(:end_day) }

    describe "end_day comparison" do
      it "is invalid when end_day equals start_day" do
        expect(build(:breeding_slot, month: 1, start_day: 1, end_day: 1)).not_to be_valid
      end
    end

    describe "end_day uniqueness" do
      it "is invalid when the combination already exists" do
        create(:breeding_slot, month: 1, start_day: 1, end_day: 10)
        expect(build(:breeding_slot, month: 1, start_day: 1, end_day: 10)).not_to be_valid
      end

      it "is valid when the combination is different" do
        create(:breeding_slot, month: 1, start_day: 1, end_day: 10)
        expect(build(:breeding_slot, month: 1, start_day: 2, end_day: 10)).to be_valid
        expect(build(:breeding_slot, month: 1, start_day: 1, end_day: 11)).to be_valid
      end
    end
  end

  describe "scopes" do
    describe "ordered" do
      it "orders by month ascending" do
        slot1 = create(:breeding_slot, month: 3, start_day: 1, end_day: 10)
        slot2 = create(:breeding_slot, month: 1, start_day: 1, end_day: 10)
        slot3 = create(:breeding_slot, month: 2, start_day: 1, end_day: 10)

        slots = described_class.ordered

        expect(slots.first).to eq(slot2)
        expect(slots.second).to eq(slot3)
        expect(slots.third).to eq(slot1)
      end

      it "orders by start_day ascending when month is equal" do
        slot1 = create(:breeding_slot, month: 1, start_day: 3, end_day: 10)
        slot2 = create(:breeding_slot, month: 1, start_day: 1, end_day: 10)
        slot3 = create(:breeding_slot, month: 1, start_day: 2, end_day: 10)

        slots = described_class.ordered

        expect(slots.first).to eq(slot2)
        expect(slots.second).to eq(slot3)
        expect(slots.third).to eq(slot1)
      end
    end

    describe "missed" do
      it "returns slots that ended before today" do
        travel_to Time.zone.local(2025, 1, 15, 0, 0, 0) do
          create(:breeding_slot, month: 1, start_day: 1, end_day: 10)   # missed
          create(:breeding_slot, month: 1, start_day: 1, end_day: 20)   # not missed
          create(:breeding_slot, month: 2, start_day: 1, end_day: 10)   # not missed

          slots = Breeding::Slot.missed

          expect(slots.count).to eq(1)
          expect(slots.first.end_day).to eq(10)
        end
      end
    end

    describe "not_missed" do
      it "returns slots that have not passed yet" do
        travel_to Time.zone.local(2025, 1, 15, 0, 0, 0) do
          create(:breeding_slot, month: 1, start_day: 1, end_day: 10)   # missed
          create(:breeding_slot, month: 1, start_day: 1, end_day: 20)   # not missed
          create(:breeding_slot, month: 2, start_day: 1, end_day: 10)   # not missed

          slots = Breeding::Slot.not_missed

          expect(slots.count).to eq(2)
          expect(slots.pluck(:end_day)).to eq([20, 10])
        end
      end
    end
  end

  describe "associations" do
    it { is_expected.to have_many(:breedings).class_name("Horses::Breeding").dependent(:nullify) }
  end

  describe "instance methods" do
    describe "#to_s" do
      it 'formats the date as "Mon 15"' do
        slot = create(:breeding_slot, month: 1, start_day: 1, end_day: 15)
        expect(slot.to_s).to eq("Jan 15")
      end
    end

    describe "#formatted_start_day" do
      it 'formats the start day as "Mon 15"' do
        slot = create(:breeding_slot, month: 1, start_day: 15, end_day: 20)
        expect(slot.formatted_start_day).to eq("Jan 15")
      end
    end

    describe "#formatted_range" do
      it 'formats the range as "Jan 15-20"' do
        slot = create(:breeding_slot, month: 1, start_day: 15, end_day: 20)
        expect(slot.formatted_range).to eq("Jan 15-20")
      end
    end

    describe "#start_date" do
      it "returns a Date object for the start day" do
        travel_to Time.zone.local(2025, 1, 15, 0, 0, 0) do
          slot = create(:breeding_slot, month: 1, start_day: 15, end_day: 20)
          expect(slot.start_date).to be_a(Date)
          expect(slot.start_date.month).to eq(1)
          expect(slot.start_date.day).to eq(15)
          expect(slot.start_date.year).to eq(2025)
        end
      end
    end

    describe "#date" do
      it "returns a Date object for the end day" do
        travel_to Time.zone.local(2025, 1, 15, 0, 0, 0) do
          slot = create(:breeding_slot, month: 1, start_day: 15, end_day: 20)
          expect(slot.date).to be_a(Date)
          expect(slot.date.month).to eq(1)
          expect(slot.date.day).to eq(20)
          expect(slot.date.year).to eq(2025)
        end
      end
    end

    describe "#past?" do
      it "returns true when the slot has passed" do
        travel_to Time.zone.local(2025, 1, 25, 0, 0, 0) do
          slot = create(:breeding_slot, month: 1, start_day: 15, end_day: 20)
          expect(slot.past?).to be true
        end
      end

      it "returns false when the slot has not passed" do
        travel_to Time.zone.local(2025, 1, 10, 0, 0, 0) do
          slot = create(:breeding_slot, month: 1, start_day: 15, end_day: 20)
          expect(slot.past?).to be false
        end
      end
    end
  end

  describe "leap year handling" do
    it "subtracts 1 from end_day when month is Feb and year is not a leap year" do
      travel_to Time.zone.local(2025, 2, 15, 0, 0, 0) do
        slot = create(:breeding_slot, month: 2, start_day: 1, end_day: 29)
        expect(slot.date.day).to eq(28)
      end
    end

    it "does not subtract 1 when month is not Feb" do
      travel_to Time.zone.local(2025, 1, 15, 0, 0, 0) do
        slot = create(:breeding_slot, month: 1, start_day: 1, end_day: 31)
        expect(slot.date.day).to eq(31)
      end
    end

    it "does not subtract 1 when month is Feb and year is a leap year" do
      travel_to Time.zone.local(2024, 2, 15, 0, 0, 0) do
        slot = create(:breeding_slot, month: 2, start_day: 1, end_day: 29)
        expect(slot.date.day).to eq(29)
      end
    end
  end
end

