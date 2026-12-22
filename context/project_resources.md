# Moyens du projet data

Moyens disponibles pour le projet data de Humiam (voir [data_need.md](data_need.md)) : délai, équipe mobilisable, SI existant, budget. Ils alimentent la note de synthèse et l'avant-projet de l'évaluation E2.

## Délai

### Calendrier du projet

* **Convention pour la certification** : le calendrier fictif du projet data reprend le **calendrier réel** de sa réalisation. Les preuves datées du suivi de projet (C6) et de la réalisation (E4, E5, E7) restent ainsi cohérentes avec la fiction.
* **Lancement** : **lundi 7 décembre 2026**, après la validation de la synthèse de l'enquête (voir [survey_synthesis.md](survey_synthesis.md#déroulé-de-lenquête)).
* **Clôture** : **mercredi 31 mars 2027**. C'est une limite ferme, qui borne aussi le budget.
* **Durée** : **80 jours ouvrés**, hors jours fériés (25 décembre, 1er janvier, lundi de Pâques du 29 mars).

### Phase bêta

* **Durée** : 6 mois, du **lundi 16 novembre 2026** à **mi-mai 2027**. Le début un lundi aligne la bêta sur la semaine, unité de mesure de la régularité d'usage.
* Les entretiens de l'enquête (novembre 2026) se tiennent au début de la bêta : l'activité des bêta-testeurs est déjà collectée, mais pas encore exploitée.
* **Décalage assumé** : les livrables indispensables arrivent environ 2 mois et demi après le début de la bêta. Les tableaux de bord exploitent rétroactivement l'activité collectée depuis le lancement.
* **Clôture avant la fin de la bêta** : le projet est clôturé avant la mesure finale des cibles « d'ici la fin de la phase bêta ». Le bilan porte sur les livrables, les coûts et des mesures intermédiaires ; il planifie la mesure finale de mi-mai 2027.

### Jalons par priorité

Chaque groupe de priorité (voir [survey_synthesis.md](survey_synthesis.md#priorités-exprimées)) a sa propre échéance.

| Jalon | Contenu | Échéance |
|---|---|---|
| J1 | Socle technique et livrables **indispensables** : engagement, accueil des contenus maison, usages, concrétisation | fin janvier 2027 |
| J2 | Livrables **intermédiaires** : top 50 des tendances, caractère sain, reprise des recettes | mi-mars 2027 |
| J3 | Livrables qui **peuvent attendre** : bilans de campagne des recettes sponsorisées, suivi du caractère local | avant la clôture, si la marge le permet |
| Clôture | Bilan opérationnel et financier, retour d'expérience | fin mars 2027 |

* **Règle d'arbitrage** : en cas de dérive, J3 est sacrifié en premier. Les livrables sacrifiés sont reportés après le projet, et l'arbitrage est consigné dans le bilan.
* Sacrifier les bilans de campagne retarde la mesure des cibles des recettes sponsorisées.

## Équipe mobilisable

### Pilotage

* Le **head of data / data architect** porte aussi la casquette de **chef de projet** : il pilote le projet, conçoit l'architecture et définit la gouvernance de la donnée.

### Mobilisation

* **Règle** : aucun rôle n'est mobilisé à 100 %. La marge couvre les imprévus (maladie, congés, sollicitations hors projet).
* Les pourcentages s'appliquent sur toute la durée du projet (décembre 2026 à fin mars 2027).

| Rôle | Mobilisation | Apport |
|---|---|---|
| Head of data / data architect | 80 % | Pilotage, architecture, gouvernance |
| Data engineer ×2 | 80 % chacun | Collecte, pipelines, stockage |
| Analytics engineer | 80 % | Modélisation pour l'analyse |
| Data analyst | 80 % | Tableaux de bord, indicateurs |
| Data steward | 50 % | Glossaire métier, qualité, habilitations |
| *Appuis ponctuels* | | |
| Cloud / DevOps engineer | 20 % | Infrastructure, suivi des coûts (FinOps) |
| Database engineer ou administrateur·rice de bases de données | 15 % | Accès aux bases du MVP |
| Dev back-end | 10 % | Événements de suivi d'activité dans le MVP |
| UX/UI designer | 10 % | Accessibilité des tableaux de bord |
| Cybersecurity engineer | 5 % | Gestion des accès |
| Juriste / DPO | 10 % | AIPD, registre des traitements |
| Responsable administratif·ve et financier·ère | ponctuel | Suivi budgétaire |

### Contrainte de disponibilité

* La bêta génère une **charge de travail importante** pour les équipes Dev, Infra & cloud et Base de données. Les appuis qui en viennent sont **limités** : leur disponibilité est un risque pour le projet, à traiter dans l'étude de faisabilité et dans l'étude technique.

### Équipe métier

* Le temps de l'équipe métier (responsable éditorial·e, community managers, nutritionnistes, chargé·e de partenariats) consacré au projet (recette, validation) **n'est pas compté** dans le projet. Leur activité bascule de la plateforme actuelle vers la nouvelle, sans que leur coût soit répercuté sur le projet pendant la bêta.

## SI existant

* **Convention pour la certification** : la plateforme et le projet data sont hébergés dans le cloud. La réalisation tourne en local, avec des équivalents open source des services de l'hébergeur (voir [plan.md](../deliverables/bloc1/evaluation2/plan.md#incohérences-assumées)).

### Hébergeur

* **Cloud français** (type Scaleway ou OVHcloud), qui héberge déjà le MVP. Le projet data s'appuie sur ses services.
* Raisons :
  * offres fondées en grande partie sur des services open source managés, qui ont un équivalent direct en local ;
  * hébergement en France, sans transfert de données hors UE (RGPD) ;
  * engagements et outils de mesure de l'empreinte environnementale publiés (RGESN, éco-responsabilité du prestataire pour C3), à vérifier lors de l'étude technique.
* **Fournisseur exact laissé ouvert** : il sera fixé au fil des choix techniques des blocs 2 à 4, pour maximiser la compatibilité avec la réalisation.

### Pile technique du MVP

* **Principe** : les catégories de stockage sont fixées ici ; les technologies exactes sont choisies au bloc 2, sauf mention contraire.

| Données | Stockage | Technologie |
|---|---|---|
| Comptes, ingrédients, catalogues, réactions, abonnements | Base **relationnelle** transactionnelle | **PostgreSQL** |
| **Recettes** : contenu, versions et liens entre recettes (voir [recipe_model.md](recipe_model.md)) | Catégorie **à part** : base **graphe** | Au bloc 2 (candidats : Neo4j Community, Apache AGE) |
| Activité des utilisateurs : connexions, recherches, interactions | Base **NoSQL** (orientée documents ou colonnes) | Au bloc 2 ; le choix du NoSQL y sera challengé |
| Photos et vidéos | Stockage **objet** | Celui de l'hébergeur |

* **Sources de la collecte (C8)** : la base relationnelle fournit le type « base de données » et la base NoSQL d'activité fournit le type « système big data ». Le data lake du projet (E7) puise dans cette dernière, sans se confondre avec elle. La base graphe des recettes est une source supplémentaire (voir [recipe_model.md](recipe_model.md#placement-dans-le-narratif)).
* **Moteur de recherche** : laissé implicite à ce stade.

### Outils en place

* **Convention pour la certification** : tout outil qui doit produire des preuves (suivi de projet, budget, code) est un outil **réellement utilisé**. La fiction reprend les outils réels.

| Catégorie | Outil | Réel ou fictif |
|---|---|---|
| Forge de code | GitHub | Réel |
| Suivi de projet | GitHub Projects : tableau, feuille de route, tickets datés | Réel |
| Documentation | Markdown versionné dans les dépôts | Réel |
| Suivi budgétaire | Tableur versionné, alimenté notamment par la facture cloud fictive | Réel |
| Messagerie d'équipe | Messagerie libre, non nommée | Fictif |
| Outil de BI | **Aucun** : aucune restitution n'existe encore. Son choix est une décision du projet, prise dans l'étude technique | |

* L'**accessibilité** des outils retenus (RGAA) est vérifiée lors de la configuration du suivi de projet (étape 5 du plan E2).

## Budget

Cette section fixe l'enveloppe allouée et la méthode. Le budget prévisionnel détaillé est établi dans l'étude de faisabilité de la note de synthèse.

### Périmètre

* **Coût complet** : temps de l'équipe projet, valorisé en coût journalier chargé, et dépenses externes (hébergement, outils, formation, adaptation des postes de travail).
* Le temps de l'équipe métier n'est pas compté (voir [Équipe métier](#équipe-métier)).

### Méthode d'imputation

* **Hébergement** : une **facture cloud fictive**, calculée à partir des tarifs publics de l'hébergeur et de l'usage mesuré réellement en local (volumes stockés, heures de calcul).
* **Temps de l'équipe** : il est **dérivé de la progression réelle** du projet. Temps imputé = charge estimée de la tâche × (durée réelle / durée prévue). Une tâche qui prend deux fois plus de temps que prévu consomme deux fois sa charge.
* Les dépenses imputées au budget (C6) sont ainsi datées et justifiables, et les écarts du bilan reflètent de vrais écarts.

### Coûts journaliers chargés

Hypothèses pour une PME française : salaire brut annuel × environ 1,45 de charges patronales, divisé par environ 218 jours travaillés.

| Rôle | Coût journalier | Jours (80 j × mobilisation) | Coût |
|---|---|---|---|
| Head of data / data architect | 470 € | 64 | 30,1 k€ |
| Data engineer ×2 | 330 € | 128 | 42,2 k€ |
| Analytics engineer | 320 € | 64 | 20,5 k€ |
| Data analyst | 280 € | 64 | 17,9 k€ |
| Data steward | 300 € | 40 | 12,0 k€ |
| Cloud / DevOps engineer | 365 € | 16 | 5,8 k€ |
| Database engineer | 345 € | 12 | 4,1 k€ |
| Dev back-end | 320 € | 8 | 2,6 k€ |
| UX/UI designer | 300 € | 8 | 2,4 k€ |
| Cybersecurity engineer | 385 € | 4 | 1,5 k€ |
| Juriste / DPO | 365 € | 8 | 2,9 k€ |
| **Total équipe** | | **416** | **≈ 142 k€** |

* Les dépenses externes sont faibles : hébergement de l'ordre de quelques centaines d'euros par mois, outils open source gratuits, formation éventuelle à la base graphe, provision pour l'adaptation des postes de travail.
* **Estimation d'ensemble** : de l'ordre de **145 à 150 k€**, avant provision pour aléas.

### Enveloppe allouée

* La direction alloue **140 k€**, soit **moins que l'estimation**. L'enveloppe est **serrée** : la nouvelle plateforme est financée sur fonds propres (voir [business_model.md](business_model.md#plateforme-actuelle)).
* **Conséquences** :
  * le budget prévisionnel doit être ramené dans l'enveloppe par des arbitrages explicites, car les moyens alloués doivent correspondre au budget prévisionnel (C5) ;
  * la règle « J3 sacrifié en premier » (voir [Jalons par priorité](#jalons-par-priorité)) trouve ici une justification financière ;
  * les arbitrages alimentent le bilan financier et le retour d'expérience.
