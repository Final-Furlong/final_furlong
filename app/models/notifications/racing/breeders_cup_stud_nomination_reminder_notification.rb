module Notifications::Racing
  class BreedersCupStudNominationReminderNotification < ::Notification
    def message
      date = Date.new(Date.current.year, Config::Racing.breeders_cup_stud_nomination_deadline_month, Config::Racing.breeders_cup_stud_nomination_deadline_day)
      I18n.t("notifications.breeders_cup_stud_nomination_reminder.message", date: I18n.l(date))
    end

    def title
      I18n.t("notifications.breeders_cup_stud_nomination_reminder.title")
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

