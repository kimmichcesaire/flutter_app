# Catalogue de Ventes Privées — Flutter + Backend Python

Application mobile Flutter avec authentification, consommant une API REST
Python (Flask) qui expose un catalogue de produits ("ventes privées").

## Structure

```
projet_devoir/
├── server/                 # Backend Python (Flask)
│   ├── data/
│   │   ├── users.json      # Comptes utilisateurs (id, email, password, nom, prenom)
│   │   └── ventes.json     # Catalogue de produits (12 produits, 3 catégories)
│   ├── server.py
│   └── requirements.txt
└── flutter_app/            # Application Flutter
    ├── lib/
    │   ├── main.dart               # Point d'entrée + vérification auto-login
    │   ├── models/
    │   │   ├── user.dart
    │   │   └── produit.dart
    │   ├── services/
    │   │   ├── api_service.dart    # Appels HTTP vers l'API Flask
    │   │   └── session_service.dart# Persistance de session (SharedPreferences)
    │   └── screens/
    │       ├── login_screen.dart
    │       ├── products_screen.dart
    │       └── product_detail_screen.dart
    └── pubspec.yaml
```

## 1. Lancer le serveur Python

```bash
cd server
python -m venv venv          # optionnel mais recommandé
venv\Scripts\activate         # Windows (ou: source venv/bin/activate sur macOS/Linux)
pip install -r requirements.txt
python server.py
```

Le serveur démarre sur `http://0.0.0.0:5000` (accessible via `http://localhost:5000`).

Endpoints disponibles :
- `POST /api/login` — body JSON `{"email": "...", "password": "..."}`
- `GET /api/produits` — liste complète des produits
- `GET /api/produits/<id>` — détail d'un produit

Comptes de test (voir `server/data/users.json`) :
- `sophie.martin@example.com` / `azerty123`
- `karim.benali@example.com` / `motdepasse2`
- `lea.dubois@example.com` / `poussin44`

## 2. Lancer l'application Flutter

```bash
cd flutter_app
flutter pub get
flutter run
```

### Configuration de l'URL du serveur

L'URL de base est définie dans `lib/services/api_service.dart` :
- **Émulateur Android** : utilise automatiquement `10.0.2.2` (alias de `localhost`
  de la machine hôte depuis l'émulateur).
- **Web / Desktop / iOS Simulator** : utilise `localhost`.
- **Appareil physique** : remplacez `localhost` par l'adresse IP locale de votre
  machine sur le réseau (ex. `192.168.1.42`), le serveur Flask et l'appareil
  devant être sur le même réseau Wi-Fi.

## Fonctionnement

1. Au démarrage, l'application vérifie via `SharedPreferences` si une session
   utilisateur existe déjà localement. Si oui, elle affiche directement la
   liste des produits (auto-login). Sinon, elle affiche l'écran de connexion.
2. L'écran de connexion appelle `POST /api/login`. En cas de succès, les
   informations utilisateur (sans mot de passe) sont sauvegardées localement
   puis l'utilisateur est redirigé vers la liste des produits.
3. La liste des produits appelle `GET /api/produits` et affiche une grille
   avec image, titre et prix. Un tap ouvre l'écran de détail.
4. Le bouton de déconnexion (icône dans l'AppBar) supprime la session locale
   et retourne à l'écran de connexion.
