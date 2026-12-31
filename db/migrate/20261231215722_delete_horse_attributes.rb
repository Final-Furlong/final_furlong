class DeleteHorseAttributes < ActiveRecord::Migration[8.1]
  def change
    drop_table :horse_attributes, if_exists: true do |t|
      t.string :track_record, null: false, default: "Unraced"
      t.string :title
      t.string :breeding_record
      t.string :dosage_text
      t.bigint :horse_id

      t.timestamps
    end
  end
end

