# TCAStore

An iOS learning project exploring **The Composable Architecture (TCA)** with SwiftUI and Swift Concurrency, from fundamental state management to a composable product catalog.

## Overview

This repository is a practical exploration of unidirectional data flow, predictable state management, dependency injection, asynchronous effects, feature composition, and testability using [The Composable Architecture](https://github.com/pointfreeco/swift-composable-architecture) by Point-Free.

The goal is to understand how TCA can coexist with Clean Architecture and modern native iOS development without introducing unnecessary abstractions.

## Technology stack

- Swift 6 and SwiftUI
- Swift Concurrency (`async/await`, `Sendable`)
- The Composable Architecture (TCA)
- Swift Package Manager (SPM)
- URLSession and Codable
- Swift Testing and TestStore (planned)
- Target: iOS 18+

## Architecture

TCA organizes feature behavior around the following components:

| Component | Responsibility |
| --- | --- |
| State | Represents the current feature state. |
| Action | Describes user interactions and internal events. |
| Reducer | Processes actions, updates state, and returns effects. |
| Store | Executes reducers and effects and exposes observable state. |
| Effect | Represents asynchronous work and other side effects. |
| Dependency | Provides replaceable external capabilities. |

```mermaid
flowchart TD
    View[SwiftUI View] -->|Action| Store
    Store --> Reducer
    Reducer -->|State update| Store
    Store -->|Observable state| View
    Reducer -->|Effect| Dependency[Dependency Client]
    Dependency -->|Result as Action| Store
```

The reducer updates state synchronously, while effects handle asynchronous operations and can send new actions back to the store.

## Learning progress

### Counter feature

A simple counter used to explore `@Reducer`, `@ObservableState`, `StoreOf`, action dispatching, and synchronous state transitions through increment, decrement, and reset operations.

### Product client

An exploration of dependency injection and asynchronous networking using a closure-based `ProductClient`, `DependencyKey`, `DependencyValues`, and `@Dependency`. The client uses the public [DummyJSON API](https://dummyjson.com/products) as a learning resource.

The project also explores the optional `@DependencyClient` macro and the trade-offs between generated and explicit dependency implementations.

## Getting started

1. Clone this repository using its GitHub clone URL.
2. Open the project in Xcode with Swift 6 support.
3. Allow Xcode to resolve Swift Package Manager dependencies.
4. Select the application scheme and an iOS 18+ simulator.
5. Build and run the application (`Cmd + R`).

The TCA package is available at:

```text
https://github.com/pointfreeco/swift-composable-architecture
```

## Proposed project structure

The following structure represents the intended evolution of the project, rather than a verified inventory of the repository.

```text
TCAStore/
├── App/
├── Domain/
│   └── Product.swift
├── Dependencies/
│   └── ProductClient.swift
├── Features/
│   ├── Counter/
│   ├── Products/
│   └── ProductDetails/
└── Tests/
```

## Roadmap

- [x] Study State, Action, Reducer, and Store
- [x] Explore a counter feature
- [x] Explore dependency clients and async networking
- [ ] Build the product catalog with loading, success, and failure states
- [ ] Implement retry, cancellation, and search debounce
- [ ] Compose parent and child reducers using `Scope`
- [ ] Implement state-driven navigation with `@Presents` and `StackState`
- [ ] Validate state transitions and effects with Swift Testing and TestStore
- [ ] Explore integration with Use Cases and Repositories
- [ ] Evaluate SPM modularization and shared state
- [ ] Add a shopping cart and checkout flow

## Architectural goals

Keep the domain independent of TCA where practical, use native SwiftUI for reusable presentation components, and introduce Use Cases and Repositories when business complexity justifies them. TCA is intended to manage feature state and orchestration rather than replace every architectural layer.

## References

- [The Composable Architecture](https://github.com/pointfreeco/swift-composable-architecture)
- [TCA documentation](https://pointfreeco.github.io/swift-composable-architecture/main/documentation/composablearchitecture/)
- [Official example applications](https://github.com/pointfreeco/swift-composable-architecture/tree/main/Examples)
- [Swift Dependencies](https://github.com/pointfreeco/swift-dependencies)
- [Swift Testing](https://developer.apple.com/documentation/testing)
- [DummyJSON](https://dummyjson.com/docs/products)

## Project status

This is an ongoing educational project, not a production-ready application. The architecture and implementation will evolve as new TCA concepts are explored.
