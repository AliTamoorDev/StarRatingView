# StarRatingView

[![Swift Version](https://img.shields.io/badge/Swift-5.8-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%2015.0+-lightgrey.svg)](https://developer.apple.com/ios/)
[![SPM Compatible](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A beautiful, customizable, and interactive star rating component for SwiftUI. Perfect for displaying product ratings, user reviews, or collecting user feedback in your iOS applications.

![StarRatingView Demo](https://via.placeholder.com/600x200/FFFFFF/000000?text=Star+Rating+View+Demo)

## Features

- 🎨 **Fully Customizable** - Colors, sizes, spacing, and number of stars
- ⭐ **Multiple Fill Modes** - Full, half, or precise star filling
- 👆 **Interactive & Static Modes** - Use as an input control or display-only component
- 🎯 **Precise Touch Handling** - Supports tap and drag gestures for smooth interactions
- 📱 **SwiftUI Native** - Built with modern SwiftUI for seamless integration
- 🚀 **Lightweight** - Zero dependencies, pure Swift implementation
- ♿ **Accessible** - Designed with accessibility in mind

## Requirements

- iOS 15.0+
- Swift 5.8+
- Xcode 14.0+

## Installation

### Swift Package Manager

Add StarRatingView to your project using Swift Package Manager:

1. In Xcode, go to **File > Add Package Dependencies...**
2. Enter the repository URL:
   ```
   https://github.com/yourusername/StarRatingView.git
   ```
3. Select the version you want to use
4. Click **Add Package**

Or add it to your `Package.swift` file:

```swift
dependencies: [
    .package(url: "https://github.com/yourusername/StarRatingView.git", from: "1.0.0")
]
```

## Usage

### Basic Usage

Import the package and use the `StarRatingView` in your SwiftUI views:

```swift
import SwiftUI
import StarRatingView

struct ContentView: View {
    var body: some View {
        StarRatingView(rating: 4.5)
    }
}
```

### Interactive Rating

Enable user interaction to allow rating selection:

```swift
import SwiftUI
import StarRatingView

struct InteractiveRatingView: View {
    @State private var userRating: Double = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Rate this product")
                .font(.headline)
            
            StarRatingView(
                rating: userRating,
                configuration: StarRatingModel(
                    starSize: 32,
                    isInteractive: true
                ),
                onRatingChanged: { newRating in
                    userRating = newRating
                }
            )
            
            Text("Your rating: \(userRating, specifier: "%.1f")")
                .foregroundColor(.secondary)
        }
        .padding()
    }
}
```

### Custom Configuration

Customize the appearance and behavior:

```swift
StarRatingView(
    rating: 3.7,
    configuration: StarRatingModel(
        totalStars: 5,
        starSize: 24,
        starSpacing: 8,
        filledColor: .orange,
        emptyColor: .gray.opacity(0.3),
        fillMode: .precise,
        isInteractive: false
    )
)
```

## Configuration Options

### StarRatingModel

The `StarRatingModel` struct provides comprehensive customization options:

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `totalStars` | `Int` | `5` | Number of stars to display |
| `starSize` | `CGFloat` | `16` | Size of each star in points |
| `starSpacing` | `CGFloat` | `4` | Spacing between stars in points |
| `filledColor` | `Color` | `.yellow` | Color for filled portions of stars |
| `emptyColor` | `Color` | `.gray` | Color for empty portions of stars |
| `fillMode` | `StarFillMode` | `.precise` | How stars are filled (see below) |
| `isInteractive` | `Bool` | `false` | Enable/disable user interaction |

### StarFillMode

Control how star ratings are displayed:

- **`.full`** - Only full stars (e.g., 3.7 → 4 stars)
- **`.half`** - Half star increments (e.g., 3.7 → 3.5 stars)
- **`.precise`** - Exact fill percentage (e.g., 3.7 → 3.7 stars)

```swift
// Full stars only
StarRatingView(
    rating: 3.7,
    configuration: StarRatingModel(fillMode: .full)
)

// Half star increments
StarRatingView(
    rating: 3.7,
    configuration: StarRatingModel(fillMode: .half)
)

// Precise filling (default)
StarRatingView(
    rating: 3.7,
    configuration: StarRatingModel(fillMode: .precise)
)
```

## Examples

### Product Review Display

```swift
struct ProductCard: View {
    let productName: String
    let rating: Double
    let reviewCount: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(productName)
                .font(.headline)
            
            HStack(spacing: 8) {
                StarRatingView(
                    rating: rating,
                    configuration: StarRatingModel(
                        starSize: 14,
                        starSpacing: 2,
                        filledColor: .orange
                    )
                )
                
                Text("\(rating, specifier: "%.1f") (\(reviewCount))")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}
```

### Custom Color Scheme

```swift
// Dark mode optimized
StarRatingView(
    rating: 4.2,
    configuration: StarRatingModel(
        starSize: 28,
        filledColor: .yellow,
        emptyColor: Color(white: 0.3)
    )
)

// Brand colors
StarRatingView(
    rating: 4.8,
    configuration: StarRatingModel(
        starSize: 20,
        filledColor: Color(red: 1.0, green: 0.4, blue: 0.0),
        emptyColor: .gray.opacity(0.2)
    )
)
```

### Different Star Counts

```swift
VStack(spacing: 16) {
    // 3-star rating
    StarRatingView(
        rating: 2.5,
        configuration: StarRatingModel(totalStars: 3)
    )
    
    // 10-star rating
    StarRatingView(
        rating: 7.8,
        configuration: StarRatingModel(
            totalStars: 10,
            starSize: 12,
            starSpacing: 2
        )
    )
}
```

### Rating Input Form

```swift
struct FeedbackForm: View {
    @State private var serviceRating: Double = 0
    @State private var qualityRating: Double = 0
    @State private var valueRating: Double = 0
    
    var body: some View {
        Form {
            Section("Rate Your Experience") {
                ratingRow(title: "Service", rating: $serviceRating)
                ratingRow(title: "Quality", rating: $qualityRating)
                ratingRow(title: "Value", rating: $valueRating)
            }
            
            Section {
                Button("Submit Feedback") {
                    submitFeedback()
                }
            }
        }
    }
    
    private func ratingRow(title: String, rating: Binding<Double>) -> some View {
        HStack {
            Text(title)
                .frame(width: 80, alignment: .leading)
            
            StarRatingView(
                rating: rating.wrappedValue,
                configuration: StarRatingModel(
                    starSize: 24,
                    isInteractive: true
                ),
                onRatingChanged: { newValue in
                    rating.wrappedValue = newValue
                }
            )
            
            Spacer()
            
            Text("\(rating.wrappedValue, specifier: "%.0f")")
                .foregroundColor(.secondary)
                .frame(width: 30)
        }
    }
    
    private func submitFeedback() {
        // Handle feedback submission
        print("Ratings - Service: \(serviceRating), Quality: \(qualityRating), Value: \(valueRating)")
    }
}
```

## Architecture

StarRatingView follows the MVVM (Model-View-ViewModel) pattern:

- **Model** (`StarRatingModel`) - Configuration and styling options
- **View** (`StarRatingView`) - SwiftUI view composition and rendering
- **ViewModel** (`StarRatingViewModel`) - Business logic and state management
- **Shape** (`StarShapeView`) - Custom star shape drawing

This separation ensures testability, maintainability, and clean code organization.

## Performance

StarRatingView is optimized for performance:

- Efficient rendering using SwiftUI's native views
- Minimal recomputations with `@StateObject` and `@Published`
- Lightweight gesture handling
- No external dependencies

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## Testing

Run tests using Xcode:

```bash
swift test
```

Or in Xcode: **Product > Test** (⌘U)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**Ali Tamoor**

- Created: January 5, 2026

## Changelog

### Version 1.0.0
- Initial release
- Full, half, and precise star fill modes
- Interactive and static display modes
- Comprehensive customization options
- Tap and drag gesture support

## Acknowledgments

- Built with ❤️ using SwiftUI
- Inspired by the need for a modern, flexible star rating component

---

If you find this package useful, please consider giving it a ⭐️ on GitHub!

