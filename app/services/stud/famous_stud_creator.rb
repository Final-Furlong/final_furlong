class Stud::FamousStudCreator
  attr_reader :stable, :sire, :sire_bpf, :horse

  def create_stud(stud:)
    @stable = Account::Stable.find_by(name: Config::Game.stable)
    @sire = stud.sire
    @sire_bpf = @sire&.breeding_stats&.breeding_potential || 0

    ActiveRecord::Base.transaction do
      @horse = Horses::Horse::Stud.create!(
        sire: @sire, date_of_birth: stud.date_of_birth, location_bred:, breeder: stable, owner: stable, manager: stable,
        age: Date.current.year - stud.date_of_birth.year, gender: 'stallion', name: stud.name, state: "active", leaser_id: nil
      )
      generate_allele(stud:)
      horse.reload
      horse.generate_appearance
      foal_quality = determine_foal_quality(horse:)
      horse.reload
      stats = generate_racing_stats(horse:, quality: foal_quality)
      horse.genetics.update(soundness: stats.soundness, quality: foal_quality)
      generate_breeding_stats(horse:, quality: foal_quality)
      horse.create_famous_stud
      horse.reload
    end
    horse
  end

  private

  def generate_allele(stud:)
    appearance = Horses::Appearance.order("RANDOM()").find_by(color: stud.color)
    genetics = Horses::Genetics.find_by(horse_id: appearance.horse_id)
    Horses::Genetics.create!(horse:, allele: genetics.allele)
  end

  def generate_breeding_stats(horse:, quality:)
    breeding_potential = generate_breeding_potential(horse, quality)
    breeding_potential_grandparent = generate_breeding_potential_grandparent(breeding_potential)
    Horses::BreedingStats.create!(
      horse:,
      breeding_potential:,
      breeding_potential_grandparent:
    )
  end

  def generate_breeding_potential(horse, quality)
    potentials = []
    sire_bpf.times do |n|
      potentials << sire_bpf
    end
    max_potential_range = 10
    case quality
    when 9, 10
      min_potential = (max_potential_range * 0.7).floor
      max_potential = max_potential_range
    when 7, 8
      min_potential = (max_potential_range * 0.6).floor
      max_potential = (max_potential_range * 0.9).floor
    when 5, 6
      min_potential = (max_potential_range * 0.5).floor
      max_potential = (max_potential_range * 0.8).floor
    when 3, 4
      min_potential = (max_potential_range * 0.4).floor
      max_potential = (max_potential_range * 0.7).floor
    else
      min_potential = (max_potential_range * 0.3).floor
      max_potential = (max_potential_range * 0.6).floor

    end
    (20 - potentials.count).times do
      potentials << rand(min_potential..max_potential)
    end
    potentials.sum(0).fdiv(30).round.clamp(1, 10)
  end

  def generate_breeding_potential_grandparent(breeding_potential)
    percent = 100
    potential = if percent < 55
      rand(1..5)
    elsif percent <= 75
      6
    elsif percent <= 85
      7
    elsif percent <= 92
      8
    elsif percent <= 97
      9
    else
      10
    end

    if breeding_potential < 5 && rand(0..1) == 0
      potential += rand(1..2)
    elsif breeding_potential > 7 && rand(0..1) == 0
      potential -= rand(1..2)
    end
    potential.clamp(1, 10)
  end

  def generate_racing_stats(horse:, quality:)
    weight = generate_stat(:weight, horse, quality)
    if horse.appearance.max_height < 15.2
      weight -= rand(1..5)
    elsif horse.appearance.max_height > 16.3
      weight += rand(1..5)
    end
    weight.clamp(Config::Racing.dig(:stats, :weight, :min), Config::Racing.dig(:stats, :weight, :max))
    peak_start_date = generate_peak_start_date(horse)
    stats = Racing::RacingStats.create!(
      horse:,
      acceleration: generate_stat(:acceleration, horse, quality),
      average_speed: generate_stat(:average_speed, horse, quality),
      break_speed: generate_stat(:break_speed, horse, quality),
      closing: generate_stat(:closing, horse, quality),
      consistency: generate_stat(:consistency, horse, quality),
      courage: generate_stat(:courage, horse, quality),
      dirt: generate_stat(:dirt, horse, quality),
      energy: 100,
      energy_regain: generate_stat(:energy_regain, horse, quality),
      fitness: 100,
      leading: generate_stat(:leading, horse, quality),
      loaf_percent: generate_stat(:loaf_percent, horse, quality),
      loaf_threshold: generate_stat(:loaf_threshold, horse, quality),
      max_speed: generate_stat(:max_speed, horse, quality),
      midpack: generate_stat(:midpack, horse, quality),
      min_speed: generate_stat(:min_speed, horse, quality),
      natural_energy_current: 100.0,
      natural_energy_gain: generate_stat(:natural_energy_gain, horse, quality).fdiv(1000),
      natural_energy_loss: generate_stat(:natural_energy_loss, horse, quality),
      off_pace: generate_stat(:off_pace, horse, quality),
      peak_start_date:,
      peak_end_date: generate_peak_end_date(horse, quality, peak_start_date),
      pissy: generate_stat(:pissy, horse, quality),
      ratability: generate_stat(:ratability, horse, quality),
      soundness: generate_stat(:soundness, horse, quality),
      stamina: generate_stat(:stamina, horse, quality),
      steeplechase: generate_stat(:steeplechase, horse, quality),
      strides_per_second: generate_stat(:strides_per_second, horse, quality).fdiv(1000),
      sustain: generate_stat(:sustain, horse, quality),
      track_fast: generate_stat(:track_fast, horse, quality),
      track_good: generate_stat(:track_good, horse, quality),
      track_slow: generate_stat(:track_slow, horse, quality),
      track_wet: generate_stat(:track_wet, horse, quality),
      traffic: generate_stat(:traffic, horse, quality),
      turf: generate_stat(:turf, horse, quality),
      turning: generate_stat(:turning, horse, quality),
      weight:,
      xp_current: 0,
      xp_rate: generate_stat(:xp_rate, horse, quality)
    )
    stats.pick_desired_equipment
    stats
  end

  def generate_peak_end_date(horse, quality, start_date)
    days = []
    sire_days = if sire
      sire.racing_stats.peak_end_date - sire.racing_stats.peak_start_date
    else
      0
    end.to_i
    sire_bpf.times do |n|
      days << sire_days
    end
    min_day_range = Config::Racing.dig(:stats, :peak_length_days, :min)
    max_day_range = Config::Racing.dig(:stats, :peak_length_days, :max)
    case quality
    when 9, 10
      min_day = (max_day_range * 0.75).floor
      max_day = max_day_range
    when 7, 8
      min_day = (max_day_range * 0.65).floor
      max_day = (max_day_range * 0.90).floor
    when 5, 6
      min_day = (max_day_range * 0.55).floor
      max_day = (max_day_range * 0.80).floor
    when 3, 4
      min_day = (max_day_range * 0.45).floor
      max_day = (max_day_range * 0.70).floor
    else
      min_day = (max_day_range * 0.35).floor
      max_day = (max_day_range * 0.60).floor
    end
    (20 - days.count).times do
      days << rand(min_day..max_day)
    end
    peak_length = days.sum(0).fdiv(20).round.clamp(min_day_range, max_day_range)
    start_date + peak_length.days
  end

  def generate_peak_start_date(horse)
    days = []
    sire_days = if sire
      sire.racing_stats.peak_start_date - sire.date_of_birth
      else
        0
      end.to_i
    sire_bpf.times do |n|
      days << sire_days
    end
    min_day_range = Config::Racing.dig(:stats, :peak_start_age_days, :min)
    max_day_range = Config::Racing.dig(:stats, :peak_start_age_days, :max)
    (20 - days.count).times do
      days << rand(min_day_range..max_day_range)
    end
    days_old = days.sum(0).fdiv(20).round.clamp(min_day_range, max_day_range)
    horse.date_of_birth + days_old.days
  end

  def generate_surface_stat(stat, horse, quality)
    record = :racing_stats
    # parents = 32 slots = sire (* bpf) + dam (* bpf) + 2+ random + inbreeding
    parent_stats = []
    # up to 15 for sire based on BPF
    sire_bpf.times do |n|
      parent_stats << horse.sire.send(record).send(stat.to_sym)
    end
    if sire_bpf > 5
      (sire_bpf - 5).times do
        parent_stats << horse.sire.send(record).send(stat.to_sym)
      end
    end
    if parent_stats.size > 20
      parent_stats = parent_stats.sample(20)
    else
      (20 - parent_stats.size).times do
        if stat == :dirt && stud.ran_on_dirt
          parent_stats << rand(7..10)
        elsif stat.ran_on_turf || stat.ran_on_jumps
          parent_stats << rand(7..10)
        else
          parent_stats << generate_random_stat(stat, quality)
        end
      end
    end

    overall_stat = parent_stats.sum(0).fdiv(20).round
    overall_stat.clamp(Config::Racing.dig(:stats, stat, :min), Config::Racing.dig(:stats, stat, :max))
  end

  def generate_stat(stat, horse, quality)
    record = (stat.to_sym == :soundness) ? :genetics : :racing_stats
    # parents = 32 slots = sire (* bpf) + dam (* bpf) + 2+ random + inbreeding
    parent_stats = []
    # up to 15 for sire based on BPF
    sire_bpf.times do |n|
      parent_stats << horse.sire.send(record).send(stat.to_sym)
    end
    if sire_bpf > 5
      (sire_bpf - 5).times do
        parent_stats << horse.sire.send(record).send(stat.to_sym)
      end
    end
    if parent_stats.size > 20
      parent_stats = parent_stats.sample(20)
    else
      (20 - parent_stats.size).times do
        parent_stats << generate_random_stat(stat, quality)
      end
    end

    overall_stat = parent_stats.sum(0).fdiv(20).round
    overall_stat.clamp(Config::Racing.dig(:stats, stat, :min), Config::Racing.dig(:stats, stat, :max))
  end

  def generate_random_stat(stat, quality)
    min_percent = Config::Breedings.dig(:stat_generation, :quality, quality, :min)
    max_percent = Config::Breedings.dig(:stat_generation, :quality, quality, :max)
    min_stat = (Config::Racing.dig(:stats, stat, :min) * min_percent).round.clamp(Config::Racing.dig(:stats, stat, :min), Config::Racing.dig(:stats, stat, :max))
    max_stat = (Config::Racing.dig(:stats, stat, :max) * max_percent).round.clamp(Config::Racing.dig(:stats, stat, :min), Config::Racing.dig(:stats, stat, :max))
    rand(min_stat..max_stat)
  end

  def determine_foal_quality(horse:)
    random_chance = rand(1..10)
    if random_chance == 1
      5
    elsif random_chance == 10
      10
    elsif random_chance <= 5
      rand(6..7)
    else
      rand(8..9)
    end
  end

  def location_bred
    @stable.racetrack.location
  end
end
