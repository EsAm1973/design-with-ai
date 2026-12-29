# UI registry

One row per shared widget. The agent updates this after every task.

| Widget | File | Figma component | Variants / main params | Use for | Do not use for |
|---|---|---|---|---|---|
| `PlaceholderDetailsView` | `lib/core/routing/placeholder_details_view.dart` | — | `title`, optional `entityId` | Temporary coming-soon destination for routes not yet implemented | Finished feature screens |
| `AppPageIndicator` | `lib/core/widgets/app_page_indicator.dart` | Onboarding dot/pill indicator | `count`, `currentIndex`, optional sizes/spacing/colors/duration | Horizontal paged carousels and onboarding step progress | Vertical steppers or numeric pagination |
| `AppTextField` | `lib/core/widgets/app_text_field.dart` | Sign In input field (`Username or email` / `Password`) | `controller`, `hintText`, optional `focusNode`, `prefixIcon`, `suffixIcon`, `validator`, `obscureText`, `textDirection`, `enabled` | Standard single-line form text fields across auth, profile, and checkout | Multiline rich editors or custom search bars with different chrome |
| `AppPrimaryButton` | `lib/core/widgets/app_primary_button.dart` | Sign In primary CTA button (`Frame 3`) | `label`, `onPressed`, `isLoading`, `isEnabled`, optional `height`, `borderRadius`, `textStyle` | Full-width primary CTA buttons with loading indicator and double-submit guard | Secondary text/outlined actions or compact inline icon buttons |
