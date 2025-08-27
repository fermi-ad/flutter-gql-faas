# flutter-gql-faas

Flutter widget that manages a connection to the FaaS service.

This package contains a widget, `FaasProvider`, that can be used to manage
a connection to the FaaS service. To create this widget, you use the
`.factory()` static method.

## Getting started

Add this package to the application's dependencies:

```yaml
dependencies:
  flutter_gql_faas:
    git:
      url: https://github.com/fermi-ad/flutter-gql-faas.git
      ref: main
```

## Usage

If you're using the `flutter-controls-core` package, you can add this to the
list of providers passed to the `StandardApp` widget by using the `.factory()`
or `.factoryUsingPort()` methods:

```dart
import 'package:flutter_controls_core/flutter_controls_core.dart';
import 'package:flutter_gql_faas/flutter_gql_faas.dart';

class App extends StatelessWidget {
  const App({super.key});

  static const _title = 'Demo App';

  @override
  Widget build(BuildContext context) => StandardApp(
    title: _title,
    providers: [FaasProvider.factory()],
    appBar: AppBar(title: const Text(_title)),
    body: _BaseWidget(),
  );
}

class _BaseWidget extends StatelessWidget {
  const _BaseWidget({super.key});

  @override
  Widget build(BuildContext context) => const Center(Container());
}
```

When your applications needs to make a call to the FaaS API:

```dart
@override
Widget build(BuildContext context) {

    // Get the service object from the widget tree.

    final service = Faas.api(context);

    // Use `FutureBuilder` to adjust what is displayed while the future
    // completes.

    return FutureBuilder(
        future: service.clinksToUnix(),
        builder: (context, snapshot) =>
            snapshot.connectionState == ConnectionState.waiting ?
                const CircularProgressIndicator() :
                Text(snapshot.data.toString());
    );
}
```
