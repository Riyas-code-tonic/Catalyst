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
    1224660894,
    3428521434,
    453505186,
    2055165099,
    229730756,
    1256220209,
    2519698864,
    262679051,
    2961879908,
    3179392627,
    983543972,
    3715673026,
    2313857835,
  ];

  static const List<int> _envieddatageminiApiKey = <int>[
    1224660967,
    3428521397,
    453505239,
    2055165145,
    229730715,
    1256220250,
    2519698901,
    262679154,
    2961879867,
    3179392539,
    983544001,
    3715673008,
    2313857870,
  ];

  static final String geminiApiKey = String.fromCharCodes(
    List<int>.generate(
      _envieddatageminiApiKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatageminiApiKey[i] ^ _enviedkeygeminiApiKey[i]),
  );
}
