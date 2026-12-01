class RemoveExtraneousIndexForEclipseAwards < ActiveRecord::Migration[8.1]
  def change
    remove_index :eclipse_awards, %i[year category], if_exists: true
  end
end

