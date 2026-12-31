---
name: mobile-api-compatibility
description: Check source, binary, and behavioral compatibility when editing iOS or Android SDKs, public APIs, shared modules, serialized models, or integration callbacks.
---

# Mobile API Compatibility

Identify how consumers receive the module: source, binary, or both. Compare against the last supported release when available. If only the working baseline is available, state that limitation. Do not assume a clean source build proves binary compatibility.

## Inspect the contract

- Compare exported names, signatures, visibility, generic constraints, default arguments, nullability, and required protocol or interface members.
- Check behavior that callers depend on: callback queue, order and frequency, errors, cancellation, default values, and persisted or network field names.
- Preserve existing entry points when adding capabilities. Prefer forwarding from the old signature over replacing it with a new signature that has a default argument. Check overload ambiguity. Do not remove or deprecate APIs or bump versions without an agreed migration.

## Platform checks

- **iOS:** inspect `public` and `open` declarations, Objective-C selectors, actor isolation, availability, and minimum deployment target. For XCFrameworks, compare available module interfaces and existing API baselines. Adding a case to a frozen enum can break consumers.
- **Android:** inspect JVM method descriptors, Java callers, Kotlin default parameters, generated overloads, and public inline functions. Check `minSdk`, exposed dependency types, and public resources. Use existing API signature files when present; do not regenerate them to hide a difference.

## Verification

Keep a test using the old call shape or a prior serialized fixture. Check both old and new inputs and preserve unknown or missing field behavior required by the contract. Distinguish source tests, binary evidence, and behavior in the result. If an intentional break is necessary, identify affected consumers and obtain confirmation before proceeding.
