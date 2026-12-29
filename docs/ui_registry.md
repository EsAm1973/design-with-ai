# UI registry

One row per shared widget. The agent updates this after every task.

| Widget | File | Figma component | Variants / main params | Use for | Do not use for |
|---|---|---|---|---|---|
| `PlaceholderDetailsView` | `lib/core/routing/placeholder_details_view.dart` | — | `title`, optional `entityId` | Temporary coming-soon destination for routes not yet implemented | Finished feature screens |
| `AppPageIndicator` | `lib/core/widgets/app_page_indicator.dart` | Onboarding dot/pill indicator | `count`, `currentIndex`, optional sizes/spacing/colors/duration | Horizontal paged carousels and onboarding step progress | Vertical steppers or numeric pagination |
