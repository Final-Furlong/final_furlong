FactoryBot.define do
  factory :breeding, class: "Horses::Breeding" do
    slot factory: :breeding_slot
    mare factory: :broodmare
    stud factory: :stallion
    status { "bred" }
    fee { 1_000 }
  end
end

# == Schema Information
#
# Table name: breedings
# Database name: primary
#
#  id                                                       :bigint           not null, primary key
#  auto                                                     :boolean          default(FALSE), not null, indexed
#  date                                                     :date             indexed
#  due_date                                                 :date             indexed
#  event(twins_alive, twins_death, stillborn, death, birth) :enum             indexed
#  fee                                                      :integer          default(0), not null
#  open_booking                                             :boolean          default(FALSE), not null, indexed
#  status(pending, approved, bred, denied)                  :enum             not null, indexed
#  year                                                     :integer          default(0), not null, indexed => [stud_id, mare_id], uniquely indexed => [mare_id, stud_id], uniquely indexed => [stud_id, mare_id], indexed
#  created_at                                               :datetime         not null
#  updated_at                                               :datetime         not null
#  first_foal_id                                            :bigint           uniquely indexed
#  legacy_id                                                :integer          default(0)
#  mare_id                                                  :bigint           indexed => [stud_id, year], uniquely indexed => [stud_id, year], uniquely indexed => [stud_id, year]
#  second_foal_id                                           :bigint           uniquely indexed
#  slot_id                                                  :bigint           indexed
#  stable_id                                                :bigint           not null, indexed
#  stud_id                                                  :bigint           not null, indexed => [year, mare_id], uniquely indexed => [mare_id, year], indexed, uniquely indexed => [year, mare_id]
#
# Indexes
#
#  idx_breedings_denied_stud_mare_year              (stud_id,year,mare_id) WHERE (status = 'denied'::breeding_statuses)
#  index_breedings_on_auto                          (auto)
#  index_breedings_on_date                          (date)
#  index_breedings_on_due_date                      (due_date)
#  index_breedings_on_event                         (event)
#  index_breedings_on_first_foal_id                 (first_foal_id) UNIQUE
#  index_breedings_on_mare_id_and_stud_id_and_year  (mare_id,stud_id,year) UNIQUE WHERE ((open_booking IS FALSE) AND (status <> 'denied'::breeding_statuses))
#  index_breedings_on_open_booking                  (open_booking)
#  index_breedings_on_second_foal_id                (second_foal_id) UNIQUE
#  index_breedings_on_slot_id                       (slot_id)
#  index_breedings_on_stable_id                     (stable_id)
#  index_breedings_on_status                        (status)
#  index_breedings_on_stud_id                       (stud_id)
#  index_breedings_on_stud_id_and_year_and_mare_id  (stud_id,year,mare_id) UNIQUE WHERE ((status <> 'denied'::breeding_statuses) AND (mare_id IS NOT NULL))
#  index_breedings_on_year                          (year)
#
# Foreign Keys
#
#  fk_rails_...  (first_foal_id => horses.id)
#  fk_rails_...  (mare_id => horses.id)
#  fk_rails_...  (second_foal_id => horses.id)
#  fk_rails_...  (slot_id => breeding_slots.id)
#  fk_rails_...  (stable_id => stables.id)
#  fk_rails_...  (stud_id => horses.id)
#

