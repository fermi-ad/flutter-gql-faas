library;

import 'package:flutter/material.dart';
import 'package:flutter_controls_auth/flutter_controls_auth.dart';
import 'package:dart_gql_faas/dart_gql_faas.dart';

/// A widget that provides access to the FaaS Service API. This doesn't
/// exist in the widget tree, nor does it do anything but provide access
/// to the API using the `Faas.api()` method.

final class Faas {
  /// Returns an object supporting the Faas API.
  ///
  /// Any widget that uses this to retrieve the FaaS service object will
  /// get registered if the [FaasProvider] gets rebuilt.

  static FaasServiceAPI api(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_FaasProviderIW>()!.service;
}

/// Provides the FaaS API to the application.
///
/// If an application wishes to use the FaaS API, it should place an instance
/// of this widget near the top of its tree so it doesn't get rebuilt. With
/// this in the tree, other widgets can use the API by calling [Faas.api()]
/// to get an [FaasServiceAPI] object which implements the API.
///
/// Although this widget can be created and placed in the tree manually, it is
/// recommended to use the [FaasProvider.factory()] method to create this
/// widget. This method returns a function that can be added to the list
/// passed to the `providers` parameter of the [StandardApp] widget. Doing so
/// ensures the FaaS provider can be used by all widgets in the application --
/// even those in the [AppBar] and [Drawer] widgets. It also ensures that the
/// widget has access to the [AthService] object so it can use authorization
/// tokens to communicate with the FaaS API, if necessary.
final class FaasProvider extends StatelessWidget {
  final Widget child;
  final FaasServiceAPI? service;
  final int? port;

  /// A factory function that creates a [FaasProvider] widget.
  ///
  /// This function returns a function that can be added to the list passed to
  /// the `providers` parameter of the [StandardApp] widget.
  ///
  /// - [service] is an optional object which implements the [FaasServiceAPI]
  ///   interface. If this option is omitted, the widget will use communicate
  ///   with the official GraphQL service.
  /// - [key] is an optional identifier for the widget.

  static FaasProvider Function({required Widget child}) factory({
    FaasServiceAPI? service,
    Key? key,
  }) =>
      ({required Widget child}) =>
          FaasProvider._(service: service, key: key, child: child);

  /// A factory function that creates a [FaasProvider] widget.
  ///
  /// This function returns a function that can be added to the list passed
  /// to the `providers` parameter of the [StandardApp] widget.
  ///
  /// - [port] is the port number to use. The host will be on the default,
  ///   production host.
  /// - [key] is an optional identifier for the widget.

  static FaasProvider Function({required Widget child}) factoryUsingPort({
    required int port,
    Key? key,
  }) =>
      ({required Widget child}) =>
          FaasProvider._(port: port, key: key, child: child);

  // Creates the widget.
  const FaasProvider._({
    this.service,
    this.port,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) => _FaasProviderIW(
    service:
        service ?? FaasService(port: port, jwt: AuthService.getJwt(context)),
    child: child,
  );
}

// The inherited widget that provides the ACSys API to the application. This
// is a private class which holds a spot in the widget tree where the service
// object is stored. Inherited Widgets provide registration so that widgets
// can be rapidly rebuilt when the service object changes.

final class _FaasProviderIW extends InheritedWidget {
  final FaasServiceAPI service;

  const _FaasProviderIW({required this.service, required super.child});

  @override
  bool updateShouldNotify(covariant _FaasProviderIW oldWidget) =>
      service != oldWidget.service;
}
