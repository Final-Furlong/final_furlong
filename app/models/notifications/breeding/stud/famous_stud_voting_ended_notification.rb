module Notifications::Breeding::Stud
  class FamousStudVotingEndedNotification < ::Notification
    include ActionView::Helpers::UrlHelper
    include Rails.application.routes.url_helpers

    def message
      params.inspect
      kept_studs = params["kept_studs"].map { |id|
        stud = Horses::Horse.find(id)
        link_to(stud.name, horse_path(stud), target: "_blank", rel: "noopener")
      }.join(", ")
      new_studs = params["new_studs"].map { |id|
        stud = Horses::Horse.find(id)
        link_to(stud.name, horse_path(stud), target: "_blank", rel: "noopener")
      }.join(", ")
      retired_studs = params["removed_studs"].map { |id|
        stud = Horses::Horse.find(id)
        link_to(stud.name, horse_path(stud), target: "_blank", rel: "noopener")
      }.join(", ")
      non_voted_studs = params["non_voted_studs"].join(", ")
      if params["tied_studs"]
        tied_studs = params["tied_studs"].join(", ")
        I18n.t("notifications.famous_stud_voting_ended_notification.message_with_ties_html", kept_studs:, new_studs:, retired_studs:, non_voted_studs:, tied_studs:, year: Date.current.year).html_safe
      else
        I18n.t("notifications.famous_stud_voting_ended_notification.message_html", kept_studs:, new_studs:, retired_studs:, non_voted_studs:, year: Date.current.year).html_safe
      end
    end

    def title
      I18n.t("notifications.famous_stud_voting_ended_notification.title")
    end

    def notification_type
      :info
    end

    def actions
      %w[view_voting]
    end

    def date
      params["date"].is_a?(Date) ? params["date"] : Date.parse(params["date"])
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

