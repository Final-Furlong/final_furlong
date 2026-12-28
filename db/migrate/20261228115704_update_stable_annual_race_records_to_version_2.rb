class UpdateStableAnnualRaceRecordsToVersion2 < ActiveRecord::Migration[8.1]
  def change
    update_view :stable_annual_race_records,
      version: 2,
      revert_to_version: 1,
      materialized: { side_by_side: true }

    add_index :stable_annual_race_records, :year, if_not_exists: true
    add_index :stable_annual_race_records, :win_percent, if_not_exists: true
    add_index :stable_annual_race_records, :stakes_win_percent, if_not_exists: true
    add_index :stable_annual_race_records, :second_percent, if_not_exists: true
    add_index :stable_annual_race_records, :stakes_second_percent, if_not_exists: true
    add_index :stable_annual_race_records, :third_percent, if_not_exists: true
    add_index :stable_annual_race_records, :stakes_third_percent, if_not_exists: true
    add_index :stable_annual_race_records, :fourth_percent, if_not_exists: true
    add_index :stable_annual_race_records, :stakes_fourth_percent, if_not_exists: true
    add_index :stable_annual_race_records, :otb_percent, if_not_exists: true
    add_index :stable_annual_race_records, :stakes_otb_percent, if_not_exists: true
  end
end

