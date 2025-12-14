# LABE MOVE

Plateforme de mobilité pour organiser le transport en Guinée, en commençant par Labé.

## Vision du Projet

LABE MOVE permet aux utilisateurs (étudiants, travailleurs, citoyens) de :
- Réserver un siège à l'avance pour les trajets interurbains
- Connaître exactement l'heure de départ d'un véhicule
- Éviter l'attente, l'incertitude et le stress quotidien du transport

### Innovation Clé : Abonnements Transport
- Abonnement à un chauffeur privé
- Trajets récurrents quotidiens (domicile → école/travail)
- Horaire fixe, même véhicule, même chauffeur

## Architecture Technique

### Structure du Projet
```
lib/
├── core/
│   ├── theme/          # Thème avec couleur sky blue dominante
│   └── router/         # Configuration des routes
├── features/
│   ├── onboarding/     # Splash et onboarding
│   ├── auth/           # Connexion téléphone et sélection rôle
│   ├── passenger/      # Interface passager
│   └── driver/         # Interface chauffeur
└── shared/
    └── widgets/        # Composants réutilisables
```

### Technologies
- **Flutter** : Framework mobile
- **go_router** : Navigation
- **flutter_riverpod** : Gestion d'état
- **shared_preferences** : Stockage local

## Fonctionnalités Implémentées

### ✅ Écrans de Base
- [x] Splash screen avec branding LABE MOVE
- [x] Onboarding (3 écrans expliquant les avantages)
- [x] Connexion par téléphone (mock)
- [x] Sélection de rôle (Passager/Chauffeur)
- [x] Interface passager avec navigation par onglets
- [x] Interface chauffeur avec navigation par onglets

### 🚧 À Développer
- [ ] Recherche et réservation de trajets
- [ ] Gestion des abonnements
- [ ] Profils utilisateurs
- [ ] Notifications
- [ ] Intégration Firebase
- [ ] GPS et géolocalisation
- [ ] Système de paiement

## Lancement du Projet

```bash
# Installation des dépendances
flutter pub get

# Lancement sur Linux
flutter run -d linux

# Lancement sur Android (avec émulateur)
flutter run -d android

# Lancement sur Web
flutter run -d chrome
```

## Design System

- **Couleur principale** : Sky Blue (#87CEEB)
- **Style** : Moderne, professionnel, niveau Uber/Bolt
- **Focus** : Clarté et confiance

## Utilisateurs Cibles

- **Passagers** : Étudiants, travailleurs, citoyens
- **Chauffeurs** : Conducteurs indépendants, propriétaires de voitures privées

## Roadmap

1. **Phase 1** : Frontend complet avec services mock ✅
2. **Phase 2** : Intégration Firebase et authentification
3. **Phase 3** : GPS et géolocalisation
4. **Phase 4** : Système de paiement
5. **Phase 5** : Notifications push
6. **Phase 6** : Déploiement et tests utilisateurs
