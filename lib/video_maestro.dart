library video_maestro;

import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rxdart/rxdart.dart';
import 'package:video_maestro/src/widgets/bottom_sheets/maestro_bottom_sheets.dart';
import 'package:video_maestro/video_maestro.dart';
import 'package:video_player/video_player.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

export 'src/config/theme/video_maestro_theme.dart';
export 'src/config/theme/video_maestro_theme_overrider.dart';

part 'src/config/video_maestro_config.dart';
part 'src/config/video_maestro_localization.dart';
part 'src/extensions/context_ext.dart';
part 'src/extensions/string_ext.dart';
part 'src/extensions/globalkey_ext.dart';
part 'src/extensions/duration_ext.dart';
part 'src/helpers/seeking_helper.dart';
part 'src/helpers/caption_loader_helper.dart';

part 'src/models/options_visibility_control.dart';
part 'src/models/enums/caption_type_enum.dart';
part 'src/models/enums/seeking_type.dart';

part 'src/controller/meastro_controller.dart';
part 'src/controller/state/video_maestro_state.dart';
part 'src/widgets/maestro_bottom_controls.dart';
part 'src/widgets/maestro_double_speed_view.dart';
part 'src/widgets/maestro_play_pause_button.dart';
part 'src/widgets/maestro_seek_control_bar.dart';
part 'src/widgets/maestro_time_view.dart';
part 'src/video_maestro.dart';
part 'src/video_maestro_full_screen.dart';
