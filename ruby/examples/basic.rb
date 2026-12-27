# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/gpu"

client = HiTechCloudGpu::Client.new
begin
  puts client.services.service.inspect
rescue HiTechCloudGpu::Error => e
  warn "#{e.class}: #{e.message}"
end
