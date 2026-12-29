# Veille technique

*Compétence : C4. Étape 4 du [plan de travail E2](plan.md#étapes). Commencé le 29/12/2026.*

Ce document consigne les décisions prises pour organiser la veille. Il alimentera la section « Veille » du rapport professionnel et le bulletin d'informations.

## Décisions prises

### Thème

**Les bases de données graphe** (décision du 29 décembre 2026).

* **Lien avec le projet** : la base graphe stocke les recettes de Humiam, leurs versions et leurs liens (voir [recipe_model.md](../../../context/recipe_model.md#stockage)). Le thème porte donc sur un outil mobilisé dans la mise en situation, comme le demande la grille.
* **Évaluations servies** : la décision d'architecture (E2, C3), la construction de la base et l'extraction des recettes (E4), l'alimentation du data lake et les calculs sur les liens entre recettes (E7).
* **Motivation** : c'est aussi un choix personnel de César, qui veut développer cette compétence.

**Points de vigilance** :

* **Fiabilité des sources** : beaucoup d'informations viennent des éditeurs, alors que la grille demande « l'absence d'intérêts personnels ». Chaque information d'éditeur est à recouper avec une source indépendante.
* **Matière dans la durée** : le choix du moteur est attendu au bloc 2. La veille doit garder son utilité ensuite, jusqu'au bulletin de mars.

### Question directrice

**« Comment choisir, exploiter et faire évoluer une base graphe open source pour les recettes de Humiam ? »** (décision du 29 décembre 2026)

Elle couvre le cycle de vie complet de la base et suit le calendrier du projet :

| Période | Angle | Utilité pour le projet |
|---|---|---|
| Janvier | **Choisir** : modèles, langages, licences, maturité des moteurs | Décision d'architecture (E2, C3) |
| Février | **Exploiter** : modélisation, performances, sauvegarde, sécurité | Construction de la base et extraction (E4) |
| Mars | **Faire évoluer** : nouvelles versions, calculs sur graphe | Data lake et liens entre recettes (E7), bulletin |

**Périmètre** : pour éviter un thème trop large, la veille se limite aux deux moteurs candidats, **Neo4j Community** et **Apache AGE**. La norme **ISO GQL** est suivie comme sujet transverse.

### Sources

Sources retenues le 29 décembre 2026. Leurs flux ont été testés le même jour.

| Source | Type | Apport | Réserve |
|---|---|---|---|
| [Versions de Neo4j](https://github.com/neo4j/neo4j/releases.atom) | Éditeur | Nouveautés, correctifs | Source primaire, mais intéressée |
| [Blog Neo4j](https://neo4j.com/blog/feed/) | Éditeur | Modélisation, usages | Très commercial, à recouper |
| [Versions d'Apache AGE](https://github.com/apache/age/releases.atom) | Fondation | Nouveautés, compatibilité avec PostgreSQL | Peu fréquent |
| [Planet PostgreSQL](https://planet.postgresql.org/rss20.xml) | Communauté, auteurs nommés | Écosystème d'Apache AGE | Volume élevé, à filtrer |
| [Graph Data Council](https://ldbcouncil.org/index.xml) (ex-LDBC) | Consortium | Benchmarks, langages de requête | Peu fréquent ; influence des membres à vérifier |

#### Évaluation de la fiabilité

Chaque source est évaluée selon les critères de la grille : ✅ respecté, ⚠️ respecté en partie, ❌ non respecté.

| Source | Auteur identifié | Compétences et indépendance | Contenu valable | Source structurée | Accessibilité | Confirmation ailleurs | Règle d'utilisation |
|---|---|---|---|---|---|---|---|
| Versions de Neo4j | ✅ Dépôt officiel de l'éditeur | ⚠️ Compétence reconnue, mais l'éditeur parle de son propre produit | ⚠️ Récent, mais annonces presque vides | ✅ Une entrée datée et numérotée par version | ✅ [Rapport de conformité WCAG](https://accessibility.github.com/conformance/github-com/) publié par GitHub | ⚠️ Versions faciles à vérifier, gains annoncés à recouper | Sert d'**alerte** : lire ensuite les notes de version sur le site de Neo4j |
| Blog Neo4j | ⚠️ Nom affiché, mais parfois différent entre le flux et la page | ⚠️ Fonction parfois affichée, mais auteurs salariés de l'éditeur | ⚠️ Récent et bien rédigé, mais peu de sources indépendantes citées | ✅ Rubriques, titres, dates | ⚠️ Bons signes sur la page d'accueil, mais aucune déclaration de conformité trouvée | ⚠️ Au cas par cas | Sert à **apprendre à modéliser et à écrire du Cypher**, pas à juger des performances. Privilégier la rubrique « developer », relever l'auteur sur la page, vérifier que la fonction existe dans l'édition Community |
| Versions d'Apache AGE | ✅ Mainteneur identifiable pour chaque version | ⚠️ Fondation Apache, comité de 13 membres, mais le projet décrit son propre logiciel | ✅ Notes de version détaillées | ✅ Une entrée par version d'AGE et de PostgreSQL | ✅ [Rapport de conformité WCAG](https://accessibility.github.com/conformance/github-com/) publié par GitHub | ⚠️ Versions vérifiables, gains de performance à recouper | Relever la **version de PostgreSQL visée** et le **statut** de la version, final ou candidat |
| Planet PostgreSQL | ✅ Blogs anonymes interdits, nom dans chaque titre | ⚠️ Publicité interdite et blogs approuvés par des modérateurs bénévoles ([politique](https://www.postgresql.org/about/policies/planet-postgresql/)), mais chaque auteur reste à vérifier | ⚠️ Publications presque quotidiennes, mais qualité variable d'un blog à l'autre | ✅ Articles datés, avec auteur et titre | ⚠️ Bons signes sur la page d'accueil, mais aucune déclaration trouvée et articles hébergés sur des blogs différents | ✅ Auteurs nombreux et documentation officielle de PostgreSQL | Lire les articles étiquetés par le filtre et survoler les autres titres. Vérifier l'auteur et son employeur. **Point fin janvier** sur l'utilité de la source, peu ciblée sur les graphes |
| Graph Data Council | ✅ Auteurs et employeur nommés sur l'article vérifié, à contrôler sur la page | ⚠️ Association à but non lucratif, mais financée par ses adhérents, dont Neo4j, Microsoft, AWS et Oracle ([liste](https://ldbcouncil.org/organizational-members/)) | ✅ Article de fond détaillé, mesures reproductibles, correction signalée | ✅ Rubriques claires | ⚠️ Textes alternatifs présents, mais ni lien d'évitement ni déclaration repérés | ✅ Retrait de SQL/PGQ confirmé par Neon | Pour chaque benchmark, relever **qui l'a réalisé**, **qui l'a financé** et **s'il a été audité**. Ne suffit pas à confirmer une affirmation de Neo4j, sauf résultat audité |

### Outil d'agrégation

**Thunderbird** (décision du 29 décembre 2026).

* **Cohérence avec les sources** : les cinq sources publient un flux RSS ou Atom, que Thunderbird sait lire.
* **Cohérence avec le budget** : logiciel gratuit et open source, sans abonnement ni serveur.
* **Accessibilité** : navigation au clavier et taille de police réglable. Mozilla indique des tests avec les lecteurs d'écran NVDA et JAWS sous Windows ; Orca, sous Linux, n'a pas été testé de façon approfondie ([documentation](https://support.mozilla.org/en-US/kb/thunderbird-accessibility-features)).
* **Limite** : les flux sont liés à un seul poste.
* **Configuration** (faite le 29 décembre 2026) : abonnement aux cinq flux, et un filtre « Graphe » qui étiquette les articles dont le titre contient « graph », « Apache AGE », « Cypher », « GQL » ou « PGQ ». Les autres articles sont conservés et parcourus rapidement ([capture d'écran](images/proof_tech_watch_starts.png)).
* **Fréquence d'ouverture** : deux ou trois fois par semaine. Le flux de Planet PostgreSQL ne contient que ses 30 derniers articles, soit environ une semaine : au-delà, des articles seraient perdus.

### Créneau hebdomadaire

Décision du 29 décembre 2026.

* **Séance** : le **lundi à 21 h**, pendant **1 h** : environ 20 min de tri, 30 min de lecture et 10 min de notes.
* **Rattrapage** : si la séance n'a pas été faite, elle est rattrapée le mardi, le mercredi ou le vendredi à 21 h.
* **Période** : du **4 janvier au 22 mars 2027**, soit 12 séances. Les jours restants avant le 1er avril servent à finaliser le bulletin.
* **Preuves** : des tâches hebdomadaires dans Google Agenda, cochées une fois la séance faite, et le journal de veille daté.

### Journal de veille

Décision du 29 décembre 2026. Le journal est tenu dans [tech_watch_log.md](tech_watch_log.md).

* **Contenu** : une entrée par séance, avec une à trois informations. Chacune indique sa source, son auteur, sa date, son recoupement et sa conséquence pour Humiam.
* **Datation** : un commit après chaque séance.
* **Remise au jury** : le journal est converti en LaTeX et intégré au [dossier de veille](#dossier-de-veille).

### Synthèses

Deux synthèses sont communiquées aux parties prenantes (décision du 29 décembre 2026).

| Synthèse | Date | Contenu | Destinataires (dans la fiction) |
|---|---|---|---|
| **Note intermédiaire** (1 page) | Fin janvier 2027 | Comparaison de Neo4j Community et d'Apache AGE, recommandation | Head of data, database engineer, équipe Infra & cloud |
| **Bulletin final** | Fin mars 2027 | Bilan des trois angles (choisir, exploiter, faire évoluer) et recommandations pour la suite | Les mêmes, ainsi que les data engineers, l'équipe IA et les community managers |

La note intermédiaire alimente la décision d'architecture sur la base des recettes (étape 8 du plan E2).

**Format** : PDF produit en LaTeX, comme les autres livrables, pour ne pas multiplier les formats. Les PDF ne sont pas balisés : le critère d'accessibilité n'est donc couvert que par la mise en page (contrastes, police, structure). Ce sacrifice est assumé (voir [plan.md](plan.md#critères-sacrifiés)).

### Dossier de veille

Toute la veille est remise au jury dans un **document unique, séparé du rapport** (décision du 29 décembre 2026). Il contient, dans l'ordre :

1. le bulletin final ;
2. la note intermédiaire de janvier ;
3. le journal de veille, avec l'évaluation complète des sources.

**Dans le rapport** : la section « Veille » se suffit à elle-même (thème, créneau, outil, sources, nombre de séances tenues, principale recommandation) et renvoie au dossier. Son annexe présente une version condensée du tableau des sources.

## Reste à faire

* [ ] Relire l'information du travail préparatoire dans le journal, avant la première séance
* [ ] Faire le point sur l'utilité de Planet PostgreSQL (fin janvier)
* [ ] Condenser le tableau des sources en une demi-page pour l'annexe du rapport

## Critères de la grille (C4)

| Critère | État |
|---|---|
| Le thème porte sur un outil ou une réglementation mobilisés dans la mise en situation | Couvert |
| Les temps de veille sont planifiés régulièrement (au moins 1 h par semaine) | Planifié, à prouver par le journal |
| Les outils d'agrégation sont cohérents avec les sources et le budget | Couvert |
| Les synthèses sont communiquées aux parties prenantes dans un format accessible | Diffusion prévue ; format accessible sacrifié |
| Les informations partagées répondent au thème choisi | À vérifier dans chaque synthèse |
| Les sources répondent aux critères de fiabilité | Évaluées ; l'indépendance n'est que partielle, compensée par les règles d'utilisation |
