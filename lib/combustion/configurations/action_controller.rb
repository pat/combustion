# frozen_string_literal: true

class Combustion::Configurations::ActionController
  def self.call(config)
    return unless defined?(ActionController::Railtie)

    if Combustion::VersionGate.call("actionpack", "<= 8.1")
      config.action_dispatch.show_exceptions = false
    else
      config.action_dispatch.show_exceptions = :none
    end

    config.action_controller.perform_caching          = false
    config.action_controller.allow_forgery_protection = false
  end
end
