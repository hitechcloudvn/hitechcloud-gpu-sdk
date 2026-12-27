# hitechcloud-gpu (Rust)

Official Rust SDK for HiTechCloud Cloud GPU. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-gpu = { git = "https://github.com/hitechcloudvn/hitechcloud-gpu-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_gpu::{Client, Options};

# async fn run() -> Result<(), hitechcloud_gpu::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
