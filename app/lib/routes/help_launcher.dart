import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../models/user_role.dart';
import '../providers/session_state.dart';
import 'app_route_names.dart';

/// What the HELP button does when a screen does not set its own action
/// (3H.1): a signed-in traveller gets the help screen; anyone else gets no
/// action (the button stays visible but inactive).
class HelpLauncher {
  const HelpLauncher(this._session);

  final SessionState _session;

  VoidCallback? actionFor(BuildContext context) =>
      _session.role == UserRole.traveller
      ? () => context.push(AppRoutePaths.travellerHelp)
      : null;
}
