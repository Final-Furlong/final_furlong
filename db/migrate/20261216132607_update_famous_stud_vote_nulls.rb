class UpdateFamousStudVoteNulls < ActiveRecord::Migration[8.1]
  def change
    change_column_null :famous_stud_votes, :subject_type, false
    change_column_null :famous_stud_votes, :subject_id, false
    change_column_null :famous_stud_votes, :voter_id, false
  end
end

