# frozen_string_literal: true

require 'bunny'

module Rabbitmq
  class Connection
    def self.connection
      @connection ||= Bunny.new(
        ENV.fetch('MESSAGE_BROKER_URL'), vhost: ENV.fetch('MESSAGE_BROKER_VHOST')
      ).start
    end

    def self.channel
      @channel ||= connection.create_channel
    end
  end
end
