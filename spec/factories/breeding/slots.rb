FactoryBot.define do
  factory :breeding_slot, class: "Breeding::Slot" do
    month { 2 }
    start_day { 15 }
    end_day { 21 }

    transient do
      breedings { [] }
    end

    after(:create) do |slot, evaluator|
      evaluator.breedings.each do |breeding|
        breeding.update(slot:)
      end
    end
  end
end

# == Schema Information
#
# Table name: breeding_slots
# Database name: primary
#
#  id         :bigint           not null, primary key
#  end_day    :integer          not null, indexed, uniquely indexed => [month, start_day]
#  month      :integer          not null, uniquely indexed => [start_day, end_day]
#  start_day  :integer          not null, uniquely indexed => [month, end_day], indexed
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_breeding_slots_on_end_day                          (end_day)
#  index_breeding_slots_on_month_and_start_day_and_end_day  (month,start_day,end_day) UNIQUE
#  index_breeding_slots_on_start_day                        (start_day)
#

