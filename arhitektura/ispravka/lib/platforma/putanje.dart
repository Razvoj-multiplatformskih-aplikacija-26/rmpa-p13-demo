import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

String get razdvajac => !kIsWeb && Platform.isWindows ? r'\' : '/';
