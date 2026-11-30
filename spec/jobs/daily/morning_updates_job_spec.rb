describe Daily::MorningUpdatesJob, :perform_enqueued_jobs do
  describe "#perform" do
    it "uses fast queue", perform_enqueueed_jobs: false do
      expect do
        described_class.perform_later
      end.to have_enqueued_job.on_queue("latency_30s")
    end

    it "triggers boarding job" do
      expect { described_class.perform_later }.to have_enqueued_job(Horses::UpdateBoardingJob)
    end

    it "triggers leases job" do
      expect { described_class.perform_later }.to have_enqueued_job(Horses::UpdateLeasesJob)
    end

    it "triggers sales job" do
      expect { described_class.perform_later }.to have_enqueued_job(Horses::UpdateSalesJob)
    end

    it "triggers naming job" do
      expect { described_class.perform_later }.to have_enqueued_job(Horses::NameHorsesJob)
    end

    it "triggers babies job" do
      expect { described_class.perform_later }.to have_enqueued_job(Horses::UpdateBabiesJob)
    end

    it "triggers future events jobs" do
      expect { described_class.perform_later }.to have_enqueued_job(Horses::FutureEventsJob)
    end

    it "triggers notifications job" do
      expect { described_class.perform_later }.to have_enqueued_job(Daily::DeleteReadNotificationsJob)
    end

    it "triggers rest days job" do
      expect { described_class.perform_later }.to have_enqueued_job(Racing::RestDayUpdaterJob)
    end

    it "triggers future shipments job" do
      expect { described_class.perform_later }.to have_enqueued_job(Daily::ProcessFutureShipmentsJob)
    end

    it "stores job result" do
      count = described_class.new.class_list.count
      expect { described_class.perform_later }.to change(JobStat, :count).by_at_least(count + 2)
      expect(JobStat.find_by(name: described_class.name)).to have_attributes(outcome: { classes: count + 1 }.stringify_keys)
    end
  end
end

