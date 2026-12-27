# hitechcloud-gpu (Ruby)

Official Ruby SDK for HiTechCloud Cloud GPU. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-gpu", git: "https://github.com/hitechcloudvn/hitechcloud-gpu-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/gpu"

client = HiTechCloudGpu::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudGpu::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
