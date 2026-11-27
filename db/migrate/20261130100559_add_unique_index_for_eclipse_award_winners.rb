class AddUniqueIndexForEclipseAwardWinners < ActiveRecord::Migration[8.1]
  def change
    add_index :eclipse_awards, %i[year category awardable_id], unique: true, if_not_exists: true
  end
end

