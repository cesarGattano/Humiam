# Plan de travail E2 : réponse à un besoin data

*Compétences : C1, C2, C3, C4, C6. Établi le 04/12/2026.*

## Contexte

E1 est terminée (grilles d'entretien, plan d'enquête). E2 demande de répondre « dans son intégralité » au besoin data de Humiam. Le livrable est un rapport professionnel de 10 à 15 pages, présenté lors d'une soutenance de 20 min, et il doit s'appuyer sur des « éléments de preuves de la réalisation du projet ».

Référence prioritaire : annexe 3 du règlement (grille individuelle), qui reprend mot pour mot les contraintes de [BLOC1.md](../BLOC1.md#évaluation-2-réponse-à-un-besoin-data).

## Décisions prises

* **Périmètre** : E2 pilote le **projet data global** de Humiam. Sa réalisation correspond à E4, E5 et E7, qui servent d'éléments de preuve. Le bilan et le retour d'expérience sont rédigés en mars 2027.
* **Ordre** : la note de synthèse d'abord. La veille (C4) et le suivi (C6) démarrent juste après, début janvier au plus tard, pour avoir environ 12 semaines d'historique daté. Risque accepté : cet historique sera plus court.
* **Volume** : un rapport de 15 pages au maximum, plus 15 pages d'annexes au maximum (les annexes ne comptent pas dans la limite). César accepte de sacrifier les parties jugées moins importantes, même si certains critères ne sont alors pas couverts. Chaque sacrifice est listé et assumé explicitement, et on prépare une réponse pour le jury.
* **Méthode de travail** : Claude accompagne et rédige une proposition, César valide tout manuellement.
* **Moyens réels** : réalisation **locale** (Docker), avec de l'**open source** autant que possible. Aucun budget personnel prévu : une centaine d'euros au maximum, pour des coûts inévitables. Des versions d'essai de cloud peuvent être utilisées en fin de période, à condition qu'elles couvrent la date de l'examen.

## Critères sacrifiés

| Compétence | Critère non couvert | Raison | Parade à l'oral |
|---|---|---|---|
| C6 | Les commandes communiquées aux prestataires externes couvrent les objectifs, la méthodologie, les outils, les livrables et les critères d'acceptance | Aspect prestataire non traité | À préparer |
| C3 | Le choix des éventuels prestataires techniques intègre leur démarche d'éco-responsabilité | Aspect prestataire non traité | Le mot « éventuels » permet de dire que, sans prestataire, le critère est sans objet |

## Incohérences assumées

Écarts entre la fiction de Humiam et sa réalisation, imposés par l'exercice de la certification.

| Incohérence | Raison | Parade à l'oral |
|---|---|---|
| La reprise des recettes de la plateforme actuelle se fait par **scraping**, alors que Humiam possède cette plateforme et pourrait lire sa base de données | La plateforme actuelle n'existe pas : un site web existant joue son rôle, et ses données ne sont accessibles que par scraping. Cela couvre aussi le type de source « scraping » exigé par C8 | « Dans la fiction, la reprise viendrait de la base de données ; faute de données réelles, je l'ai simulée par un scraping » |
| Seule une **sélection** des recettes est reprise | Capacité limitée à extraire l'ensemble des recettes d'un site de grande taille | À préparer |
| La fiction considère la reprise conforme aux CGU de la plateforme actuelle, mais le scraping vise un **site tiers réel** | Même raison que le scraping | Le choix du site tient compte de la légalité réelle : CGU, robots.txt, droit d'auteur, droit sui generis des bases de données. Site à choisir ensemble, lors de E4 |
| L'activité des bêta-testeurs est **synthétique** : générée en historique depuis le 16 novembre 2026, puis en flux continu jusqu'à fin mars 2027 | La bêta n'existe pas | Les mesures intermédiaires du bilan sont calculées sur ces données, pas inventées. Aucune donnée personnelle réelle n'est traitée, mais les traitements sont conçus comme pour des données réelles |
| L'équipe projet compte une dizaine de rôles, mais la réalisation est menée par **César seul**, avec l'assistance d'une IA | Projet de certification individuel | À préparer. Être transparent sur l'usage de l'IA et sur la part personnelle du travail |
| Dans la fiction, la plateforme et le projet data sont hébergés **dans le cloud** ; la réalisation tourne **en local** (Docker), avec des équivalents open source des services cloud | Aucun budget pour un hébergement réel | À préparer |

## Constats structurants

1. **Trois temporalités dans les 7 tâches**
   * *Avant-projet* : note de synthèse, avant-projet (cadrage), topographie des données, étude technique d'architecture.
   * *En continu jusqu'à mars 2027* : veille (au moins 1 h par semaine, planifiée, C4) et suivi de projet (outils, rituels, indicateurs, dépenses imputées au budget, C6).
   * *Fin de projet (février-mars 2027)* : bilan opérationnel et financier, retour d'expérience. Ils s'appuient sur la réalisation des blocs 2 à 4.
2. **Densité** : SMART, RICE, benchmark, topographie en 4 parties, étude technique en 10 rubriques avec matrice des flux, registre RGPD, RGESN, bilan, retour d'expérience, bulletin de veille. Le corps du rapport reste synthétique ; les annexes portent le détail (glossaire métier, matrice des flux, registre des traitements, décisions d'architecture, tableau RICE, budget, bulletin).
3. **Recouvrement avec E3** : l'avant-projet est aussi un document associé à E3 (feuille de route, calendrier, équipe, C5). L'oral peut agréger E1 à E3 en une mise en situation unique de 60 min : l'avant-projet est écrit une fois et réutilisé en E3.
4. **Cohérence avec les blocs 2 à 4** : l'étude technique (C3) fixe l'architecture que réaliseront E4 (collecte, au moins 5 types de sources pour C8), E5 (entrepôt de données) et E7 (data lake). E6 reste hors périmètre : E2 porte sur le pilotage.
5. **Points de vigilance de la grille** (risques de « non acquis ») :
   * C6 : outils de suivi réellement configurés et accessibles (RGAA), indicateurs mis à jour, dépenses imputées au budget, avec des preuves datées.
   * C4 : bulletin dans un format accessible (Valentin Haüy, AcceDe). Le PDF LaTeX non balisé est un risque : format à décider (HTML ou courriel accessible, document structuré).
   * C3 : processus RGPD « définis et illustrés ».
   * C1 : accessibilité anticipée côté équipe (postes de travail) **et** côté utilisateurs finaux (interfaces, documentations, communications).

## Décisions de contexte à prendre avant la rédaction

À consigner dans [context/](../../../context), une à la fois :

* **Synthèse d'enquête fictive** (sortie de l'étape 4 du plan d'enquête E1) : ce qui est ressorti des entretiens, arbitrage des paramètres ouverts de [data_need.md](../../../context/data_need.md#paramètres-laissés-ouverts), seuils recueillis (base des objectifs SMART), priorités exprimées (base du RICE).
* **Moyens disponibles** : budget alloué au projet data, délai, équipe mobilisable (équipe Data et appuis), SI existant (hébergeur, outils déjà en place). Consignés dans [project_resources.md](../../../context/project_resources.md), avec le modèle des recettes dans [recipe_model.md](../../../context/recipe_model.md).
* **Gouvernance de la donnée** : propriétaires des données, rôle du data steward et du DPO, règles de validation. Consignée dans [data_governance.md](../../../context/data_governance.md).

## Étapes

| # | Étape | Sortie | Compétence | Échéance |
|---|---|---|---|---|
| 0 | Notions à apprendre (SMART, RICE, topographie, vues d'architecture, matrice des flux, décisions d'architecture, RGESN, registre RGPD, critères de fiabilité des sources) | `notions.md` (César) | toutes | au fil de l'eau |
| 1 | Budget de pages : répartir les 15 + 15 pages entre les sections, repérer d'autres critères à sacrifier | tableau dans ce plan | toutes | décembre |
| 2 | Synthèse d'enquête fictive et décisions de contexte | `context/` | C1 | décembre |
| 3 | Note de synthèse (introduction, objectifs SMART et périmètre, étude d'opportunités et benchmark, faisabilité, conclusions RICE) | section du rapport | C1 | décembre |
| 4 | Lancement de la veille : thème, sources fiables, agrégateur, créneau hebdomadaire | fiche de veille, journal daté | C4 | début janvier au plus tard |
| 5 | Configuration du suivi de projet : outil accessible, rituels documentés, indicateurs, budget prévisionnel | tableau de suivi, règles des rituels | C6 | début janvier au plus tard |
| 6 | Avant-projet : hypothèses et préconisations techniques macro, accessibilité (équipe et utilisateurs finaux), actions RGPD techniques et non techniques | section du rapport, document partagé avec E3 | C1 | janvier |
| 7 | Topographie des données : sémantique et glossaire métier, modèles de données, traitements et flux, mise à disposition et accès | section du rapport, annexes | C2 | janvier |
| 8 | Étude technique d'architecture : 10 rubriques, matrice des flux, décisions d'architecture, RGPD, RGESN, risques et coûts | section du rapport, annexes, diagrammes | C3 | janvier, avant E4 |
| 9 | Bilan opérationnel et financier, retour d'expérience sur les problèmes et arbitrages | sections finales | C1, C6 | mars 2027 |
| 10 | Bulletin de veille accessible | annexe ou document séparé | C4 | mars 2027 |
| 11 | Matrice de traçabilité critères ↔ sections, questions probables du jury | fichiers de préparation | toutes | mars 2027 |
