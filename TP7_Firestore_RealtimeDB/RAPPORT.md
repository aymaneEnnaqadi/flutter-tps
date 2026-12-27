# TP 7 : Firestore et Realtime Database

## Application

`atelier7_crud` crée, lit, modifie et supprime des utilisateurs dans les deux bases, avec un onglet par base. Les services parlent à Firebase et les pages gèrent l'affichage. Les listes sont mises à jour en temps réel par `StreamBuilder`. L'application se connecte de façon anonyme pour satisfaire les règles de sécurité.

## Exercices choisis (J.1)

| Exercice | Code | Console | Règles |
|---|---|---|---|
| 2. Recherche par début de nom | `searchUsersStream` dans `firestore_service.dart` et champ de recherche dans `home_page.dart` | Aucun changement | Aucun changement |
| 3. Confirmation avant suppression | `confirmDelete` dans `user_dialog.dart`, appelé par `_deleteUser` dans les deux pages | Aucun changement | Aucun changement |

La recherche est sensible à la casse, car Firestore compare les chaînes telles quelles : « sa » ne trouve pas « Sara ». Une solution serait d'enregistrer aussi le nom en minuscules dans un second champ.

## Questions de réflexion (J.2)

**1. Document Firestore et nœud Realtime Database**
Firestore affiche des collections, des documents et des champs typés (`createdAt` est une date). Realtime Database affiche un seul arbre JSON : l'utilisateur est un nœud sous `/users`, et `createdAt` est un nombre de millisecondes.

**2. Pourquoi `update` est plus sûr que `set`**
`update` ne modifie que les champs fournis. `set` remplace tout le contenu : modifier seulement le nom et l'email effacerait `createdAt`. De plus, dans Firestore, `update` échoue si le document n'existe pas, ce qui évite d'en créer un par erreur.

**3. Pourquoi des règles si le formulaire vérifie déjà**
Le formulaire s'exécute sur l'appareil et peut être contourné par une application modifiée ou un script. Les règles s'exécutent sur les serveurs Firebase et s'appliquent à tous les clients mobiles et web.

**4. Choix de la base**
- Messagerie avec présence : Realtime Database, pour sa faible latence et `onDisconnect()`, qui signale la déconnexion d'un utilisateur.
- Catalogue avec filtres et tris : Firestore, car il combine plusieurs filtres et tris dans une requête et convient mieux à un grand volume de données.

**5. À l'expiration du mode test**
Si les règles ne sont pas remplacées, toutes les lectures et écritures des clients sont refusées. L'application affiche `permission-denied`. Les données restent dans la base et redeviennent accessibles après la publication de règles adaptées.

## Difficultés rencontrées

> À compléter personnellement.
