# Guide de l'alternance · La frise des missions — Homneo Business School

Application web de **vérification des missions & adéquation diplôme** pour l'alternance.
Le référent Homneo ouvre la fiche d'une certification au moment du recrutement et valide la
cohérence entre le poste proposé en entreprise et le référentiel du diplôme.

🔗 **En ligne :** `https://<votre-username>.github.io/Homneo-alternance-frise-mission/`

---

## Contenu

- `index.html` — page d'accueil, liste des certifications (BTS)
- `passeport-BTS-NDRC.html` — fiche BTS NDRC (RNCP 38368) : guide tuteur dépliant,
  frise des missions, checklist des compétences (OK / Alerte) par bloc, synthèse cohérence
- `homneo-logo*.png` — logos (design system Homneo)
- `deploy-github.ps1` — script de déploiement GitHub Pages

## Certifications

| Statut | Certification |
|--------|---------------|
| ✅ Disponible | BTS NDRC — Négociation et Digitalisation de la Relation Client |
| 🔜 À venir | BTS GPME — Gestion de la PME |
| 🔜 À venir | BTS MCO — Management Commercial Opérationnel |
| 🔜 À venir | BTS Professions Immobilières |
| 🔜 À venir | BTS Tourisme |
| 🔜 À venir | BTS Comptabilité et Gestion |

## Fiche NDRC — logique

- **Formulaire** — référent Homneo · alternant.e (nom, prénom, classe, campus, date) ·
  entreprise & tuteur (statut, formation tuteur, besoin de formation)
- **Évaluation par bloc** — chaque compétence est cochable individuellement (OK ✓ / Alerte ⚠) ;
  un verdict global + commentaire en bas de chaque bloc (un bloc reste validable même si une
  compétence bloque)
- **Synthèse** — compteurs blocs / compétences en alerte, décision de recrutement, export JSON / PDF

## Stack technique

- HTML / CSS / JavaScript — fichiers autonomes, aucune étape de build
- Polices Google Fonts (Montserrat + Inter), design system Homneo
- Déploiement : **GitHub Pages** — évolution prévue : **Supabase** (base PostgreSQL + Auth)
  pour l'enregistrement des fiches multi-postes
- Sauvegarde locale (navigateur) en attendant le branchement Supabase

## Déploiement

Clic droit sur `deploy-github.ps1` → « Exécuter avec PowerShell », puis suivre les étapes
(création du dépôt GitHub, push, activation de GitHub Pages).

---

© 2026 Homneo Business School · Guide de l'alternance
