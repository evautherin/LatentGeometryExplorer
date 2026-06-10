# Latent Geometry Explorer

Latent Geometry Explorer is a SwiftUI Apple-platform app for exploring semantic transformations. It asks for a source concept A, a source concept B, and a target concept C, then interprets the source arrow A -> B as a latent semantic difference and projects that difference onto C.

For example, horse -> unicorn extracts a transformation like mythicization: animal identity is preserved, magical nobility is added, and ordinary realism is weakened. Applied to a pumpkin, the app may project candidates such as Cinderella carriage, enchanted coach, or fairy-tale vehicle.

## Why Dynamic Profiles Matter

The app uses Apple Foundation Models with phase-specific instructions so the semantic pipeline is not one generic prompt. Each phase runs in a fresh `LanguageModelSession`, which keeps the prompt context small while preserving the structured output from the previous phase in the next prompt.

The package exposes `LatentGeometryModelProvider` so callers can choose `.onDevice` or `.personalCloudCompute` when creating `LatentGeometryEngine`. `LatentGeometryProfile` applies that choice with the standard `Profile.model(...)` modifier. The macOS app surfaces the same choice with a segmented Model picker before the Explore action.

## Semantic Phase Pipeline

1. Difference Extractor: extracts the latent difference from A -> B.
2. Latent Translator: applies the difference to C and proposes projection candidates.
3. Geometric Critic: evaluates whether each candidate preserves the source transformation.
4. Projection Refiner: uses critique to choose the strongest projection.
5. Narrator: explains the final semantic geometry.

## Requirements

- Xcode 27 beta or newer.
- Apple platform 27 SDK for iOS 27, macOS 27, or visionOS 27.
- Apple Intelligence and Foundation Models availability for the selected model provider.
- Private Cloud Compute requires Apple's managed Private Cloud Compute entitlement. Request it in Certificates, Identifiers & Profiles under the App ID's Capability Requests, then regenerate/use a provisioning profile that includes the approved capability.
- Swift 6.2 or newer.

## macOS Demo App

The macOS app project lives at `LatentGeometryExplorer.xcodeproj`, and the root workspace `LatentGeometryExplorer.xcworkspace` opens the app project and `Package.swift` together.

The app target compiles the package source files directly. This keeps the Xcode app project independent from local package product resolution while the Swift package remains available for library use and tests.

Build it from the package root with:

```sh
xcodebuild -project LatentGeometryExplorer.xcodeproj -scheme LatentGeometryExplorer -destination platform=macOS build
```

Run the macOS app smoke tests with:

```sh
xcodebuild test -project LatentGeometryExplorer.xcodeproj -scheme LatentGeometryExplorer -destination platform=macOS
```

## Known Limitations

Foundation Models and Dynamic Profiles are beta APIs. API names may differ across Xcode 27 beta releases, so the package should be verified against local SDK documentation for `DynamicProfile`, `Profile`, `Instructions`, `LanguageModelSession`, `LanguageModelSession.respond`, and `Response.content`.
