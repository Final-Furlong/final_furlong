module CurrentStable
  class LeaseOffersController < AuthenticatedController
    def index
      query = policy_scope(Horses::LeaseOffer, policy_scope_class: CurrentStable::LeaseOfferPolicy::Scope).includes(:leaser, :owner, :horse)
      @pagy, @offers = pagy(:offset, query)
    end
  end
end

