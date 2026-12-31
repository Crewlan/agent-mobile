---
name: mobile-memory-management
description: Review object ownership, retention, cancellation, and cleanup on iOS and Android. Use when changing lifecycle callbacks, observers, delegates, asynchronous work, caches, or reusable views.
---

# Mobile Memory Management

Identify what owns each resource, how long it must live, and the event that ends its work. Trace references from long-lived objects to short-lived screens. Distinguish a temporary strong reference from an actual cycle or an unbounded lifetime.

## iOS

- Trace closures stored by the owner, delegates, timers, observation tokens, subscriptions, and tasks. Break the specific cycle rather than applying `[weak self]` everywhere. Use a weak delegate only when another object owns it.
- For a long-running `AsyncSequence`, avoid promoting a weak capture to a strong reference for the entire loop. Release the owner between events when appropriate. Cancel work when its owner no longer needs it; `deinit` cannot break a cycle that prevents deallocation.
- Pair registration with removal using the correct token. Invalidate timers and cancel obsolete image requests on reuse. Reject late results if the represented item changed.

## Android

- Do not keep an Activity, Fragment view, or binding in a longer-lived ViewModel or singleton. Release view bindings and view-owned listeners in `onDestroyView` when the Fragment outlives its view.
- Collect view-bound flows with the view lifecycle and `repeatOnLifecycle` where supported. Use `viewModelScope` for work that should survive view recreation, not for holding views.
- In Compose, use stable effect keys and pair registrations in `DisposableEffect` with `onDispose`. Do not start subscriptions directly in the composable body.

## Verification

Exercise repeated attach/detach, cancellation, and late delivery with controllable fakes. Assert listener counts, cleanup, and absence of updates after teardown. On iOS, check weak references after releasing known owners when deterministic. On Android, do not rely on forced garbage collection. Report any suspected retention that unit tests cannot establish as unverified.
