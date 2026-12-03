# Be sure to restart your server when you modify this file.
#
# The secret key base is used to sign and verify cookies. It must never be
# committed to the repository: set it through the SECRET_KEY_BASE environment
# variable (generate one with `bundle exec rake secret`). Outside production a
# random key is generated at boot, which simply invalidates sessions on restart.
RiseRp::Application.config.secret_key_base = ENV.fetch('SECRET_KEY_BASE') do
  raise 'SECRET_KEY_BASE must be set in production' if Rails.env.production?

  require 'securerandom'
  SecureRandom.hex(64)
end
