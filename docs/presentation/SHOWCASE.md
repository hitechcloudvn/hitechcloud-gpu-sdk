<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Cloud GPU SDK"></p>

# HiTechCloud Cloud GPU SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Cloud GPU power, firewall and AI Factory instances, volumes and clusters from code.

Download: [PowerPoint](hitechcloud-gpu-sdk-en.pptx) · [PDF](hitechcloud-gpu-sdk-en.pdf)

## GPUs that follow the job

| Before | With this project |
| --- | --- |
| A GPU keeps running because nobody stopped it | The training script stops the machine at the end |
| Every experiment starts with the same manual setup | Instances are created from a saved or featured template |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## What you can run

<img src="images/features-en.png" alt="Cloud GPU control; AI Factory instances; Volumes and SSH keys; Clusters; Server and mobile languages; OTE sandbox">

## One training run

<img src="images/flow-en.png" alt="Choose a type → Create it → Train → Delete or stop">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 53 endpoints |
| Endpoint groups: 4 | services, cloudGpu, hiTechCloudAiFactory and more |
| hitechcloud-gpu-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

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

## Know this first

- **Creating instances costs money.** Use OTE for tests: writes there are simulated and not billed
- **Deleting a volume is final.** Copy the data off before you call the delete methods
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-gpu-sdk-en.pdf)
