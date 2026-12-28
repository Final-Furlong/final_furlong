module Account
  class Stable < ApplicationRecord
    include PublicIdGenerator
    include Account::Online
    include FriendlyId
    include PgSearch::Model

    friendly_id :slug_candidates, use: [:slugged, :finders]

    multisearchable against: [:name], if: lambda { |record| record.user.status == "active" }

    attribute :miles_from_track, default: -> { 10 }

    belongs_to :user
    belongs_to :racetrack, class_name: "Racing::Racetrack", optional: true

    has_many :budget_transactions, class_name: "Account::Budget", inverse_of: :stable, dependent: :delete_all
    has_many :notes, class_name: "Account::StableNote", inverse_of: :stable, dependent: :delete_all
    has_many :eclipse_awards, class_name: "Game::EclipseAward", inverse_of: :awardable, dependent: :delete_all
    # rubocop:disable Rails/HasManyOrHasOneDependent
    has_many :breeders_series_records, class_name: "Racing::BreedersSeriesStableStanding", inverse_of: :stable
    # rubocop:enable Rails/HasManyOrHasOneDependent

    has_many :bred_horses, class_name: "Horses::Horse", foreign_key: :breeder_id, inverse_of: :breeder,
      dependent: :restrict_with_exception
    has_many :horses, class_name: "Horses::Horse", foreign_key: :owner_id, inverse_of: :owner,
      dependent: :restrict_with_exception
    has_many :foals, class_name: "Horses::Horse::Foal", foreign_key: :owner_id, inverse_of: :owner,
      dependent: :restrict_with_exception
    has_many :racehorses, class_name: "Horses::Horse::Racehorse", foreign_key: :owner_id, inverse_of: :owner,
      dependent: :restrict_with_exception
    has_many :broodmares, class_name: "Horses::Horse::Broodmare", foreign_key: :owner_id, inverse_of: :owner,
      dependent: :restrict_with_exception
    has_many :studs, class_name: "Horses::Horse::Stud", foreign_key: :owner_id, inverse_of: :owner,
      dependent: :restrict_with_exception

    has_many :training_schedules, class_name: "Racing::TrainingSchedule", inverse_of: :stable,
      dependent: :restrict_with_exception
    has_many :breedings, class_name: "Horses::Breeding", inverse_of: :stable, dependent: :delete_all
    has_many :auctions, class_name: "Auction", inverse_of: :auctioneer, dependent: :restrict_with_exception
    has_many :auction_bids, class_name: "Auctions::Bid", inverse_of: :bidder, dependent: :delete_all
    has_many :race_result_finishes, class_name: "Racing::RaceResultHorse", inverse_of: :stable, dependent: :nullify
    has_many :race_results, class_name: "Racing::RaceResult", through: :race_result_finishes, source: :race
    has_many :claims, class_name: "Racing::Claim", inverse_of: :claimer, dependent: :delete_all
    has_many :pending_claims, class_name: "Racing::Claim", inverse_of: :owner, dependent: :delete_all
    has_many :breeders_series_nominations, class_name: "Racing::BreedersSeriesNomination", inverse_of: :stable, dependent: :delete_all
    # rubocop:disable Rails/HasManyOrHasOneDependent
    has_many :annual_race_records, class_name: "Racing::StableAnnualRaceRecord", inverse_of: :stable
    has_one :lifetime_race_record, class_name: "Racing::StableLifetimeRaceRecord", inverse_of: :stable
    has_many :race_records, class_name: "Racing::StableRaceRecord", inverse_of: :stable
    # rubocop:enable Rails/HasManyOrHasOneDependent

    validates :name, :miles_from_track, presence: true
    validates :name, uniqueness: { case_sensitive: false }

    scope :with_name, ->(name) { where("#{arel_table.name}.name ILIKE ?", "%#{name}%") }
    scope :active, -> { joins(:user).merge(Account::User.active) }
    scope :not_color_war, -> { where("#{arel_table.name}.name NOT ILIKE ?", "% Team") }
    scope :not_game, -> { where.not(name: Config::Game.stable) }

    def self.ransackable_attributes(_auth_object = nil)
      %w[id description horses_count name unborn_horses_count]
    end

    def self.ransackable_associations(_auth_object = nil)
      %w[eclipse_awards]
    end

    def newbie?
      created_at >= 1.year.ago
    end

    def second_year?
      created_at.between?(2.years.ago, 366.days.ago)
    end

    private

    def slug_candidates
      [
        :name,
        [:name, :public_id]
      ]
    end
  end
end

# == Schema Information
#
# Table name: stables
# Database name: primary
#
#  id                :bigint           not null, primary key
#  available_balance :bigint           default(0), indexed
#  description       :text
#  last_online_at    :datetime         indexed
#  miles_from_track  :integer          default(1), not null
#  name              :string           not null
#  slug              :string           indexed
#  total_balance     :bigint           default(0), indexed
#  created_at        :datetime         not null
#  updated_at        :datetime         not null
#  legacy_id         :integer          indexed
#  public_id         :string(12)       indexed
#  racetrack_id      :bigint           indexed
#  user_id           :bigint           not null, uniquely indexed
#
# Indexes
#
#  index_stables_on_available_balance  (available_balance)
#  index_stables_on_last_online_at     (last_online_at)
#  index_stables_on_legacy_id          (legacy_id)
#  index_stables_on_name               (lower((name)::text)) UNIQUE
#  index_stables_on_public_id          (public_id)
#  index_stables_on_racetrack_id       (racetrack_id)
#  index_stables_on_slug               (slug)
#  index_stables_on_total_balance      (total_balance)
#  index_stables_on_user_id            (user_id) UNIQUE
#
# Foreign Keys
#
#  fk_rails_...  (racetrack_id => racetracks.id) ON DELETE => nullify ON UPDATE => cascade
#  fk_rails_...  (user_id => users.id) ON DELETE => restrict ON UPDATE => cascade
#

