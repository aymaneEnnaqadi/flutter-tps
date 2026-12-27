import 'package:flutter/material.dart';

import 'processed_data.dart';

class AsyncPage extends StatefulWidget {
  const AsyncPage({super.key});

  @override
  State<AsyncPage> createState() => _AsyncPageState();
}

class _AsyncPageState extends State<AsyncPage> {
  bool _loading = false;
  String _result = 'Appuyez sur un bouton';

  // L'interface reste fluide pendant que la tâche tourne en arrière-plan
  Future<void> _run(String label, Future<ProcessedData> Function() task) async {
    setState(() {
      _loading = true;
      _result = '$label : chargement...';
    });
    try {
      final processedData = await task();
      _result = '$label → Données traitées : ${processedData.data}';
    } catch (e) {
      _result = '$label → $e';
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<ProcessedData> _withError() async {
    final id = await loadIdFromBrokenDisk();
    return ProcessedData(await fetchNetworkData(id));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Async, Await et Futures',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Disque (1 s) → identifiant → réseau (2 s) → traitement'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _loading
                ? null
                : () => _run('async/await', createProcessedData),
            child: const Text('Lancer avec async / await'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _loading
                ? null
                : () => _run('.then()', createProcessedDataWithThen),
            child: const Text('Lancer avec .then()'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _loading ? null : () => _run('try/catch', _withError),
            child: const Text('Simuler une erreur (try / catch)'),
          ),
          const SizedBox(height: 24),
          if (_loading) const Center(child: CircularProgressIndicator()),
          const SizedBox(height: 12),
          Text(_result, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
