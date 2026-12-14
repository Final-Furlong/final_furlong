module Horses::Stud
  class FamousStudVote < ApplicationRecord
    self.table_name = "famous_stud_votes"

    belongs_to :subject, polymorphic: true
    belongs_to :voter, class_name: "Account::User"
  end
end

# == Schema Information
#
# Table name: famous_stud_votes
# Database name: primary
#
#  id           :bigint           not null, primary key
#  subject_type :string           not null, uniquely indexed => [voter_id, subject_id], indexed => [subject_id]
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  subject_id   :bigint           not null, uniquely indexed => [voter_id, subject_type], indexed => [subject_type]
#  voter_id     :bigint           not null, uniquely indexed => [subject_id, subject_type]
#
# Indexes
#
#  idx_on_voter_id_subject_id_subject_type_907cae0f85  (voter_id,subject_id,subject_type) UNIQUE
#  index_famous_stud_votes_on_subject                  (subject_type,subject_id)
#
# Foreign Keys
#
#  fk_rails_...  (voter_id => users.id)
#

