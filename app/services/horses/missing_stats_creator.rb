class Horses::MissingStatsCreator
  attr_reader :horse, :sire_bpf, :dam_bpf, :inbreeding

  def create_stats(horse:)
    @horse = horse
    return if horse.stillborn?

    @sire_bpf = horse.sire&.breeding_stats&.breeding_potential || 0
    @dam_bpf = horse.dam&.breeding_stats&.breeding_potential || 0
    ActiveRecord::Base.transaction do
      calculate_inbreeding(horse.sire, horse.dam)
      foal_quality = determine_foal_quality
      unless Racing::RacingStats.exists?(horse_id: horse.id)
        generate_racing_stats(quality: foal_quality)
      end
      if (horse.racehorse? || horse.foal?) && !Racing::RacehorseMetadata.exists?(horse_id: horse.id)
        pd horse.type
        pd horse.state
        create_racehorse_metadata
      end
      unless Horses::BreedingStats.exists?(horse_id: horse.id)
        generate_breeding_stats(quality: foal_quality)
      end
      unless horse.deceased?
        generate_future_events
      end
    end
    horse
  end

  private

  def create_racehorse_metadata
    racetrack = horse.manager.racetrack
    Racing::RacehorseMetadata.create!(
      horse:, at_home: true, in_transit: false, currently_injured: false,
      energy_grade: "A", fitness_grade: "A", location_string: horse.owner.name,
      location: racetrack.location, racetrack:
    )
  end

  def generate_breeding_stats(quality:)
    breeding_potential = generate_breeding_potential(quality)
    breeding_potential_grandparent = generate_breeding_potential_grandparent(breeding_potential)
    Horses::BreedingStats.create!(
      horse:,
      breeding_potential:,
      breeding_potential_grandparent:
    )
  end

  def generate_breeding_potential(quality)
    potentials = []
    sire_bpf.times do |n|
      potentials << sire_bpf
    end
    dam_bpf.times do |n|
      potentials << dam_bpf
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
    (30 - potentials.count).times do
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

  def generate_future_events
    return if horse.future_events.exists?(event_type: %w[retire die])

    retire_date = generate_retirement_date(horse.date_of_birth, horse.gender)
    death_date = generate_death_date(horse.date_of_birth)

    if death_date > retire_date
      event = Horses::FutureEvent.new(horse:, event_type: "retire", date: retire_date)
      event.save(validate: false)
    end
    event = Horses::FutureEvent.new(horse:, event_type: "die", date: death_date)
    event.save(validate: false)
  end

  def generate_death_date(date_of_birth)
    death_age = rand(15..25)
    if rand(1..3) < 3
      death_age += rand(1..2)
    elsif rand(1..3) == 1
      death_age -= rand(1..2)
    end

    death_year = date_of_birth.year + death_age
    death_month = rand(1..12)
    death_day = rand(1..Time.days_in_month(death_month, death_year))
    Date.new(death_year, death_month, death_day)
  end

  def generate_retirement_date(date_of_birth, gender)
    retire_age = if %w[colt gelding stallion].include?(gender)
      rand(12..18)
    else
      rand(17..23)
    end
    if rand(1..3) < 3
      retire_age += rand(1..2)
    else
      retire_age -= rand(1..2)
    end

    retire_year = date_of_birth.year + retire_age
    retire_month = rand(1..12)
    retire_day = rand(1..Time.days_in_month(retire_month, retire_year))
    Date.new(retire_year, retire_month, retire_day)
  end

  def generate_racing_stats(quality:)
    weight = generate_stat(:weight, quality)
    if horse.appearance.max_height < 15.2
      weight -= rand(1..5)
    elsif horse.appearance.max_height > 16.3
      weight += rand(1..5)
    end
    weight.clamp(Config::Racing.dig(:stats, :weight, :min), Config::Racing.dig(:stats, :weight, :max))
    peak_start_date = generate_peak_start_date
    stats = Racing::RacingStats.create!(
      horse:,
      acceleration: generate_stat(:acceleration, quality),
      average_speed: generate_stat(:average_speed, quality),
      break_speed: generate_stat(:break_speed, quality),
      closing: generate_stat(:closing, quality),
      consistency: generate_stat(:consistency, quality),
      courage: generate_stat(:courage, quality),
      dirt: generate_stat(:dirt, quality),
      energy: 100,
      energy_regain: generate_stat(:energy_regain, quality),
      fitness: 100,
      leading: generate_stat(:leading, quality),
      loaf_percent: generate_stat(:loaf_percent, quality),
      loaf_threshold: generate_stat(:loaf_threshold, quality),
      max_speed: generate_stat(:max_speed, quality),
      midpack: generate_stat(:midpack, quality),
      min_speed: generate_stat(:min_speed, quality),
      natural_energy_current: 100.0,
      natural_energy_gain: generate_stat(:natural_energy_gain, quality).fdiv(1000),
      natural_energy_loss: generate_stat(:natural_energy_loss, quality),
      off_pace: generate_stat(:off_pace, quality),
      peak_start_date:,
      peak_end_date: generate_peak_end_date(horse, peak_start_date),
      pissy: generate_stat(:pissy, quality),
      ratability: generate_stat(:ratability, quality),
      soundness: generate_stat(:soundness, quality) - inbred_soundness,
      stamina: generate_stat(:stamina, quality),
      steeplechase: generate_stat(:steeplechase, quality),
      strides_per_second: generate_stat(:strides_per_second, quality).fdiv(1000),
      sustain: generate_stat(:sustain, quality),
      track_fast: generate_stat(:track_fast, quality),
      track_good: generate_stat(:track_good, quality),
      track_slow: generate_stat(:track_slow, quality),
      track_wet: generate_stat(:track_wet, quality),
      traffic: generate_stat(:traffic, quality),
      turf: generate_stat(:turf, quality),
      turning: generate_stat(:turning, quality),
      weight:,
      xp_current: 0,
      xp_rate: generate_stat(:xp_rate, quality)
    )
    stats.pick_desired_equipment
    stats
  end

  def generate_peak_end_date(quality, start_date)
    days = []
    sire_days = if horse.sire
      (horse.sire.racing_stats.peak_end_date - horse.sire.racing_stats.peak_start_date).to_i
    else
      0
    end
    sire_bpf.times do |n|
      days << sire_days
    end
    dam_days = if horse.dam
      (horse.dam.racing_stats.peak_end_date - horse.dam.racing_stats.peak_start_date).to_i
    else
      0
    end
    dam_bpf.times do |n|
      days << dam_days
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
    (30 - days.count).times do
      days << rand(min_day..max_day)
    end
    peak_length = days.sum(0).fdiv(30).round.clamp(min_day_range, max_day_range)
    start_date + peak_length.days
  end

  def generate_peak_start_date
    days = []
    sire_days = if horse.sire
      (horse.sire.racing_stats.peak_start_date - horse.sire.date_of_birth).to_i
    else
      0
    end
    sire_bpf.times do |n|
      days << sire_days
    end
    dam_days = if horse.dam
      (horse.dam.racing_stats.peak_start_date - horse.dam.date_of_birth).to_i
    else
      0
    end
    dam_bpf.times do |n|
      days << dam_days
    end
    min_day_range = Config::Racing.dig(:stats, :peak_start_age_days, :min)
    max_day_range = Config::Racing.dig(:stats, :peak_start_age_days, :max)
    (30 - days.count).times do
      days << rand(min_day_range..max_day_range)
    end
    days_old = days.sum(0).fdiv(30).round.clamp(min_day_range, max_day_range)
    horse.date_of_birth + days_old.days
  end

  def generate_stat(stat, quality)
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
    # up to 15 for dam based on BPF
    dam_bpf.times do |n|
      parent_stats << horse.dam.send(record).send(stat.to_sym)
    end
    if dam_bpf > 5
      (dam_bpf - 5).times do
        parent_stats << horse.dam.send(record).send(stat.to_sym)
      end
    end
    # extra for stud if inbred
    sire_inbred = inbreeding[:grandparents].key?(horse.sire_id) || inbreeding[:great_grandparents].key?(horse.sire_id)
    if sire_inbred
      if inbreeding[:grandparents].key?(horse.sire_id)
        inbreeding[:grandparents][horse.sire_id].times do
          parent_stats << horse.sire.send(record).send(stat.to_sym)
        end
      end
      if inbreeding[:great_grandparents].key?(horse.sire_id)
        inbreeding[:great_grandparents][horse.sire_id].times do
          parent_stats << horse.sire.send(record).send(stat.to_sym)
        end
      end
    end
    # extra for dam if inbred
    dam_inbred = inbreeding[:grandparents].key?(horse.dam_id) || inbreeding[:great_grandparents].key?(horse.dam_id)
    if dam_inbred
      if inbreeding[:grandparents].key?(horse.dam_id)
        inbreeding[:grandparents][horse.dam_id].times do
          parent_stats << horse.dam.send(record).send(stat.to_sym)
        end
      end
      if inbreeding[:great_grandparents].key?(horse.dam_id)
        inbreeding[:great_grandparents][horse.dam_id].times do
          parent_stats << horse.dam.send(record).send(stat.to_sym)
        end
      end
    end
    if parent_stats.size > 32
      parent_stats = parent_stats.sample(32)
    else
      (32 - parent_stats.size).times do
        parent_stats << generate_random_stat(stat, quality)
      end
    end

    # grandparents = 16 slots: 3-4 per grandparent (based on BPF and/or inbreeding) + rest random
    grandparent_stats = []
    if horse.sire&.sire
      sire_bpf = horse.sire.sire.breeding_stats.breeding_potential_grandparent
      grandparent_stats << horse.sire.sire.send(record).send(stat.to_sym)
      grandparent_stats << horse.sire.sire.send(record).send(stat.to_sym)
      if sire_bpf > 5
        grandparent_stats << horse.sire.sire.send(record).send(stat.to_sym)
      end
      if inbreeding[:grandparents].key?(horse.sire.sire_id) || inbreeding[:great_grandparents].key?(horse.sire.sire_id)
        grandparent_stats << horse.sire.sire.send(record).send(stat.to_sym)
      end
    end
    if horse.sire&.dam
      dam_bpf = horse.sire.dam.breeding_stats.breeding_potential_grandparent
      grandparent_stats << horse.sire.dam.send(record).send(stat.to_sym)
      grandparent_stats << horse.sire.dam.send(record).send(stat.to_sym)
      if dam_bpf > 5
        grandparent_stats << horse.sire.dam.send(record).send(stat.to_sym)
      end
      if inbreeding[:grandparents].key?(horse.sire.dam_id) || inbreeding[:great_grandparents].key?(horse.sire.dam_id)
        grandparent_stats << horse.sire.dam.send(record).send(stat.to_sym)
      end
    end
    if horse.dam&.sire
      sire_bpf = horse.dam.sire.breeding_stats.breeding_potential_grandparent
      grandparent_stats << horse.dam.sire.send(record).send(stat.to_sym)
      grandparent_stats << horse.dam.sire.send(record).send(stat.to_sym)
      if sire_bpf > 5
        grandparent_stats << horse.dam.sire.send(record).send(stat.to_sym)
      end
      if inbreeding[:grandparents].key?(horse.dam.sire_id) || inbreeding[:great_grandparents].key?(horse.dam.sire_id)
        grandparent_stats << horse.dam.sire.send(record).send(stat.to_sym)
      end
    end
    if horse.dam&.dam
      dam_bpf = horse.dam.dam.breeding_stats.breeding_potential_grandparent
      grandparent_stats << horse.dam.dam.send(record).send(stat.to_sym)
      grandparent_stats << horse.dam.dam.send(record).send(stat.to_sym)
      if dam_bpf > 5
        grandparent_stats << horse.dam.dam.send(record).send(stat.to_sym)
      end
      if inbreeding[:grandparents].key?(horse.dam.dam_id) || inbreeding[:great_grandparents].key?(horse.dam.dam_id)
        grandparent_stats << horse.dam.dam.send(record).send(stat.to_sym)
      end
    end
    if grandparent_stats.size > 16
      grandparent_stats = grandparent_stats.sample(16)
    else
      (16 - grandparent_stats.size).times do
        grandparent_stats << generate_random_stat(stat, quality)
      end
    end

    # great-grandparents = 8 slots: 1 per great-grandparent (filled with random if no great-grandparents)
    great_grandparent_stats = []
    if horse.sire&.sire&.sire
      great_grandparent_stats << horse.sire.sire.sire.send(record).send(stat.to_sym)
    end
    if horse.sire&.sire&.dam
      great_grandparent_stats << horse.sire.sire.dam.send(record).send(stat.to_sym)
    end
    if horse.sire&.dam&.sire
      great_grandparent_stats << horse.sire.dam.sire.send(record).send(stat.to_sym)
    end
    if horse.sire&.dam&.dam
      great_grandparent_stats << horse.sire.dam.dam.send(record).send(stat.to_sym)
    end
    if horse.dam&.sire&.sire
      great_grandparent_stats << horse.dam.sire.sire.send(record).send(stat.to_sym)
    end
    if horse.dam&.sire&.dam
      great_grandparent_stats << horse.dam.sire.dam.send(record).send(stat.to_sym)
    end
    if horse.dam&.dam&.sire
      great_grandparent_stats << horse.dam.dam.sire.send(record).send(stat.to_sym)
    end
    if horse.dam&.dam&.dam
      great_grandparent_stats << horse.dam.dam.dam.send(record).send(stat.to_sym)
    end
    if great_grandparent_stats.size > 8
      great_grandparent_stats = great_grandparent_stats.sample(8)
    else
      (8 - great_grandparent_stats.size).times do
        great_grandparent_stats << generate_random_stat(stat, quality)
      end
    end

    overall_stat = (parent_stats + grandparent_stats + great_grandparent_stats).sum(0).fdiv(32 + 16 + 8).round
    overall_stat.clamp(Config::Racing.dig(:stats, stat, :min), Config::Racing.dig(:stats, stat, :max))
  end

  def generate_random_stat(stat, quality)
    min_percent = Config::Breedings.dig(:stat_generation, :quality, quality, :min)
    max_percent = Config::Breedings.dig(:stat_generation, :quality, quality, :max)
    min_stat = (Config::Racing.dig(:stats, stat, :min) * min_percent).round.clamp(Config::Racing.dig(:stats, stat, :min), Config::Racing.dig(:stats, stat, :max))
    max_stat = (Config::Racing.dig(:stats, stat, :max) * max_percent).round.clamp(Config::Racing.dig(:stats, stat, :min), Config::Racing.dig(:stats, stat, :max))
    rand(min_stat..max_stat)
  end

  def determine_foal_quality
    return rand(3..8) unless horse.sire && horse.dam

    sire_quality = parent_quality_index(horse.sire, :sire)
    dam_quality = parent_quality_index(horse.dam, :dam)

    foal_quality = (sire_quality + dam_quality).fdiv(2).round

    foal_quality = if foal_quality < -70
      1
    elsif foal_quality >= -70 && foal_quality < -50
      2
    elsif foal_quality >= -50 && foal_quality < -30
      3
    elsif foal_quality >= -30 && foal_quality < -10
      4
    elsif foal_quality >= -10 && foal_quality < 10
      5
    elsif foal_quality >= 10 && foal_quality < 30
      6
    elsif foal_quality >= 30 && foal_quality < 50
      7
    elsif foal_quality >= 50 && foal_quality < 70
      8
    elsif foal_quality >= 70 && foal_quality < 90
      9
    else
      10
    end

    chance = rand(1..40)
    random_quality = rand(1..2)

    if foal_quality > 8
      foal_quality = if chance < 5
        (random_quality == 1) ? 9 : 10
      elsif chance > 4 && chance < 20
        (random_quality == 1) ? 7 : 8
      elsif chance > 19 && chance < 30
        (random_quality == 1) ? 5 : 6
      elsif chance > 29 && chance < 37
        (random_quality == 1) ? 3 : 4
      else
        2
      end
    elsif foal_quality > 6 && foal_quality < 9
      foal_quality = if chance < 3
        (random_quality == 1) ? 9 : 10
      elsif chance > 2 && chance < 18
        (random_quality == 1) ? 7 : 8
      elsif chance > 17 && chance < 29
        (random_quality == 1) ? 5 : 6
      elsif chance > 28 && chance < 39
        (random_quality == 1) ? 3 : 4
      else
        2
      end
    elsif foal_quality > 4 && foal_quality < 7
      foal_quality = if chance == 1
        9
      elsif chance > 1 && chance < 13
        (random_quality == 1) ? 7 : 8
      elsif chance > 12 && chance < 28
        (random_quality == 1) ? 5 : 6
      elsif chance > 27 && chance < 39
        (random_quality == 1) ? 3 : 4
      else
        2
      end
    elsif foal_quality > 2 && foal_quality < 5
      foal_quality = if chance == 1
        9
      elsif chance > 1 && chance < 12
        (random_quality == 1) ? 7 : 8
      elsif chance > 11 && chance < 23
        (random_quality == 1) ? 5 : 6
      elsif chance > 22 && chance < 38
        (random_quality == 1) ? 3 : 4
      else
        (random_quality == 1) ? 1 : 2
      end
    elsif foal_quality < 3
      foal_quality = if chance == 1
        9
      elsif chance > 1 && chance < 10
        (random_quality == 1) ? 7 : 8
      elsif chance > 10 && chance < 20
        (random_quality == 1) ? 5 : 6
      elsif chance > 20 && chance < 30
        (random_quality == 1) ? 3 : 4
      else
        (random_quality == 1) ? 1 : 2
      end
    end

    foal_quality
  end

  def parent_quality_index(parent, type)
    quality = parent.quantify

    bpf = (type == :sire) ? sire_bpf : dam_bpf
    if bpf < 3
      quality -= 10
    elsif bpf > 8
      quality += 10
    end

    quality
  end

  def inbred_soundness
    soundness = 0
    soundness += inbreeding[:grandparents].count * 0.5
    soundness += inbreeding[:great_grandparents].count * 0.25
    soundness.ceil
  end

  def calculate_inbreeding(stud, mare)
    @inbreeding = { grandparents: [], great_grandparents: [] }
    grandparents = [stud&.sire, stud&.dam, mare&.sire, mare&.dam].compact_blank
    counts = grandparents.group_by { |i| i }.map { |k, v| [k.id, v.count] }
    inbreeding[:grandparents] = Hash[*counts.flatten].reject { |k, v| v == 1 }
    great_grandparents = []
    grandparents.map { |gp|
      great_grandparents << gp.sire_id
      great_grandparents << gp.dam_id
    }
    great_grandparents.compact_blank!
    counts = great_grandparents.group_by { |i| i }.map { |k, v| [k, v.count] }
    inbreeding[:great_grandparents] = Hash[*counts.flatten]
    inbreeding[:great_grandparents] = Hash[*counts.flatten].reject { |k, v| v == 1 }

    inbreeding
  end

  def location_bred
    horse.manager.racetrack.location
  end
end

