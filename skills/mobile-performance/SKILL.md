---
name: mobile-performance
description: Analyze iOS and Android performance when changing startup, scrolling, rendering, data loading, or repeated computation. Use for slow paths and performance regressions, not unrelated cleanup.
---

# Mobile Performance

Define the affected operation and a measurable signal before optimizing. Examples include requests per screen load, decodes per item, repeated database reads, and work performed on the UI thread.

## Trace the cost

1. Follow the path from the trigger to the visible result. Separate waiting for I/O from CPU work, allocations, and UI updates.
2. Look for repeated work per item, duplicate subscriptions, nested scans, and results applied after cancellation. Use existing measurements when available; otherwise label the suspected bottleneck as a hypothesis.
3. Make the smallest change that addresses the cause. Preserve ordering, error delivery, cancellation, and freshness. Introduce caching only with a clear key, bound, and invalidation rule.

## Platform checks

- **iOS:** keep UIKit updates on the main actor. Avoid synchronous I/O, heavy decoding, and repeated formatting in layout or cell configuration. Check actor isolation before assuming a `Task` leaves the main actor. In SwiftUI, keep `body` inexpensive and preserve list identity.
- **Android:** keep blocking I/O off the main thread and use the project's dispatcher conventions. A `suspend` function alone does not move work to another thread. Check repeated work in `onBindViewHolder`, Compose recomposition, and duplicate Flow collectors.

## Verification

Use deterministic unit tests with representative input and counters for requests, transformations, or emissions. Compare equivalent workloads before and after when possible. Avoid wall-clock thresholds in ordinary unit tests. Report reduced work separately from measured latency; do not claim smoother frames or faster startup without measurements.
