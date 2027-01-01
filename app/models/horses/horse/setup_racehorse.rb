class Horses::Horse::SetupRacehorse
  attr_reader :horse

  def initialize(horse:)
    @horse = horse
  end

  def run
    ActiveRecord::Base.transaction do
      horse.create_race_options(racehorse_type: "flat") unless horse.race_options
      unless horse.racehorse_metadata
        stable = horse.manager
        horse.create_racehorse_metadata(
          at_home: true,
          energy_grade: "A",
          fitness_grade: "A",
          in_transit: false,
          last_rested_at: Date.current,
          location_id: stable.racetrack.location_id,
          racetrack_id: stable.racetrack_id,
          location_string: stable.name
        )
      end
      horse.racing_stats.update(energy: 100, fitness: 100)
    end
  end
end

