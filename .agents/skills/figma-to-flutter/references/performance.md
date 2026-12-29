# Widget tree and performance

Goal: the shallowest tree that matches the design and stays readable.

- Remove wrappers that add nothing. Prefer Padding, SizedBox, ColoredBox or DecoratedBox when one property is needed. Use `spacing` on Row/Column where the Flutter version supports it.
- Extract widget classes with const constructors. Extraction is not extra cost worth avoiding.
- Narrow rebuilds: BlocSelector / buildWhen, state read as low in the tree as possible.
- Long or unknown-length lists: builders or slivers. No shrinkWrap lists nested in scroll views.
- Avoid Opacity, saveLayer and unnecessary clipping, especially in animations. Avoid IntrinsicHeight/Width in lists.
- Decode images near display size (cacheWidth / cacheHeight).
- No sorting, filtering or parsing in build().
- RepaintBoundary only where profiling shows a need.
- Claim a performance result only if measured in profile mode with DevTools; otherwise say it was not measured.
