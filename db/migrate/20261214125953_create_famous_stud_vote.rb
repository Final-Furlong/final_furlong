class CreateFamousStudVote < ActiveRecord::Migration[8.1]
  def change
    create_table :famous_stud_votes do |t|
      t.belongs_to :subject, polymorphic: true, index: true
      t.references :voter, type: :bigint, index: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :famous_stud_votes, %i[voter_id subject_id subject_type], unique: true
  end
end

