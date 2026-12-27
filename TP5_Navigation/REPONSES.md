# Atelier 5 : réponses aux questions

**1. Rôle de `setState`**
`setState` modifie `_currentIndex` et signale à Flutter que l'état a changé. Flutter relance alors `build()` : le corps affiche `_pages[_currentIndex]` et la barre met en évidence le bon onglet.

**2. Si `_currentIndex` n'est pas mis à jour dans `onTap`**
Le clic est reçu, mais rien ne change à l'écran : la même page reste affichée et le même onglet reste sélectionné. `BottomNavigationBar` ne mémorise pas l'onglet actif, il affiche seulement la valeur de `currentIndex`.

**3. Ajouter une nouvelle page**
1. Créer le widget de la page.
2. L'ajouter à la liste `_pages`.
3. Ajouter un `BottomNavigationBarItem` à la même position dans `items`.

**4. Quatrième page « Paramètres »**
Elle est ajoutée dans `lib/screens/navigation_bar_screen.dart` (classe `ParametresPage`, icône `Icons.settings`). À partir de quatre onglets, il faut `type: BottomNavigationBarType.fixed` pour garder tous les libellés visibles. Le test « les quatre onglets affichent leur page » vérifie son intégration.
