# growth

Use this package when a container needs to decide its next capacity: start from `Growth.Policy<Element>`, pick a policy, and ask it for `capacity(from:)` the current count whenever the container is full. A policy only computes an element count; it never allocates or converts to bytes, and the built-in policies keep no state between calls.

## Laws

- `capacity(from:)` never returns less than the current count. Every policy, including one built with `Growth.Policy<Element>.custom(_:)`, has its proposal checked after it runs: a smaller proposal fails with `Growth.Policy<Element>.Error.wouldShrink`, so a custom closure need not enforce this itself. A proposal equal to the current count is accepted.
- An error thrown from a custom closure reaches the caller unchanged.
- `Growth.Policy<Element>.doubling` turns zero into one and any other count `n` into `2n`. It fails with `Growth.Policy<Element>.Error.overflow` when `2n` does not fit in `UInt`.
- `Growth.Policy<Element>.factor(_:)` accepts only a scale of at least one; zero, negative and fractional scales below one are rejected when the policy is built, not when it is used. The scaled count is exact and never rounded: a fractional result fails with `Growth.Policy<Element>.Error.scaling` carrying `Ratio<Element, Element>.Error.inexact`, and a result that does not fit fails with `Growth.Policy<Element>.Error.scaling` carrying the ratio's overflow. A zero count grows to one.
- `Growth.Policy<Element>.exact` returns the current count unchanged, zero included; it is the only built-in policy that does not turn zero into one.
- `Growth.Policy<Element>.paged(_:)` (with the `Memory` trait) rounds the larger of the current count and one up to the next multiple of the alignment. The alignment applies to the element count, not to a byte size. It fails with `Growth.Policy<Element>.Error.overflow` when rounding up would exceed `UInt.max`.
