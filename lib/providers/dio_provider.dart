import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One shared Dio for the whole app.
final dioProvider = Provider<Dio>((ref) => Dio());
