import 'package:flutter/material.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart'; 
import 'dart:io';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Volume Control',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: const SimpleVolumeControlScreen(),
    );
  }
}

class SimpleVolumeControlScreen extends StatelessWidget {
  const SimpleVolumeControlScreen({super.key});

  void _raiseVolume() {
    FlutterVolumeController.raiseVolume(0.1); 
    FlutterVolumeController.updateShowSystemUI(true);
  }

  void _lowerVolume() {
    FlutterVolumeController.lowerVolume(0.1); 
    FlutterVolumeController.updateShowSystemUI(true);
  }

  void _closeApp() {
    exit(0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Control sube/baja Volumen y apaga'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[

            // --- VOLUME CONTROL ARROWS (Up/Down) ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_downward, size: 56, color: Colors.blueGrey),
                  onPressed: _lowerVolume,
                  padding: const EdgeInsets.all(20),
                  tooltip: 'Bajar Volumen',
                ),
                const SizedBox(width: 60),
                IconButton(
                  icon: const Icon(Icons.arrow_upward, size: 56, color: Colors.blueGrey),
                  onPressed: _raiseVolume,
                  padding: const EdgeInsets.all(20),
                  tooltip: 'Subir Volumen',
                ),
              ],
            ),
            const SizedBox(height: 80),

            // --- POWER BUTTON (Closes App) ---
            const SizedBox(height: 20),
            IconButton(
              icon: const Icon(Icons.power_settings_new, size: 80, color: Colors.redAccent),
              onPressed: _closeApp,
              padding: const EdgeInsets.all(20),
              tooltip: 'Cerrar Aplicación',
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
