# EduPro – Modèle Marketplace

## Flux visiteur / authentifié

- **Visiteur** : accueil, recherche, filtres, profil enseignant, avis, tarifs. Pas de réservation / message / paiement / avis.
- **Inscription** obligatoire uniquement au moment d’une action protégée (réserver, payer, message, laisser avis).
- **AuthGuard** : clic sur « Réserver » sans être connecté → modal « Créez un compte pour continuer » → après connexion/inscription → redirection vers la page de réservation (enseignant et pré-remplissage conservés).

## SEO (Web PWA)

- Utiliser des titres et meta par route (package `flutter_router` ou `go_router` avec `customBuilder` pour wrapper dans un `HtmlElementView` / meta tags si rendu côté serveur).
- Pour un vrai SEO, envisager un rendu côté serveur (SSR) ou un site statique en complément (Nuxt/Next) qui pointe vers la PWA.
- Sémantique : titres `H1` par page, textes alternatifs pour les images, URLs stables (`/teachers`, `/teachers/:id`).

## Mobile natif (préparation)

- Architecture feature-first et Riverpod déjà prêtes pour une app mobile.
- Remplacer ou adapter `StickyCtaBanner` / modales pour le tactile (bottom sheets).
- Utiliser les mêmes providers et use cases ; seules les vues (responsive / plateform-specific) changent.
- Prévoir `flutter_dotenv` ou `--dart-define` pour les clés par environnement (dev/prod, web/mobile).
