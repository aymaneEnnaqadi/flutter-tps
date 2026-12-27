// Simuler une lecture depuis le disque (opération asynchrone)
Future<int> loadIdFromDisk() async {
  try {
    await Future.delayed(
      const Duration(seconds: 1),
    ); // Simuler un délai de 1 seconde pour la lecture du disque
    return 123; // Retourne un identifiant fictif
  } catch (e) {
    throw Exception(
      'Erreur lors de la lecture de l\'identifiant depuis le disque : $e',
    );
  }
}

// Simuler une récupération de données réseau (opération asynchrone)
Future<String> fetchNetworkData(int id) async {
  await Future.delayed(
    const Duration(seconds: 2),
  ); // Simuler un délai de 2 secondes pour la récupération réseau
  return 'Données pour l\'ID $id'; // Retourne des données fictives pour cet identifiant
}

// Simuler une lecture qui échoue, pour montrer la gestion des erreurs
Future<int> loadIdFromBrokenDisk() async {
  try {
    await Future.delayed(const Duration(seconds: 1));
    throw const FormatException('secteur illisible');
  } catch (e) {
    throw Exception(
      'Erreur lors de la lecture de l\'identifiant depuis le disque : $e',
    );
  }
}

// Simuler le traitement des données récupérées
class ProcessedData {
  ProcessedData(this._data);
  final String _data;
  String get data => _data;
}

// Approche recommandée : async / await
Future<ProcessedData> createProcessedData() async {
  // Charger l'identifiant depuis le disque
  final id = await loadIdFromDisk();

  // Récupérer les données réseau en utilisant l'identifiant
  final networkData = await fetchNetworkData(id);

  // Traiter les données et les encapsuler dans un objet ProcessedData
  return ProcessedData(networkData);
}

// Ancienne approche : chaînage avec .then()
Future<ProcessedData> createProcessedDataWithThen() {
  // Charger l'identifiant depuis le disque
  return loadIdFromDisk().then((id) {
    // Récupérer les données réseau en utilisant l'identifiant
    return fetchNetworkData(id).then((networkData) {
      // Traiter les données et les encapsuler dans un objet ProcessedData
      return ProcessedData(networkData);
    });
  });
}
