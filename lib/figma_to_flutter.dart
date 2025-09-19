import 'dart:async';
import 'package:flutter/material.dart';

typedef EventHandler = FutureOr<void> Function(dynamic);

// getApp RETURNS a Widget now
Widget getApp({
  Function()? withInit,
  Function()? onReady,
  Map<String, dynamic>? config,
  dynamic args,
}) {
  // Call withInit if provided
  try {
    if (withInit != null) withInit();
  } catch (_) {}

  // Trigger onReady asynchronously
  Future.delayed(const Duration(milliseconds: 10), () {
    try {
      if (onReady != null) onReady();
    } catch (_) {}
  });

  // Return placeholder widget
  return const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Center(
        child: Text("Figma to Flutter app placeholder"),
      ),
    ),
  );
}

void subscribeToEvent(String name, EventHandler handler) {
  if (name == 'pageLoaded' || name == 'loaded') {
    Future.microtask(() => handler(null));
  }
}

void sendEvent(String name, dynamic data) {
  // In real app, send data to listeners
}

void pushPendingEvents() {}
