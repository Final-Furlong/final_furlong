module Auctions
  class Horse < ApplicationRecord
    include PublicIdGenerator
    include FriendlyId

    self.table_name = "auction_horses"

    friendly_id :horse_slug, use: [:slugged, :finders]

    belongs_to :auction, class_name: "::Auction"
    belongs_to :horse, class_name: "Horses::Horse"
    belongs_to :buyer, class_name: "Account::Stable", optional: true
    belongs_to :seller, class_name: "Account::Stable", optional: true
    has_many :bids, class_name: "Auctions::Bid", dependent: :delete_all
    has_one :winning_bid, -> { Auctions::Bid.current_high_bid }, class_name: "Auctions::Bid", dependent: :delete, inverse_of: :horse

    validates :maximum_price, numericality: { greater_than_or_equal_to: :reserve_price }, if: :reserve_price, allow_blank: true
    validates :horse_id, uniqueness: true

    scope :sold, -> { where.not(sold_at: nil) }
    scope :pending, -> {
      unsold.joins(:auction, :winning_bid).merge(Auctions::Bid.sale_time_met)
        .where("auction_bids.current_bid >= COALESCE(CAST(NULLIF(reserve_price, '0') AS INTEGER), 0)")
    }
    scope :unsold, -> { where(sold_at: nil) }
    scope :with_reserve, -> { where.not(reserve_price: nil) }
    scope :racehorse_2yo, -> {
      joins(:horse).where(horses: { type: "Horses::Horse::Racehorse", state: "active" })
        .merge(Horses::Horse.with_yob(Date.current.year - 2))
    }
    scope :racehorse_3yo, -> {
      joins(:horse).where(horses: { type: "Horses::Horse::Racehorse", state: "active" })
        .merge(Horses::Horse.with_yob(Date.current.year - 3))
    }
    scope :racehorse_older, -> {
      joins(:horse).where(horses: { type: "Horses::Horse::Racehorse", state: "active" })
        .merge(Horses::Horse.max_yob(Date.current.year - 4))
    }
    scope :stallion, -> { joins(:horse).where(horses: { type: "Horses::Horse::Stud", state: "active" }) }
    scope :broodmare, -> { joins(:horse).where(horses: { type: "Horses::Horse::Broodmare", state: "active" }) }
    scope :yearling, -> { joins(:horse).where(horses: { type: "Horses::Horse.yearling", state: "active" }) }
    scope :weanling, -> { joins(:horse).where(horses: { type: "Horses::Horse.weanling", state: "active" }) }
    scope :associated_with_stable, ->(stable) { where("(seller_id = :id OR buyer_id = :id)", { id: stable.id }) }
    scope :status_matches, ->(status) { joins(:horse).merge(Horses::Horse.status_matches(status)) }

    delegate :name, :sire, :dam, :age, :gender, :status, to: :horse

    counter_culture :auction,
      column_names: -> {
        {
          Auctions::Horse.unsold => :horses_count,
          Auctions::Horse.sold => :sold_horses_count,
          Auctions::Horse.pending => :pending_sales_count
        }
      }

    def sold?
      sold_at.present?
    end

    def horse_slug
      return horse&.slug if horse

      public_id
    end

    def self.ransackable_attributes(_auth_object = nil)
      %w[auction_id buyer_id horse_id maximum_price reserve_price seller_id sold_at]
    end

    def self.ransackable_associations(_auth_object = nil)
      %w[auction bids buyer horse seller winning_bid]
    end

    def self.ransackable_scopes(_auth_object = nil)
      %i[status_matches]
    end

    private

    def should_generate_new_friendly_id?
      horse_changed? || public_id_changed? || super
    end
  end
end

# == Schema Information
#
# Table name: auction_horses
# Database name: primary
#
#  id            :bigint           not null, primary key
#  comment       :text
#  maximum_price :integer
#  reserve_price :integer
#  slug          :string           uniquely indexed
#  sold_at       :datetime         indexed
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  auction_id    :bigint           not null, indexed
#  buyer_id      :bigint           indexed
#  horse_id      :bigint           not null, uniquely indexed
#  public_id     :string(12)
#  seller_id     :bigint           indexed
#
# Indexes
#
#  index_auction_horses_on_auction_id  (auction_id)
#  index_auction_horses_on_buyer_id    (buyer_id)
#  index_auction_horses_on_horse_id    (horse_id) UNIQUE
#  index_auction_horses_on_seller_id   (seller_id)
#  index_auction_horses_on_slug        (slug) UNIQUE
#  index_auction_horses_on_sold_at     (sold_at)
#
# Foreign Keys
#
#  fk_rails_...  (auction_id => auctions.id) ON DELETE => cascade ON UPDATE => cascade
#  fk_rails_...  (buyer_id => stables.id)
#  fk_rails_...  (horse_id => horses.id) ON DELETE => cascade ON UPDATE => cascade
#  fk_rails_...  (seller_id => stables.id)
#

