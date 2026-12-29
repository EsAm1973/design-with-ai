# Forms and validation

- Before writing code, list every field: required, rules, keyboard type, formatter, error message. Ask about unknown business rules (password policy, phone country); do not invent them.
- Use `Form` + `TextFormField` unless the project has its own form approach. Reuse the shared text field.
- Validators are pure functions in the project's validators folder, unit tested, returning localized messages (ar and en).
- `AutovalidateMode.onUserInteraction`, or validate on submit first if the project does that.
- Set keyboardType, textInputAction, autofillHints, inputFormatters and focus order.
- Trim input. Normalize Arabic digits (٠-٩) to Latin in numeric fields.
- Submit: validate, unfocus, disable the button while loading, block double submit.
- Keep a place for server-side field errors and a general failure message.
- The form scrolls with the keyboard open; values survive a rebuild.
