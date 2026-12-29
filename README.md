# Little Lemon

A SwiftUI iOS app for browsing the Little Lemon restaurant menu, managing a
user profile, and filtering dishes by category.

## Features

- Onboarding with name and email validation
- Menu categories and title search
- Restaurant menu items with descriptions, prices, and category filters
- Profile editing for personal details and email notification preferences
- Avatar selection and removal
- Persistent profile and login state with `UserDefaults`
- Light, Little Lemon-themed interface

## Requirements

- Xcode 15 or later
- iOS 16 or later
- Swift 5

## Getting Started

1. Clone the repository.
2. Open `Little Lemon Project.xcodeproj` in Xcode.
3. Select an iPhone simulator or a connected iOS device.
4. Build and run the app.

## Project Structure

- `Little Lemon Project/MyApp.swift` - App entry point and onboarding/login routing
- `Little Lemon Project/HomeView.swift` - Menu browsing, search, and categories
- `Little Lemon Project/OnboardingView.swift` - User registration
- `Little Lemon Project/ProfileView.swift` - Profile editing and avatar management
- `Little Lemon Project/UserStore.swift` - Profile persistence and validation
- `Little Lemon Project/MockData.swift` - Local menu data
- `Little Lemon Project/Theme.swift` - Little Lemon colors and reusable UI components
