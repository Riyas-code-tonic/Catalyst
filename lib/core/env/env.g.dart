// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'env.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: .env
final class _Env {
  static const List<int> _enviedkeygeminiApiKey = <int>[
    2416116799,
    3914539130,
    1281412079,
    85910767,
    4258337405,
    2578156515,
    3584571081,
    3095461812,
    2101519114,
    627435930,
    1711797864,
    3995285513,
    4161572460,
  ];

  static const List<int> _envieddatageminiApiKey = <int>[
    2416116806,
    3914539029,
    1281411994,
    85910685,
    4258337314,
    2578156424,
    3584571052,
    3095461837,
    2101519189,
    627436018,
    1711797773,
    3995285627,
    4161572361,
  ];

  static final String geminiApiKey = String.fromCharCodes(
    List<int>.generate(
      _envieddatageminiApiKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatageminiApiKey[i] ^ _enviedkeygeminiApiKey[i]),
  );
}
