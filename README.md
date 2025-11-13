# MVVC Crypto Tracker

MVVC is a SwiftUI cryptocurrency dashboard that showcases modern iOS patterns such as dependency-injected services, async data loading, and rich custom charts.

## Screenshots

<p align="center">
  <img src="MVVC/Assets.xcassets/Screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%20coinList.png" alt="Coin list" width="200">
  <img src="MVVC/Assets.xcassets/Screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%20detail.png" alt="Detail view" width="200">
  <img src="MVVC/Assets.xcassets/Screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%20edit.png" alt="Edit portfolio" width="200">
  <img src="MVVC/Assets.xcassets/Screenshot/Simulator%20Screenshot%20-%20iPhone%2017%20-%20profolio.png" alt="Portfolio summary" width="200">
</p>



## Features

- Live market data with portfolio tracking
- Detail charts with time-based price performance
- Offline-first image caching for coin logos
- Launch and settings experiences tailored for SwiftUI

## Architecture

- **MVVCApp** bootstraps dependency containers for services and view models.
- **Core/Home** hosts the main dashboard, detail flows, and portfolio interactions.
- **Services** wrap API calls, image downloads, and persistence via Core Data.
- **Utilities** provide common helpers for networking, file caching, and formatting.

## Getting Started

- Open `MVVC.xcodeproj` in Xcode 15+
- Run the `MVVC` scheme on iOS 17 simulator or device
- Update API endpoints or mock data in `Services/NetworkingManager.swift` if needed

## Testing

- Unit tests live in `MVVCTests`
- UI smoke tests live in `MVVCUITests`
- Run `Product > Test` in Xcode or `xcodebuild test` from the command line

## License

This project is provided for educational use. Adapt and extend it to suit your needs.

