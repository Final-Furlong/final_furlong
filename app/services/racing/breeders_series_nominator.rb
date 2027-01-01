module Racing
  class BreedersSeriesNominator
    attr_reader :horse

    def nominate_series(series:, stable:)
      result = Result.new
      year = Date.current.year

      series_name = I18n.t("racing.breeders_series_qualifiers.index.series_title_#{series.downcase}")
      if stable.breeders_series_nominations.exists?(year:, series_type: series)
        result.error = error("series_already_nominated", series: series_name)
        return result
      end

      nomination = stable.breeders_series_nominations.build(year:, series_type: series)
      query = Horses::Horse::Racehorse.joins(:breeder).where(breeder: stable).active
      query = if series.starts_with?("2yo")
        query.with_yob(Date.current.year - 2).joins(:race_options).merge(Racing::RaceOption.flat)
      elsif series.starts_with?("3yo")
        query.with_yob(Date.current.year - 3).joins(:race_options).merge(Racing::RaceOption.flat)
      elsif series.starts_with?("4yo")
        query.max_yob(Date.current.year - 4).joins(:race_options).merge(Racing::RaceOption.flat)
      elsif series.starts_with?("steeplechase")
        query.min_age(3).joins(:race_options).merge(Racing::RaceOption.jump)
      end
      query = if series.include?("filly") || series.include?("mare")
        query.female
      else
        query.not_female
      end
      bred_count = query.count
      if bred_count.zero?
        result.error = error("no_bred_foals")
        return result
      end
      fee = Config::Racing.breeders_series_nomination_fee * bred_count.fdiv(Config::Racing.breeders_series_nomination_foal_count).ceil

      if fee > stable.available_balance
        result.error = error("cannot_afford_fee")
        return result
      end

      ActiveRecord::Base.transaction do
        description = I18n.t("services.breeders_series_nominator.budget_description", year:, series: series_name.gsub(" Series", ""))
        Accounts::BudgetTransactionCreator.new.create_transaction(stable:, description:, amount: fee * -1)
        result.created = nomination.save
      end
      result
    end

    class Result
      attr_accessor :created, :error

      def initialize(created: false, error: nil)
        @created = created
        @error = error
      end

      def created?
        @created
      end
    end

    private

    def error(key)
      I18n.t("services.breeders_series_noninator.#{key}")
    end
  end
end

