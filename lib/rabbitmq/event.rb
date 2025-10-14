# frozen_string_literal: true

module Rabbitmq
  module Event
    attr_reader :payload

    def routing_key
      self.class::ROUTING_KEY
    end

    def publish!
      Rabbitmq::Publisher.publish(self)
    end
  end
end
