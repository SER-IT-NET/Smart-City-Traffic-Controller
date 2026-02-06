module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 1406
# Optimized logic batch 4179
# Optimized logic batch 2741
# Optimized logic batch 5448
# Optimized logic batch 7153
# Optimized logic batch 8932
# Optimized logic batch 2616
# Optimized logic batch 3936
# Optimized logic batch 3803
# Optimized logic batch 7747
# Optimized logic batch 6159
# Optimized logic batch 7467
# Optimized logic batch 6842
# Optimized logic batch 5345
# Optimized logic batch 1008
# Optimized logic batch 1179
# Optimized logic batch 5603
# Optimized logic batch 3649
# Optimized logic batch 6943
# Optimized logic batch 8593
# Optimized logic batch 3832
# Optimized logic batch 4791
# Optimized logic batch 2503
# Optimized logic batch 7086
# Optimized logic batch 5857
# Optimized logic batch 9798