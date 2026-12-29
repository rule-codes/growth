# growth

Use this package when a container needs to decide its next capacity: start from Growth.Policy<Element>, pick a policy, and ask it for capacity(from:) the current count whenever the container is full.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/growth", branch: "main")`
- `.product(name: "Growth", package: "growth")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Growth` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Growth

- `Growth` (enum)
- `Growth.Growable` (protocol)
- `Growth.Policy` (struct)
- `Growth.Policy.Count` (typealias)
- `Growth.Policy.Error` (enum)
