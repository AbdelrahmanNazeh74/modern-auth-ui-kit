# Contributing

Thank you for your interest in contributing to Modern Auth UI Kit! We welcome contributions from the community.

## How to Contribute

### Reporting Bugs

1. **Search existing issues** — Check if the bug has already been reported.
2. **Create a minimal reproduction** — Provide a clear, step-by-step way to reproduce the issue.
3. **Open an issue** — Include:
   - Flutter and Dart versions
   - Device/platform information
   - Steps to reproduce
   - Expected vs actual behavior
   - Screenshots if applicable

### Suggesting Features

1. **Check the roadmap** — Your feature may already be planned in [ROADMAP.md](ROADMAP.md).
2. **Open a discussion** — Start a conversation before implementing to get feedback.
3. **Describe the use case** — Explain why the feature would be valuable.

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feat/my-feature`
3. **Follow coding conventions**:
   - Use `const` constructors wherever possible
   - Prefer `StatelessWidget` over `StatefulWidget`
   - Keep widgets focused and single-purpose
   - Use design tokens instead of hardcoded values
   - Run `flutter analyze` before committing
4. **Write or update tests** if applicable
5. **Commit messages**: Use conventional commits format:

| Prefix     | Usage                         |
|------------|-------------------------------|
| `feat:`    | New feature                   |
| `fix:`     | Bug fix                       |
| `docs:`    | Documentation changes         |
| `refactor:`| Code restructuring            |
| `style:`   | Formatting, linting           |
| `perf:`    | Performance improvement       |
| `test:`    | Adding or updating tests      |
| `chore:`   | Build, CI, dependencies       |

6. **Sign your work** — Add a `Signed-off-by:` line to certify you wrote the code or have the right to pass it (Developer Certificate of Origin).
7. **Push and open a PR** against the `main` branch

### PR Checklist

- [ ] `flutter analyze` passes with zero issues
- [ ] `flutter test` passes (all tests)
- [ ] New code includes appropriate tests
- [ ] Public APIs have `///` doc comments
- [ ] Design tokens used instead of hardcoded values
- [ ] No new dependencies added without discussion

### Code Style

- **Imports**: Group and sort: Dart SDK → Flutter → Third-party → Internal
- **Formatting**: Use `dart format` (trailing commas, 80-char lines preferred)
- **Naming**: `PascalCase` for types, `camelCase` for variables/methods, `_camelCase` for privates
- **Documentation**: Use `///` doc comments for all public APIs
- **Analysis**: Zero warnings from `flutter analyze`

## Development Setup

```bash
git clone https://github.com/your-username/modern-auth-ui-kit.git
cd modern-auth-ui-kit
flutter pub get
flutter analyze
flutter run
```

## Questions?

Open a [Discussion](https://github.com/your-username/modern-auth-ui-kit/discussions) or reach out via email.

---

Thank you for helping make Modern Auth UI Kit better!
