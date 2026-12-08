module Horses::Selling
  class SaleCreator
    attr_reader :offer

    def accept_offer(horse:, stable:)
      offer = horse.sale_offer
      result = Result.new(horse:)
      unless offer
        result.error = i18n("not_for_sale")
        return result
      end

      available_balance = stable.available_balance
      if available_balance.nil? || available_balance < offer.price
        result.error = i18n("cannot_afford_purchase")
        return result
      end

      sale = Horses::Sale.new(
        horse:,
        seller: horse.owner,
        buyer: stable,
        date: Date.current,
        price: offer.price,
        private: true
      )
      ActiveRecord::Base.transaction do
        if sale.valid? && sale.save
          original_owner = horse.owner
          price = Game::MoneyFormatter.new(sale.price).to_s
          description = I18n.t("services.sale_creator.description_buyer", horse: horse.name, stable: horse.owner.name, price:)
          Accounts::BudgetTransactionCreator.new.create_transaction(stable:, description:, amount: sale.price.abs * -1)
          update_activity(stable.user, :bought_horse)
          description = I18n.t("services.sale_creator.description_seller", horse: horse.name, stable: stable.name, price:)
          Accounts::BudgetTransactionCreator.new.create_transaction(stable: original_owner, description:, amount: sale.price.abs)
          update_activity(original_owner.user, :sold_horse)

          horse.update(owner: stable, manager: stable)
          if horse.racehorse?
            horse.training_schedules_horse&.destroy
            unless horse.current_boarding
              last_shipment = horse.shipments.order(arrival_date: :desc).first
              if last_shipment&.shipping_type == "track_to_farm"
                racetrack = stable.racetrack
                horse.racehorse_metadata&.update(racetrack:, location: racetrack.location, location_string: stable.name)
              end
            end
          end
          Horses::Horse.unborn.where(dam: horse).find_each do |foal|
            foal.update(owner: stable, manager: stable)
          end

          Game::NotificationCreator.new.create_notification(
            type: ::Notifications::HorseSale::AcceptanceNotification,
            user: original_owner.user,
            params: {
              horse_id: horse.slug,
              horse_name: horse.name,
              stable_name: stable.name,
              price:
            }
          )
          ::Notifications::HorseSale::OfferNotification.param_equals(:offer_id, offer.id).delete_all
          offer.destroy!
          result.created = true
        else
          result.created = false
          result.error = sale.errors.full_messages.to_sentence
        end
        result.sale = sale
      end
      result
    end

    class Result
      attr_accessor :error, :created, :sale

      def initialize(horse:, created: false, error: nil)
        @created = created
        @horse = horse
        @sale = nil
        @error = nil
      end

      def created?
        @created
      end
    end

    def update_activity(user, type)
      activity = user.activity || user.build_activity
      activities = activity.activities.symbolize_keys
      activities[type] = Time.current
      activity.update(activities:)
    end

    def i18n(key)
      I18n.t("services.sale_creator.#{key}")
    end
  end
end

