# ReusableComponent

A reusable SwiftUI component library built with Swift Package Manager (SPM). Use shared UI components across multiple iOS applications to improve code reuse and maintain a consistent user interface.

## Features

- **PrimaryButton** — A reusable button with a customizable title and action.
- **PrimaryImage** — A reusable image component with a configurable size.
- **CustomTextField** — A reusable text field supporting regular text and secure password input.
- **Swift Package Manager** — Easy integration into multiple iOS projects.

## Requirements

- Xcode 15 or later
- iOS 15.0 or later
- Swift 5.9 or later

## Installation

### Using Xcode

1. Open your iOS project in Xcode.
2. Select **File → Add Package Dependencies**.
3. Enter the repository URL:

   `https://github.com/TamilSts/ReusableComponent.git`

4. Select a version or branch.
5. Add the `DesignSystem` package product to your app target.

## Usage

Import the package into your SwiftUI file:

```swift
import SwiftUI
import DesignSystem
```

### PrimaryButton

```swift
PrimaryButton(title: "Login") {
    print("Login tapped")
}
```

### PrimaryImage

Add an image named `profile` to your app's asset catalog.

```swift
PrimaryImage(
    imageName: "profile",
    size: 100
)
```

### CustomTextField

```swift
@State private var email = ""
@State private var password = ""

var body: some View {
    VStack(spacing: 16) {
        CustomTextField(
            title: "Enter email",
            text: $email
        )

        CustomTextField(
            title: "Enter password",
            text: $password,
            isSecure: true
        )
    }
    .padding()
}
```

## Project Structure

```text
ReusableComponent/
├── Package.swift
├── Sources/
│   └── DesignSystem/
│       ├── PrimaryButton.swift
│       ├── PrimaryImage.swift
│       └── CustomTextField.swift
└── Tests/
    └── DesignSystemTests/
```

## Benefits

- Reuse UI components across multiple iOS apps.
- Reduce duplicate code.
- Maintain a consistent design.
- Simplify maintenance and future enhancements.

## Contributing

Contributions and suggestions are welcome. Please open an issue or submit a pull request.

## License

Add a license that matches how you intend to distribute and use this project.
