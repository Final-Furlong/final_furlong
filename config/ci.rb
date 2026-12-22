# Run using bin/ci

CI.run do
  external_ci = ENV.fetch("EXTERNAL_CI", false)
  ENV.fetch("LIMITED_CI", false)
  ci_type = ENV.fetch("CI_TYPE", "all")

  if ci_type == "style" || ci_type == "all"
    step "Style: Ruby", "bundle exec rubocop"
    # step "Style: Slim", "SLIM_LINT_RUBOCOP_CONF=.rubocop_slim.yml bundle exec slim-lint"
    step "Style: JS", "pnpm biome ci app/javascript"
    step "Style: CSS", "pnpm biome ci app/assets"
    step "Style: I18n", "bin/i18n-tasks health"
  end

  if ci_type == "security" || ci_type == "all"
    step "Setup", external_ci ? "bin/rails assets:precompile" : "bin/setup test"
    step "Security: Gem audit", "bin/bundler-audit --config .bundler-audit.yml"
    step "Security: PNPM vulnerability audit", "pnpm audit --ignore-unfixable --prod"
    step "Security: Brakeman code analysis", "bin/brakeman --quiet --no-pager --exit-on-warn --exit-on-error"
  end

  if ci_type == "performance" || ci_type == "all"
    step "Setup", external_ci ? "bin/rails assets:precompile" : "bin/setup test"
    step "Performance: Active Record Doctor", "bundle exec rake active_record_doctor"
  end

  if ci_type == "tests" || ci_type == "all"
    step "Setup", external_ci ? "bin/rails assets:precompile" : "bin/setup test"
    if external_ci
      step "Debug 1", "node --version"
      step "Debug 2", "npm --version"
      step "Debug 3", 'bundle exec ruby -e \'require "playwright"; puts "Expected Playwright: #{Playwright::COMPATIBLE_PLAYWRIGHT_VERSION}"\''
    end

    step "Tests: Setup", "npx playwright install --with-deps chromium" if external_ci
    step "Tests: Debug", "du -sh ~/.cache/ms-playwright || true;  find ~/.cache/ms-playwright -maxdepth 2 -type f | head -30; df -h" if external_ci
    step "Tests: Rails", external_ci ? "bin/rspec --format RspecJunitFormatter --out report.xml --format progress" : "bin/rspec"
    unless external_ci
      step "Tests: Migrations", "RAILS_ENV=test bin/rails db:drop && RAILS_ENV=test bin/rails db:create && RAILS_ENV=test bin/rails db:migrate"
      step "Tests: Seeds", "RAILS_ENV=test bin/rails db:seed:replant"
    end
  end

  # Optional: set a green GitHub commit status to unblock PR merge.
  # Requires the `gh` CLI and `gh extension install basecamp/gh-signoff`.
  unless external_ci
    if success?
      step "Signoff: All systems go. Ready for merge and deploy.", "gh signoff"
    else
      failure "Signoff: CI failed. Do not merge or deploy.", "Fix the issues and try again."
    end
  end
end
