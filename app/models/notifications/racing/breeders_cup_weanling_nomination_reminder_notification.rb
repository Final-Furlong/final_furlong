module Notifications::Racing
  class BreedersCupWeanlingNominationReminderNotification < ::Notification
    def message
      date = Date.new(Date.current.year, 12, 31)
      I18n.t("notifications.breeders_cup_weanling_nomination_reminder.message", date: I18n.l(date))
    end

    def title
      I18n.t("notifications.breeders_cup_weanling_nomination_reminder.title")
    end

    def notification_type
      :info
    end

    def actions
      %w[view_nomination_page]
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

