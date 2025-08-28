---
trigger: always_on
---

🔍 **Lint & Analyze Standards**

**Code Quality Enforcement**
- Always run `flutter analyze` before any commit or PR
- Treat all warnings as errors (analyzer must show zero issues)
- No PRs allowed with lint or analyzer issues
- Format code with `dart format .` (or IDE equivalent)
- Enable strict mode for type checking and inference

**Static Analysis Rules**
- Use `analysis_options.yaml` with strict configuration
- Enable all recommended Flutter lints plus custom rules
- Enforce trailing commas for better version control diffs
- Require explicit return types for public APIs
- Mandate documentation for all public members

**Code Formatting Standards**
- Single quotes for strings (prefer_single_quotes)
- Trailing commas required for multi-line collections
- Line length limit of 120 characters (modern standard)
- Consistent indentation (2 spaces for Dart/Flutter)
- Sort imports alphabetically with proper grouping

**Architecture-Specific Lints**
- Enforce dependency direction (domain ← data ← presentation)
- Validate use of Either<Failure, Success> pattern
- Check proper interface implementation in datasources
- Ensure controllers only call use cases, never repositories
- Validate proper error handling without exceptions in domain

**Performance & Best Practices**
- Avoid dynamic calls and late binding when possible
- Use const constructors wherever applicable
- Prefer final for immutable variables
- Avoid print statements in production code
- Use proper async/await patterns

**Testing Requirements**
- All use cases must have corresponding unit tests
- Widget tests required for custom widgets
- Mock external dependencies in tests
- Achieve minimum 80% code coverage
- Test error scenarios and edge cases

**Import Organization**
- Dart imports first, then Flutter, then external packages
- Relative imports only within the same feature
- Package imports for cross-feature dependencies
- Alphabetical ordering within each group
- Remove unused imports automatically

**Documentation Standards**
- Document all public APIs with dartdoc comments
- Include usage examples for complex methods
- Document expected exceptions and error conditions
- Maintain README files for each feature module
- Update documentation with code changes

**Pre-commit Validation**
```bash
# Automated checks before commit
flutter analyze --fatal-infos --fatal-warnings
dart format --set-exit-if-changed .
flutter test
```

**CI/CD Integration**
- Block merges if analyzer shows any issues
- Automatic code formatting checks
- Run full test suite on all PRs
- Generate code coverage reports
- Validate architecture constraints

**Custom Lint Rules**
- No direct widget calls from controllers
- Enforce naming conventions per layer
- Validate proper dependency injection usage
- Check for proper error handling patterns
- Ensure proper separation of concerns

**Error Prevention**
- Enable null safety with sound null safety
- Use strict type checking and inference
- Avoid dynamic typing except when necessary
- Implement proper exception handling
- Validate input parameters in public methods

**IDE Configuration**
- Enable real-time linting in VS Code/Android Studio
- Configure auto-format on save
- Set up proper Dart/Flutter extensions
- Enable import organization on save
- Configure proper indentation and formatting

**Quality Gates**
- Zero tolerance for analyzer warnings/errors
- Code review required for lint rule changes
- Regular review and update of lint configurations
- Automated quality checks in CI pipeline
- Metrics tracking for code quality improvements