require "colorize"

def system!(*args)
  log "Executing #{args}"
  if system(*args)
    log "#{args} succeeded", color: :green
  else
    log "#{args} failed", color: :red
    abort # rubocop:disable Rails/Exit
  end
end

# It's helpful to know what messages came from this
# script, so we'll use log instead of `puts`
def log(message, color: :yellow)
  # rubocop:disable Rails/Output
  if color == false
    puts "[ rake/db ] #{message}".uncolorize
  else
    puts "[ rake/db ] #{message}".colorize(color)
  end
  # rubocop:enable Rails/Output
end

