import 'package:flutter/material.dart';
import 'package:library_manager/controllers/library_controller.dart';
import 'package:library_manager/data/in_memory_library_repository.dart';
import 'package:library_manager/ui/app.dart';
import 'package:provider/provider.dart';

void main() {
  // We bootstrap dependencies (Repository -> Controller) here so tests can
  // also create the same graph easily. Keeping it small avoids complex DI.
  final repo = InMemoryLibraryRepository();
  final controller = LibraryController(repo);

  runApp(
    ChangeNotifierProvider<LibraryController>.value(
      value: controller,
      child: const LibraryApp(),
    ),
  );
}
