---
name: mobile-impact-analysis
description: Trace the impact of a confirmed iOS or Android change before editing. Use for features, bug fixes, refactors, and changes to shared code, resources, or SDK defaults.
---

# Mobile Impact Analysis

Start with the requested behavior, not a list of files to modify. Keep the analysis proportional to the change.

## Before editing

1. Identify the observable result, the affected platform and module, and what must stay unchanged. Check the working tree for overlapping local edits.
2. Trace one real path from the entry point to the result. Follow the screen, event, or SDK call through state and data mapping to the value that determines the behavior.
3. Search for consumers of that value or symbol, including indirect references such as resource keys, protocol implementations, dependency injection bindings, and serialized field names. Check only relevant targets, variants, or extensions.
4. Separate the source of truth from generated output, fixtures, and intentional overrides. Prefer changing a shared default once rather than replacing every matching string.
5. Identify the smallest set of edits and the tests that exercise the changed path and a neighboring path that should not change. If a public contract is affected, use `mobile-api-compatibility`.

## Decision and verification

- If two interpretations would change different user-visible behavior, explain the difference and ask before editing. Otherwise proceed without an extra approval step.
- Compare the final diff with the intended scope. Preserve unrelated edits and identify consumers you could not inspect rather than assuming they are unaffected.
- For example, when changing a button fallback, check missing and invalid labels as well as a valid custom label. A change to the fallback should not overwrite text supplied by the caller.
