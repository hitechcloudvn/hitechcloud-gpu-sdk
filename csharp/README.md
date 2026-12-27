# HiTechCloud Cloud GPU — .NET SDK

NuGet package: `HiTechCloud.Gpu` (.NET 8).

```csharp
using HiTechCloud.Gpu;

var client = new GpuClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.Gpu.Tests`. See the repository [README](../README.md) for the full guide.
