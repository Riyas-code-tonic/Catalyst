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
    2418379583,
    417334726,
    4211463504,
    2494658111,
    2832985623,
    4268278545,
    3478613677,
    2004461974,
    2741429629,
    3026896395,
    4250536523,
    3451573753,
    2577361170,
  ];

  static const List<int> _envieddatageminiApiKey = <int>[
    2418379590,
    417334697,
    4211463461,
    2494658125,
    2832985672,
    4268278650,
    3478613704,
    2004462063,
    2741429538,
    3026896483,
    4250536494,
    3451573643,
    2577361271,
  ];

  static final String geminiApiKey = String.fromCharCodes(
    List<int>.generate(
      _envieddatageminiApiKey.length,
      (int i) => i,
      growable: false,
    ).map((int i) => _envieddatageminiApiKey[i] ^ _enviedkeygeminiApiKey[i]),
  );
}
