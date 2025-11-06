// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practice/utils/enum.dart';
import 'package:flutter_riverpod/legacy.dart';


final languageProvider = StateProvider<AppLanguage>((ref) => AppLanguage.en);
