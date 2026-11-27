import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/caretaker_alert.dart';
import 'trip_format.dart';

String alertTitle(AppLocalizations l10n, AlertKind kind, String name) =>
    switch (kind) {
      AlertKind.helpRequested => l10n.alertHelpTitle(name),
      AlertKind.runningLate => l10n.alertLateTitle(name),
    };

IconData alertIcon(AlertKind kind) => switch (kind) {
  AlertKind.helpRequested => Icons.warning_amber_outlined,
  AlertKind.runningLate => Icons.schedule,
};

/// "Today · 08:12" for when the alert was raised.
String alertWhen(
  AppLocalizations l10n,
  String locale,
  CaretakerAlert alert,
  DateTime now,
) => l10n.tripSummary(
  tripDay(l10n, locale, alert.raisedAt, now),
  tripTime(locale, alert.raisedAt),
);

/// "New" or "Seen", in words so the state never relies on colour.
String alertStatus(AppLocalizations l10n, CaretakerAlert alert) =>
    alert.isOpen ? l10n.alertStatusNew : l10n.alertStatusSeen;
