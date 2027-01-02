if Rails.env.development?
  require "prosopite/middleware/rack"
  Rails.configuration.middleware.use(Prosopite::Middleware::Rack)
end
Prosopite.enabled = Rails.env.local?
Prosopite.focus_stack_paths = [Rails.root.join("app").to_s]
Prosopite.display_max_n_queries = 3
Prosopite.display_query_count = true
Prosopite.min_duration_ms = 200

# to skip scanning in-line
# Prosopite.pause
# <code that has N+1 queries>
# Prosopite.resume

