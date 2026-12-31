module Notifications::Racing
  class HorseJockeyAssignmentNotification < ::Notification
    def message
      I18n.t("notifications.horse_jockey_assignment.message_count", count: params["horses"])
    end

    def title
      I18n.t("notifications.horse_jockey_assignment.title")
    end

    def notification_type
      :info
    end
  end
end

# == Schema Information
#
# Table name: notifications
# Database name: primary
#
#  id         :bigint           not null, primary key
#  params     :jsonb
#  read_at    :datetime
#  type       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  user_id    :bigint           not null, indexed
#
# Indexes
#
#  index_notifications_on_user_id  (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (user_id => users.id)
#

