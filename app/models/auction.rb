class Auction < ApplicationRecord
  include PublicIdGenerator
  include FriendlyId

  friendly_id :title, use: [:slugged, :finders]

  belongs_to :auctioneer, class_name: "Account::Stable"
  has_many :horses, class_name: "Auctions::Horse", dependent: :destroy
  has_many :bids, class_name: "Auctions::Bid", dependent: :delete_all
  has_many :consignment_configs, class_name: "Auctions::ConsignmentConfig", dependent: :delete_all

  validates :start_time, :end_time, :hours_until_sold, :title, :horses_count,
    :sold_horses_count, :pending_sales_count, presence: true
  validates :title, length: { in: 10..500 }
  validates :title, uniqueness: { case_sensitive: false }
  validates :broodmare_allowed, :outside_horses_allowed, :racehorse_allowed_2yo,
    :racehorse_allowed_3yo, :racehorse_allowed_older, :reserve_pricing_allowed,
    :stallion_allowed, :weanling_allowed, :yearling_allowed, inclusion: { in: [true, false] }
  validates :start_time, comparison: { greater_than_or_equal_to: :today_plus_min_duration }, on: :create
  validates :end_time, comparison: { greater_than_or_equal_to: :start_time_plus_min_duration }, if: :start_time
  validates :end_time, comparison: { less_than_or_equal_to: :start_time_plus_max_duration }, if: :start_time
  validates :horse_purchase_cap_per_stable, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
  validates :hours_until_sold, numericality: { only_integer: true, greater_than_or_equal_to: 12, less_than_or_equal_to: 48 }, allow_nil: true
  validates :spending_cap_per_stable, numericality: { only_integer: true, greater_than_or_equal_to: 10_000 }, allow_nil: true
  validate :minimum_status_required
  validate :final_furlong_only, on: :auto_create

  scope :current, -> { where(start_time: ..Time.current, end_time: Time.current..) }
  scope :upcoming, -> { where("start_time > ?", Time.current) }
  scope :upcoming_soon, -> { where("start_time > ? AND start_time < ?", Time.current, (Date.current + Config::Auctions.future_auction_notification_days.days).end_of_day) }
  scope :past, -> { where(end_time: ..Time.current) }
  scope :by_auctioneer, ->(auctioneer) { where(auctioneer:) }
  scope :outside_horses_allowed, -> { where(outside_horses_allowed: true) }
  scope :valid_for_horse, ->(horse) {
    return none unless horse.active?
    return none unless Config::Auctions.horse_types.map(&:downcase).any? { |type| horse.send("#{type}?") }
    query = if horse.racehorse?
      case horse.age.to_i
      when 2
        where(racehorse_allowed_2yo: true)
      when 3
        where(racehorse_allowed_3yo: true)
      else
        where(racehorse_allowed_older: true)
      end
    elsif horse.broodmare?
      where(broodmare_allowed: true)
    elsif horse.stud?
      where(stallion_allowed: true)
    elsif horse.yearling?
      where(yearling_allowed: true)
    elsif horse.weanling?
      where(weanling_allowed: true)
    end

    query.upcoming.by_auctioneer(horse.owner)
      .or(query.upcoming.where(outside_horses_allowed: true))
  }

  def to_key = [slug]

  def active?
    DateTime.current.between?(start_time, end_time)
  end

  def ended?
    DateTime.current >= end_time
  end

  def future?
    start_time > DateTime.current
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[auctioneer_id end_time outside_horses_allowed start_time title]
  end

  def self.ransackable_scopes(_auth_object = nil)
    %i[current upcoming]
  end

  def options_for_duration_select
    min_days = Config::Auctions.minimum_duration_days
    max_days = Config::Auctions.maximum_duration_days
    (min_days..max_days).each do |day|
      [day, day]
    end
  end

  def options_for_hours_select
    Config::Auctions.hours_until_sold.each do |hours|
      [hours, hours]
    end
  end

  def options_for_horse_status_filter(type)
    statuses = []
    Horses::Status::STATUSES.each do |status|
      case status.first
      when :racehorse, :broodmare, :stud, :yearling, :weanling
        if (count = horses.send(type).status_matches(status.first).count).positive?
          statuses << [I18n.t("horses.statuses.#{status.first}") + " (#{count})", status.first.to_s]
        end
      end
    end
    statuses
  end

  def unique_studs_list(type)
    Horses::Horse::Stud.where(id: horses.send(type).joins(:horse).select("horses.sire_id")).order(name: :asc)
  end

  def unique_broodmare_studs_list(type)
    Horses::Horse::Stud.where(id: horses.send(type).joins(horse: :dam).select("dams_horses.sire_id")).order(name: :asc)
  end

  def unique_sellers_list(type)
    Account::Stable.where(id: horses.send(type).select(:seller_id)).order(name: :asc)
  end

  def unique_breeders_list(type)
    Account::Stable.where(id: horses.send(type).joins(:horse).select("horses.breeder_id")).order(name: :asc)
  end

  def today_plus_min_duration
    (Date.current + Config::Auctions.minimum_start_date_days_delay.days).beginning_of_day
  end

  def paginated_horses(type: nil, pending: nil, unsold: nil)
    if type.blank?
      pending ||= auction.pending_sales_count
      unsold ||= auction.horses_count - pending
      type = unsold.positive? ? :unsold : :sold
    end
    if type == :unsold
      pending_ids = horses.pending.select(:id)
      paginated_horses = horses.unsold.where.not(id: pending_ids)
    else
      paginated_horses = horses.send(type.to_sym)
    end
    paginated_horses.includes(winning_bid: :bidder, horse: [:owner, :lifetime_race_record, :surface_race_record,
      sire: :foal_record, dam: :foal_record])
      .order("horses.name": :asc, "horses.id": :asc)
  end

  private

  def start_time_plus_min_duration
    start_time + Config::Auctions.minimum_duration_days.days
  end

  def start_time_plus_max_duration
    start_time + Config::Auctions.maximum_duration_days.days
  end

  def minimum_status_required
    return if broodmare_allowed || racehorse_allowed_2yo || racehorse_allowed_3yo ||
      racehorse_allowed_older || stallion_allowed || weanling_allowed || yearling_allowed

    errors.add(:base, :status_required)
  end

  def final_furlong_only
    return if auctioneer.blank?
    return if auctioneer.name == "Final Furlong"

    errors.add(:auctioneer, :invalid)
  end
end

# == Schema Information
#
# Table name: auctions
# Database name: primary
#
#  id                            :bigint           not null, primary key
#  broodmare_allowed             :boolean          default(FALSE), not null
#  end_time                      :datetime         not null, indexed
#  horse_purchase_cap_per_stable :integer
#  horses_count                  :integer          default(0), not null
#  hours_until_sold              :integer          default(12), not null
#  outside_horses_allowed        :boolean          default(FALSE), not null
#  pending_sales_count           :integer          default(0), not null
#  racehorse_allowed_2yo         :boolean          default(FALSE), not null
#  racehorse_allowed_3yo         :boolean          default(FALSE), not null
#  racehorse_allowed_older       :boolean          default(FALSE), not null
#  reserve_pricing_allowed       :boolean          default(FALSE), not null
#  slug                          :string           uniquely indexed
#  sold_horses_count             :integer          default(0), not null
#  spending_cap_per_stable       :integer
#  stallion_allowed              :boolean          default(FALSE), not null
#  start_time                    :datetime         not null, indexed
#  title                         :string(500)      not null
#  weanling_allowed              :boolean          default(FALSE), not null
#  yearling_allowed              :boolean          default(FALSE), not null
#  created_at                    :datetime         not null
#  updated_at                    :datetime         not null
#  auctioneer_id                 :bigint           not null, indexed
#  public_id                     :string(12)
#
# Indexes
#
#  index_auctions_on_auctioneer_id  (auctioneer_id)
#  index_auctions_on_end_time       (end_time)
#  index_auctions_on_slug           (slug) UNIQUE
#  index_auctions_on_start_time     (start_time)
#  index_auctions_on_title          (lower((title)::text)) UNIQUE
#
# Foreign Keys
#
#  fk_rails_...  (auctioneer_id => stables.id) ON DELETE => cascade ON UPDATE => cascade
#

