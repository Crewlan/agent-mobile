---
name: uikit-patterns
description: Implement and review iOS UIKit screens, view controllers, Auto Layout, navigation, reusable cells, and UIKit bridges. Use for UIKit code, not pure SwiftUI or Android tasks.
---

# UIKit Patterns

Identify the deployment target and existing UI construction style: storyboard, XIB, programmatic views, or mixed UIKit and SwiftUI. Follow the project's navigation, injection, and presentation conventions. Do not migrate frameworks as part of a feature.

## Lifecycle and state

- Use `viewDidLoad` for one-time setup. Put appearance-dependent work in the matching lifecycle callbacks and avoid duplicate listeners or requests on repeated appearances.
- Keep UIKit mutations on the main actor. Render state idempotently, including transitions from loading to content, empty, or error. Ignore obsolete responses after a request is superseded.
- Let the existing router, coordinator, or controller own navigation. Respect containment and presentation style. Avoid presenting from a global window when a scene-specific presenter is available.

## Layout and interaction

- Install constraints once per view hierarchy. For programmatic Auto Layout, disable autoresizing mask translation on the constrained subviews. Use safe areas, layout margins, and leading/trailing anchors as appropriate.
- Reuse existing localized strings, typography, and design tokens. Support Dynamic Type, multiline content, and accessible control names. Avoid announcing the same label twice.
- Fully configure reused cells from their model. Reset transient state, cancel outdated work, and verify item identity before applying asynchronous content. Prefer stable identifiers over captured index paths.
- When bridging to SwiftUI, separate creation from updates and clean up observers on teardown. Keep one owner for each piece of state.

## Verification

Use the project's unit tests for state mapping, action routing, and repeated configuration. Check that a single tap produces one action after multiple updates. Distinguish tested behavior from layout and accessibility behavior that requires a UI environment.
