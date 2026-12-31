describe Game::Activity do
  describe "validations" do
    it { is_expected.to validate_presence_of(:activity_type) }
    it { is_expected.to validate_presence_of(:first_year_points) }
    it { is_expected.to validate_presence_of(:second_year_points) }
    it { is_expected.to validate_presence_of(:older_year_points) }
    it { is_expected.to validate_inclusion_of(:activity_type).in_array(Config::Game.activity_types) }
    it { is_expected.to validate_numericality_of(:first_year_points).only_integer }
    it { is_expected.to validate_numericality_of(:second_year_points).only_integer }
    it { is_expected.to validate_numericality_of(:older_year_points).only_integer }
  end
end

