import 'package:flutter/material.dart';

/// A single page in the intro carousel. `features` is non-empty only for the
/// "trusted" page, which renders a checklist instead of a subtitle.
@immutable
class IntroPage {
  const IntroPage({
    required this.image,
    required this.title,
    this.subtitle,
    this.features = const <IntroFeature>[],
  });

  final String image;
  final String title;
  final String? subtitle;
  final List<IntroFeature> features;
}

@immutable
class IntroFeature {
  const IntroFeature(this.icon, this.label);

  final IconData icon;
  final String label;
}
