# frozen_string_literal: true

module Rabbitmq
  class Publisher
    def self.publish(event)
      channel = Connection.channel
      queue = channel.queue(event.routing_key, durable: true)

      queue.publish(event.payload.to_json)
    end
  end
end
