<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Cloud GPU"></p>

# Showcase: SDK HiTechCloud Cloud GPU

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Điều khiển Cloud GPU, tường lửa, instance, volume và cluster AI Factory bằng code.

Tải về: [PowerPoint](hitechcloud-gpu-sdk-vi.pptx) · [PDF](hitechcloud-gpu-sdk-vi.pdf)

## GPU chạy theo công việc

| Trước đây | Với dự án này |
| --- | --- |
| GPU vẫn chạy vì không ai nhớ tắt | Script huấn luyện tự dừng máy khi xong việc |
| Lần thử nghiệm nào cũng cài đặt lại bằng tay | Instance được tạo từ template đã lưu hoặc template có sẵn |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Chạy được những gì

<img src="images/features-vi.png" alt="Điều khiển Cloud GPU; Instance AI Factory; Volume và khoá SSH; Cluster; Cho cả máy chủ và di động; Sandbox OTE">

## Một lượt huấn luyện

<img src="images/flow-vi.png" alt="Chọn loại máy → Tạo instance → Huấn luyện → Xoá hoặc dừng">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 53 endpoint |
| Nhóm endpoint: 4 | services, cloudGpu, hiTechCloudAiFactory và các nhóm khác |
| hitechcloud-gpu-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/gpu-sdk
cargo add hitechcloud-gpu

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-gpu-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Nên biết trước

- **Tạo instance là tốn tiền.** Hãy thử trên OTE: thao tác ghi ở đó là mô phỏng, không tính phí
- **Xoá volume là mất dữ liệu.** Sao chép dữ liệu ra trước khi gọi các hàm xoá
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-gpu-sdk-vi.pdf)
