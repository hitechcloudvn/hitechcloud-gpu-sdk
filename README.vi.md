> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Cloud GPU

[![CI](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-gpu-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Quản lý Cloud GPU NVIDIA, hệ DGX, GPU cluster và HiTechCloud AI Factory qua User API.

Bộ SDK chính thức cho **HiTechCloud Cloud GPU** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 53 endpoint trong 4 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | `Authorization: Bearer hbuat_... personal access token or JWT` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/ai-platform](https://hitechcloud.vn/ai-platform), [/gpu-clusters](https://hitechcloud.vn/gpu-clusters), [/gpu-instance](https://hitechcloud.vn/gpu-instance), [/model-as-a-service-maas](https://hitechcloud.vn/model-as-a-service-maas), [/nvidia-b300-sxm6](https://hitechcloud.vn/nvidia-b300-sxm6), [/nvidia-dgx-b200](https://hitechcloud.vn/nvidia-dgx-b200), [/nvidia-dgx-h100](https://hitechcloud.vn/nvidia-dgx-h100) |
| Package Laravel | [hitechcloudvn/hitechcloud-gpu-laravel](https://github.com/hitechcloudvn/hitechcloud-gpu-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Khoá API (hbuat_... personal access token or JWT) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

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

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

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
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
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
| `hiTechCloudAiFactory` | POST | `/service/{id}/instances/{instance_id}/delete` | Delete Instance **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/instance` | Get Service Instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/sync` | Synchronize Service Resource |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/restart` | Restart Service Instance |
| `hiTechCloudAiFactory` | POST | `/service/{id}/instance/update` | Update Service Instance |
| `hiTechCloudAiFactory` | GET | `/service/{id}/sshkeys` | List SSH Keys |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys` | Add SSH Key |
| `hiTechCloudAiFactory` | GET | `/service/{id}/sshkeys/{key_id}` | Get SSH Key |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys/{key_id}/delete` | Delete SSH Key **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | POST | `/service/{id}/sshkeys/{key_id}/setdefault` | Set Default SSH Key |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes` | List Volumes |
| `hiTechCloudAiFactory` | POST | `/service/{id}/volumes` | Create Volume |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes/types` | List Volume Types |
| `hiTechCloudAiFactory` | GET | `/service/{id}/volumes/{volume_id}` | Get Volume |
| `hiTechCloudAiFactory` | POST | `/service/{id}/volumes/{volume_id}/delete` | Delete Volume **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates/featured` | List Featured Templates |
| `hiTechCloudAiFactory` | GET | `/service/{id}/templates/{template_id}` | Get Template |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates/{template_id}/update` | Update Template |
| `hiTechCloudAiFactory` | POST | `/service/{id}/templates/{template_id}/delete` | Delete Template **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters` | List Clusters |
| `hiTechCloudAiFactory` | POST | `/service/{id}/clusters` | Create Cluster |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters/types` | List Cluster Types |
| `hiTechCloudAiFactory` | GET | `/service/{id}/cluster` | Get Service Cluster |
| `hiTechCloudAiFactory` | GET | `/service/{id}/clusters/{cluster_id}` | Get Cluster |
| `hiTechCloudAiFactory` | POST | `/service/{id}/clusters/{cluster_id}/delete` | Delete Cluster **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `shadeform` | GET | `/service/{id}/shadeform/status` | Instance Status |
| `shadeform` | POST | `/service/{id}/shadeform/power` | Power Action |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
