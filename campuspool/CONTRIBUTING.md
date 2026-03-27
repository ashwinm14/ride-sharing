# Contributing to CampusPool

Thank you for your interest in contributing to CampusPool! The following guidelines help ensure smooth collaboration.

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Handle disagreements professionally
- Maintain confidentiality of sensitive information

## Getting Started

1. **Fork the Repository**
```bash
git clone https://github.com/yourusername/campuspool.git
cd campuspool
```

2. **Create Feature Branch**
```bash
git checkout -b feature/amazing-feature
```

3. **Set Up Development Environment**
```bash
flutter pub get
flutter pub run build_runner build
```

## Development Workflow

### Code Style

Follow Dart style guide:
- Use `dartfmt` for formatting
- 80 character line limit (soft), 120 (hard)
- Use meaningful variable names
- Add comments for complex logic

```bash
# Format code
flutter format lib/

# Analyze code
flutter analyze
```

### Naming Conventions

- Classes: `UpperCamelCase` (e.g., `RideDetailsScreen`)
- Variables: `lowerCamelCase` (e.g., `userEmail`)
- Constants: `lower_snake_case` (e.g., `max_ride_seats`)
- Files: `snake_case` (e.g., `ride_details_screen.dart`)

### Commit Messages

Use clear, descriptive commit messages:
```
feat: Add ride search filtering
fix: Fix authentication error handling
docs: Update API documentation
test: Add unit tests for RideProvider
refactor: Simplify location service
```

Format: `<type>: <description>`

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

## Pull Request Process

1. **Update Documentation**
   - Update README.md if changing features
   - Add comments for complex code
   - Update CHANGELOG.md

2. **Test Your Changes**
```bash
flutter test
flutter analyze
```

3. **Create Pull Request**
   - Clearly describe what you're changing
   - Reference related issues (#123)
   - Include screenshots for UI changes
   - Explain your approach

4. **Code Review**
   - Respond to feedback promptly
   - Make requested changes
   - Maintain respectful discussion

5. **Merge**
   - Squash commits if requested
   - Ensure CI/CD checks pass
   - Delete feature branch

## Feature Development

### Adding a New Screen

1. Create screen file in appropriate directory
```dart
// lib/screens/example/example_screen.dart
import 'package:campuspool/theme/index.dart';
import 'package:campuspool/widgets/index.dart';

class ExampleScreen extends StatefulWidget {
  const ExampleScreen({Key? key}) : super(key: key);

  @override
  State<ExampleScreen> createState() => _ExampleScreenState();
}

class _ExampleScreenState extends State<ExampleScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example')),
      body: Center(
        child: Text('Content'),
      ),
    );
  }
}
```

2. Add navigation route in `main.dart`
3. Add to exports in `screens/index.dart`
4. Test navigation

### Adding a New Provider

1. Create provider in `providers/app_providers.dart`
```dart
class NewProvider extends ChangeNotifier {
  // State variables
  
  // Getters
  
  // Methods
}
```

2. Add to MultiProvider in `main.dart`
3. Use Consumer in screens: `Consumer<NewProvider>(builder: ...)`

### Adding a New Model

1. Create model in `models/new_model.dart`
```dart
class NewModel {
  final String id;
  // Other fields
  
  NewModel({required this.id, ...});
  
  Map<String, dynamic> toJson() => {...};
  
  factory NewModel.fromJson(Map<String, dynamic> json) => NewModel(...);
}
```

2. Add serialization methods
3. Export from `models/index.dart`

## Testing Guidelines

### Unit Tests
```bash
# Run tests
flutter test

# Run specific test
flutter test test/models/user_model_test.dart

# Coverage
flutter test --coverage
```

### Widget Tests
```dart
testWidgets('PrimaryButton renders correctly', (WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: PrimaryButton(
          label: 'Test',
          onPressed: () {},
        ),
      ),
    ),
  );

  expect(find.text('Test'), findsOneWidget);
});
```

## Documentation

### Dart Doc Comments
```dart
/// Creates a ride card widget.
///
/// This widget displays ride information including driver details,
/// route, and cost per person.
///
/// * [driverName]: The name of the ride driver
/// * [seatsAvailable]: Number of available seats
/// * [costPerPerson]: Cost per person in dollars
class RideCard extends StatelessWidget {
  // Implementation
}
```

### README Sections
- Project overview
- Installation instructions
- Usage examples
- API reference
- Troubleshooting
- Contributing info

## Issue Reporting

### Bug Report Template
```
### Description
Brief description of the bug

### Steps to Reproduce
1. Step 1
2. Step 2
3. Step 3

### Expected Behavior
What should happen

### Actual Behavior
What actually happened

### Screenshots/Logs
Include relevant screenshots or error logs

### Device/Environment
- Device: iPhone 12, Android 11, etc.
- Flutter version: 3.0.0
- Dart version: 2.17.0
```

### Feature Request Template
```
### Description
Clear description of the requested feature

### Use Case
Why this feature is needed

### Implementation Ideas
Suggestions for implementation (optional)

### Related Issues
Link to related issues (if any)
```

## Release Process

1. **Version Bump**
   - Update version in `pubspec.yaml`
   - Update `CHANGELOG.md`
   - Commit: `chore: Bump version to 1.x.x`

2. **Build & Test**
   - Run full test suite
   - Build APK/IPA
   - Manual testing

3. **Release**
   - Create GitHub release
   - Upload builds
   - Announce in channels

## Performance Guidelines

- Keep widgets focused and small
- Use `const` constructors when possible
- Optimize images and assets
- Avoid unnecessary rebuilds
- Use Provider efficiently

## Security Guidelines

- Never commit secrets or API keys
- Validate user input
- Use HTTPS for all connections
- Follow Firebase security rules
- Regular security audits

## Tools & Resources

### Recommended Tools
- VS Code with Flutter extension
- Android Studio with Emulator
- Xcode for iOS development
- Firebase Console
- Google Cloud Console

### Learning Resources
- [Flutter Documentation](https://flutter.dev)
- [Firebase Guides](https://firebase.google.com/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Provider Package](https://pub.dev/packages/provider)

## Getting Help

- **Discussions**: GitHub Discussions
- **Issues**: GitHub Issues
- **Chat**: Discord Server (link coming soon)
- **Email**: contributors@campuspool.app

## Recognition

Contributors will be recognized in:
- README.md contributors section
- Release notes
- Project website
- Monthly contributor spotlight

---

Thank you for contributing to CampusPool! 🚗✨
