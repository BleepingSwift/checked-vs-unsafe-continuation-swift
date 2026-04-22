# CheckedVsUnsafeContinuationSwift

Sample code demonstrating Continuations bridge completion-handler APIs into async/await. The checked variant catches the two ways you can get it wrong, and the unsafe one trusts you completely..

> This project accompanies the article: [withCheckedContinuation vs withUnsafeContinuation in Swift](https://bleepingswift.com/blog/checked-vs-unsafe-continuation-swift)

## Requirements

- Xcode 26.2+
- iOS 26.0+
- Swift 6.0

## Getting Started

1. Clone this repository
2. Run `xcodegen generate` (requires [XcodeGen](https://github.com/yonaskolb/XcodeGen))
3. Open `CheckedVsUnsafeContinuationSwift.xcodeproj`
4. Build and run

## What's Included

- **App.swift**: Source file
- **ContentView.swift**: Source file
- **LocationFetcher.swift**: Source file
- **LegacyWeatherService.swift**: Source file

## Learn More

Read the full article at [BleepingSwift](https://bleepingswift.com/blog/checked-vs-unsafe-continuation-swift) for detailed explanations and additional examples.

## License

MIT License - see [LICENSE](LICENSE) for details.
