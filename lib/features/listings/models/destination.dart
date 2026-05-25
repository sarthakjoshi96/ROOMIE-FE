import 'package:flutter/foundation.dart';

/// A popular place shown on the home screen (e.g. "Goa · 2,450+ stays").
@immutable
class Destination {
  const Destination({required this.name, required this.stayCount});

  final String name;
  final int stayCount;
}
