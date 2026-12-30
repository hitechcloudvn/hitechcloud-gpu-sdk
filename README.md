<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Cloud GPU SDK: Cloud GPU power, firewall and AI Factory instances, volumes and clusters from code"></p>

# HiTechCloud Cloud GPU SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for NVIDIA Cloud GPU services and HiTechCloud AI Factory in the User API. For machine learning teams that start and stop GPUs around a job instead of leaving them on. You need a my.hitechcloud.vn account with a personal access token; OTE simulates writes.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-gpu-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-gpu-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What you can run: Cloud GPU control; AI Factory instances; Volumes and SSH keys; Clusters; Server and mobile languages; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Choose a type → Create it → Train → Delete or stop"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/ai-platform](https://hitechcloud.vn/ai-platform), [/gpu-clusters](https://hitechcloud.vn/gpu-clusters), [/gpu-instance](https://hitechcloud.vn/gpu-instance), [/model-as-a-service-maas](https://hitechcloud.vn/model-as-a-service-maas), [/nvidia-b300-sxm6](https://hitechcloud.vn/nvidia-b300-sxm6), [/nvidia-dgx-b200](https://hitechcloud.vn/nvidia-dgx-b200), [/nvidia-dgx-h100](https://hitechcloud.vn/nvidia-dgx-h100) |
| Laravel package | [hitechcloudvn/hitechcloud-gpu-laravel](https://github.com/hitechcloudvn/hitechcloud-gpu-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/releases/download/v0.3.0/hitechcloud-gpu-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-gpu @ git+https://github.com/hitechcloudvn/hitechcloud-gpu-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-gpu-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/gpu-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/gpu-sdk)) |
| Java 17+ | download `hitechcloud-gpu-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-gpu:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Gpu.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.Gpu` once published) |
| Ruby 3.1+ | `gem "hitechcloud-gpu", git: "https://github.com/hitechcloudvn/hitechcloud-gpu-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-gpu` ([crates.io](https://crates.io/crates/hitechcloud-gpu)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-gpu-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-gpu-sdk.git", from: "0.3.0")`, product `HiTechCloudGpu` |
| Dart 3.3+ / Flutter | `hitechcloud_gpu: {git: {url: https://github.com/hitechcloudvn/hitechcloud-gpu-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_gpu` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Gpu } from "hitechcloud-gpu";

const client = new Gpu({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.services.service();
```

**Python**

```python
from hitechcloud_gpu import Gpu

client = Gpu()  # reads HITECHCLOUD_* from the environment
result = client.services.service()
```

**Go**

```go
client, err := gpu.NewClient(gpu.Options{}) // reads HITECHCLOUD_*
result, err := client.Services.Service(ctx)
```

**Kotlin**

```kotlin
val client = Gpu() // reads HITECHCLOUD_*
val result = client.services.service() // suspend
```

**Swift**

```swift
let client = try Gpu() // reads HITECHCLOUD_*
let result = try await client.services.service()
```

**Dart / Flutter**

```dart
final client = Gpu(); // reads HITECHCLOUD_*
final result = await client.services.service();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
|---|---|
| TypeScript | `new Gpu({ baseUrl: "ote" })` |
| Python | `Gpu(base_url="ote")` |
| Go | `gpu.NewClient(gpu.Options{BaseURL: "ote"})` |
| PHP | `new GpuClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new GpuClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudGpu::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `Gpu(ClientOptions(baseUrl = "ote"))` |
| Swift | `Gpu(options: ClientOptions(baseURL: "ote"))` |
| Dart | `Gpu(ClientOptions(baseUrl: 'ote'))` |

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
|---|---|---|
| `gpu-instance` | [GPU Instance](https://hitechcloud.vn/gpu-instance) | `gpu-cloud`, `nvidia-l40s`, `nvidia-l40`, `nvidia-a10g`, `nvidia-a30`, `nvidia-a40`, `nvidia-a16`, `-nvidia-a4000`, `nvidia-rtx-4000-ada`, `nvidia-a5000`, `nvidia-a6000`, `nvidia-rtx-6000-ada`, `nvidia-rtx-pro-6000`, `nvidia-l4`, `rtx-5090`, `nvidia-rtx-4090`, `nvidia-v100`, `nvidia-a100-pcie` |
| `nvidia-b300` | [NVIDIA B300 SXM6](https://hitechcloud.vn/nvidia-b300-sxm6) | `nvidia--b300-sxm6` |
| `nvidia-dgx-b200` | [NVIDIA DGX B200](https://hitechcloud.vn/nvidia-dgx-b200) | `nvidia-dgx-b200` |
| `nvidia-dgx-h100` | [NVIDIA DGX H100](https://hitechcloud.vn/nvidia-dgx-h100) | `nvidia-dgx-h100`, `nvidia-dgx-h200`, `nvidia-dgx-a100` |
| `gpu-clusters` | [GPU Clusters](https://hitechcloud.vn/gpu-clusters) | `gpu-cloud` |
| `model-as-a-service` | [Model as a Service (MaaS)](https://hitechcloud.vn/model-as-a-service-maas) | `model-as-a-service--vmaas-` |
| `ai-platform` | [AI Platform](https://hitechcloud.vn/ai-platform) | `ai-platform`, `notebook-instance` |

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `cloudGpu` | PUT | `/service/{id}/vms/reboot` | Reboot VM |
| `cloudGpu` | PUT | `/service/{id}/vms/stop` | Stop VM |
| `cloudGpu` | PUT | `/service/{id}/vms/start` | Start VM |
| `cloudGpu` | GET | `/service/{id}/vms/firewall` | Get firewall rules |
| `cloudGpu` | POST | `/service/{id}/vms/firewall` | Add firewall rules |
| `cloudGpu` | DELETE | `/service/{id}/vms/firewall/{position}` | Remove firewall rules |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates` | List Templates |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates` | Save Template |
| `hiTechCloudAiFactory` | GET | `/service/{id}/hitechcloud/mode` | Get Provisioning Mode |
| `hiTechCloudAiFactory` | GET | `/service/{id}/hitechcloud/examples` | Get JSON Examples |
| `hiTechCloudAiFactory` | GET | `/service/{id}/hitechcloud/schema` | Get API Schema |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instances` | List Instances |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances` | Create Instance |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instances/types` | List Instance Types |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instances/{instance_id}` | Get Instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances/{instance_id}/update` | Update Instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances/{instance_id}/restart` | Restart Instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances/{instance_id}/delete` | Delete Instance **(real, billable or irreversible)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instance` | Get Service Instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/sync` | Synchronize Service Resource |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/restart` | Restart Service Instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/update` | Update Service Instance |
| `hiTechCloudAiFactory` | GET | `/service/{id}/sshkeys` | List SSH Keys |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys` | Add SSH Key |
| `hiTechCloudAiFactory` | GET | `/service/{id}/sshkeys/{key_id}` | Get SSH Key |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys/{key_id}/delete` | Delete SSH Key **(real, billable or irreversible)** |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys/{key_id}/setdefault` | Set Default SSH Key |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes` | List Volumes |
| `hiTechCloudAiFactory` | POST | `/service/{id}/volumes` | Create Volume |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes/types` | List Volume Types |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes/{volume_id}` | Get Volume |
| `hiTechCloudAiFactory` | POST | `/service/{id}/volumes/{volume_id}/delete` | Delete Volume **(real, billable or irreversible)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates/featured` | List Featured Templates |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates/{template_id}` | Get Template |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates/{template_id}/update` | Update Template |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates/{template_id}/delete` | Delete Template **(real, billable or irreversible)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters` | List Clusters |
| `hiTechCloudAiFactory` | POST | `/service/{id}/clusters` | Create Cluster |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters/types` | List Cluster Types |
| `hiTechCloudAiFactory` | GET | `/service/{id}/cluster` | Get Service Cluster |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters/{cluster_id}` | Get Cluster |
| `hiTechCloudAiFactory` | POST | `/service/{id}/clusters/{cluster_id}/delete` | Delete Cluster **(real, billable or irreversible)** |
| `shadeform` | GET | `/service/{id}/shadeform/status` | Instance Status |
| `shadeform` | POST | `/service/{id}/shadeform/power` | Power Action |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
