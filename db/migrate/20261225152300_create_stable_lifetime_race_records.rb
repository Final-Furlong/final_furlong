class CreateStableLifetimeRaceRecords < ActiveRecord::Migration[8.1]
  def change
    create_view :stable_lifetime_race_records, materialized: true
  end
end

