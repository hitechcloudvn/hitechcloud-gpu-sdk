<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Cloud GPU: Điều khiển Cloud GPU, tường lửa, instance, volume và cluster AI Factory bằng code"></p>

# SDK HiTechCloud Cloud GPU

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho dịch vụ Cloud GPU NVIDIA và HiTechCloud AI Factory trong User API. Dành cho đội ngũ học máy muốn bật GPU khi có việc và tắt khi xong. Bạn cần tài khoản my.hitechcloud.vn và token cá nhân; OTE mô phỏng thao tác ghi.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-gpu-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-gpu-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Chạy được những gì: Điều khiển Cloud GPU; Instance AI Factory; Volume và khoá SSH; Cluster; Cho cả máy chủ và di động; Sandbox OTE"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Chọn loại máy → Tạo instance → Huấn luyện → Xoá hoặc dừng"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | Bearer token: token cá nhân `hbuat_…`, hoặc JWT |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/ai-platform](https://hitechcloud.vn/ai-platform), [/gpu-clusters](https://hitechcloud.vn/gpu-clusters), [/gpu-instance](https://hitechcloud.vn/gpu-instance), [/model-as-a-service-maas](https://hitechcloud.vn/model-as-a-service-maas), [/nvidia-b300-sxm6](https://hitechcloud.vn/nvidia-b300-sxm6), [/nvidia-dgx-b200](https://hitechcloud.vn/nvidia-dgx-b200), [/nvidia-dgx-h100](https://hitechcloud.vn/nvidia-dgx-h100) |
| Package Laravel | [hitechcloudvn/hitechcloud-gpu-laravel](https://github.com/hitechcloudvn/hitechcloud-gpu-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/releases/download/v0.3.0/hitechcloud-gpu-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-gpu @ git+https://github.com/hitechcloudvn/hitechcloud-gpu-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-gpu-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/gpu-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/gpu-sdk)) |
| Java 17+ | tải `hitechcloud-gpu-0.3.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-gpu:0.3.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Gpu.0.3.0.nupkg` trong release (`dotnet add package HiTechCloud.Gpu` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-gpu", git: "https://github.com/hitechcloudvn/hitechcloud-gpu-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-gpu` ([crates.io](https://crates.io/crates/hitechcloud-gpu)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-gpu-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-gpu-sdk.git", from: "0.3.0")`, product `HiTechCloudGpu` |
| Dart 3.3+ / Flutter | `hitechcloud_gpu: {git: {url: https://github.com/hitechcloudvn/hitechcloud-gpu-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_gpu` khi đã lên pub.dev) |

## Bắt đầu nhanh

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

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: token cá nhân `hbuat_…`, hoặc JWT |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo token cá nhân tại my.hitechcloud.vn (API & MCP). Nếu cần đăng nhập bằng email, mật khẩu và 2FA, có tự làm mới token, hãy dùng [SDK User API](https://github.com/hitechcloudvn/hitechcloud-sdk).

## Sandbox OTE

`ote` (https://ote.hitechcloud.vn/api) là môi trường thử nghiệm (Operational Test Environment) của User API. Đăng nhập bằng tài khoản hoặc token my.hitechcloud.vn của chính bạn: các endpoint đọc trả dữ liệu thật, chỉ đọc; mọi thao tác ghi (đặt hàng, thanh toán, gia hạn, huỷ, DNS, hạ tầng) được mô phỏng trong sandbox riêng với id 700000000–799999999 và không bao giờ chạm vào tài khoản thật. Đặt lại sandbox bằng `POST /ote/reset`, xem trạng thái bằng `GET /ote/state` (tức `https://ote.hitechcloud.vn/api/ote/reset` và `/ote/state`); phản hồi có header `X-HiTechCloud-Environment: ote`. Tài liệu: <https://ote.hitechcloud.vn/docs>.

Chọn bằng `HITECHCLOUD_ENV=ote` (hoặc `HITECHCLOUD_API_URL=ote`), hoặc trong code:

| Ngôn ngữ | Tuỳ chọn |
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

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
|---|---|---|
| `gpu-instance` | [GPU Instance](https://hitechcloud.vn/gpu-instance) | `gpu-cloud`, `nvidia-l40s`, `nvidia-l40`, `nvidia-a10g`, `nvidia-a30`, `nvidia-a40`, `nvidia-a16`, `-nvidia-a4000`, `nvidia-rtx-4000-ada`, `nvidia-a5000`, `nvidia-a6000`, `nvidia-rtx-6000-ada`, `nvidia-rtx-pro-6000`, `nvidia-l4`, `rtx-5090`, `nvidia-rtx-4090`, `nvidia-v100`, `nvidia-a100-pcie` |
| `nvidia-b300` | [NVIDIA B300 SXM6](https://hitechcloud.vn/nvidia-b300-sxm6) | `nvidia--b300-sxm6` |
| `nvidia-dgx-b200` | [NVIDIA DGX B200](https://hitechcloud.vn/nvidia-dgx-b200) | `nvidia-dgx-b200` |
| `nvidia-dgx-h100` | [NVIDIA DGX H100](https://hitechcloud.vn/nvidia-dgx-h100) | `nvidia-dgx-h100`, `nvidia-dgx-h200`, `nvidia-dgx-a100` |
| `gpu-clusters` | [GPU Clusters](https://hitechcloud.vn/gpu-clusters) | `gpu-cloud` |
| `model-as-a-service` | [Model as a Service (MaaS)](https://hitechcloud.vn/model-as-a-service-maas) | `model-as-a-service--vmaas-` |
| `ai-platform` | [AI Platform](https://hitechcloud.vn/ai-platform) | `ai-platform`, `notebook-instance` |

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `services` | GET | `/service` | Liệt kê dịch vụ |
| `services` | GET | `/service/{id}` | Chi tiết dịch vụ |
| `services` | GET | `/service/{id}/methods` | Liệt kê thao tác mà dịch vụ hỗ trợ |
| `services` | POST | `/service/{id}/cancel` | Huỷ dịch vụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Nhãn dịch vụ |
| `services` | POST | `/service/{id}/label` | Đổi nhãn dịch vụ |
| `services` | POST | `/service/{id}/renew` | Gia hạn dịch vụ thủ công **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | Liệt kê chu kỳ thanh toán |
| `services` | POST | `/service/{id}/cycle` | Đổi chu kỳ thanh toán |
| `cloudGpu` | PUT | `/service/{id}/vms/reboot` | Khởi động lại máy ảo |
| `cloudGpu` | PUT | `/service/{id}/vms/stop` | Dừng máy ảo |
| `cloudGpu` | PUT | `/service/{id}/vms/start` | Bật máy ảo |
| `cloudGpu` | GET | `/service/{id}/vms/firewall` | Xem luật tường lửa |
| `cloudGpu` | POST | `/service/{id}/vms/firewall` | Thêm luật tường lửa |
| `cloudGpu` | DELETE | `/service/{id}/vms/firewall/{position}` | Xoá luật tường lửa |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates` | Liệt kê template |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates` | Lưu template |
| `hiTechCloudAiFactory` | GET | `/service/{id}/hitechcloud/mode` | Xem chế độ cấp phát |
| `hiTechCloudAiFactory` | GET | `/service/{id}/hitechcloud/examples` | Xem ví dụ JSON |
| `hiTechCloudAiFactory` | GET | `/service/{id}/hitechcloud/schema` | Xem schema API |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instances` | Liệt kê instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances` | Tạo instance |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instances/types` | Liệt kê loại instance |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instances/{instance_id}` | Chi tiết instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances/{instance_id}/update` | Cập nhật instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances/{instance_id}/restart` | Khởi động lại instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances/{instance_id}/delete` | Xoá instance **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instance` | Instance của dịch vụ |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/sync` | Đồng bộ tài nguyên dịch vụ |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/restart` | Khởi động lại instance của dịch vụ |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/update` | Cập nhật instance của dịch vụ |
| `hiTechCloudAiFactory` | GET | `/service/{id}/sshkeys` | Liệt kê khoá SSH |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys` | Thêm khoá SSH |
| `hiTechCloudAiFactory` | GET | `/service/{id}/sshkeys/{key_id}` | Xem khoá SSH |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys/{key_id}/delete` | Xoá khoá SSH **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys/{key_id}/setdefault` | Đặt khoá SSH mặc định |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes` | Liệt kê volume |
| `hiTechCloudAiFactory` | POST | `/service/{id}/volumes` | Tạo volume |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes/types` | Liệt kê loại volume |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes/{volume_id}` | Chi tiết volume |
| `hiTechCloudAiFactory` | POST | `/service/{id}/volumes/{volume_id}/delete` | Xoá volume **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates/featured` | Liệt kê template có sẵn |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates/{template_id}` | Chi tiết template |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates/{template_id}/update` | Cập nhật template |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates/{template_id}/delete` | Xoá template **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters` | Liệt kê cluster |
| `hiTechCloudAiFactory` | POST | `/service/{id}/clusters` | Tạo cluster |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters/types` | Liệt kê loại cluster |
| `hiTechCloudAiFactory` | GET | `/service/{id}/cluster` | Cluster của dịch vụ |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters/{cluster_id}` | Chi tiết cluster |
| `hiTechCloudAiFactory` | POST | `/service/{id}/clusters/{cluster_id}/delete` | Xoá cluster **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `shadeform` | GET | `/service/{id}/shadeform/status` | Trạng thái instance |
| `shadeform` | POST | `/service/{id}/shadeform/power` | Thao tác nguồn |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error": ["<code>"]}`.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
