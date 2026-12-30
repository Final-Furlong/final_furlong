FactoryBot.define do
  factory :stable_note, class: "Account::StableNote" do
    title { "Example Note" }
    text { "This is an example stable note." }
    private { false }

    association :stable
  end
end

