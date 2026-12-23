# Note de synthèse

## Introduction

Humiam est une PME d'une cinquantaine de salariés qui exploite une plateforme de recettes de cuisine communautaires. Cette plateforme est devenue limitée en termes de possibilités, et de nombreux aspects affectent l'expérience utilisateur. Les outils de mesure d'audience sont également limités aux mesures globales de l'hébergeur ; de ce fait, l'équipe métier est contrainte de faire des choix sans données fiables sur lesquelles se reposer.

L'entreprise a décidé de la remplacer par une nouvelle plateforme, pensée comme un réseau social autour du partage de recettes de cuisine. Les utilisateurs peuvent y compiler des catalogues de recettes et manipuler celles-ci au sein d'espaces personnels conçus pour leurs besoins. Les utilisateurs peuvent interagir entre eux par des réactions, ou du partage de contenu. Des outils sont déployés pour faciliter la cuisine au quotidien de l'inspiration à la création et la réalisation des recettes tous les jours. Avec cette plateforme, l'entreprise souhaite favoriser l'expérience utilisateur faisant le pari de ce critère comme source de revenu puisque le modèle est basé sur des micro-paiements volontaires et révocables contre des privilèges. L'entreprise souhaite porter également deux orientations nouvelles : la promotion d'une alimentation saine, de saison et locale, et une publicité par recettes sponsorisées, jamais intrusive.

Un MVP est ouvert depuis novembre 2026 à un panel de bêta-testeurs, pour une phase bêta de six mois. L'activité des bêta-testeurs (connexions, recherches, interactions) est collectée, mais son exploitation n'est pas encore définie. Les enjeux du projet data sont donc triples : évaluer la nouvelle plateforme comme remplaçante de la plateforme actuelle, permettre à l'équipe métier d'analyser les usages autour de ces nouvelles orientations, et permettre au chargé de partenariats de déployer un nouveau marché publicitaire auprès des annonceurs.

Le besoin a été exprimé par le responsable éditorial, épaulé des community managers, et complété par le chargé de partenariats. Nous le reformulons ainsi : collecter, fiabiliser et mettre à disposition les données de la nouvelle plateforme et des sources externes utiles, afin de mesurer l'engagement de la communauté, les tendances, le caractère sain et local des recettes, l'accueil des contenus maison, la régularité d'usage et l'aboutissement des recherches, ainsi que la visibilité des recettes sponsorisées.

Cette note présente d'abord les objectifs SMART et le périmètre fonctionnel du projet, puis l'étude d'opportunités, qui synthétise les entretiens métier. Elle évalue ensuite la faisabilité du projet et la gouvernance de la donnée, avant de conclure par une priorisation RICE.

## Objectifs et périmètre fonctionnel du projet

Le projet data se déroule de décembre 2026 à mars 2027, pendant la phase bêta (novembre 2026 à mai 2027). Ses objectifs découlent des cibles que se sont fixées les équipes métier et le chargé de partenariats.

### Cibles métier

Elles sont à atteindre d'ici la **fin de la phase bêta** (mai 2027). Leur atteinte dépend des actions métier (ligne éditoriale, animations, parcours d'initiation) ; le projet data les rend mesurables. Elles sont détaillées sous forme SMART en annexe, avec les définitions métier associées.

* **Engagement de la communauté** : 30 % des utilisateurs actifs durant une semaine donnée y réalisent au moins une action engageante (appropriation, intention ou réalisation).
* **Accueil des contenus maison** : une recette maison suscite, en médiane, deux fois plus d'actions engageantes qu'une recette communautaire comparable.
* **Régularité d'usage** : 60 % des comptes sont réguliers, et 60 % des inscrits durant la bêta suivent le parcours d'initiation jusqu'au bout.
* **Aboutissement des recherches** : au plus 5 % des recherches restent sans résultat, et la moitié des autres aboutissent.
* **Tendances** : chaque mois, un quart des contenus maison suit les tendances en cours, un quart les anticipe, et la moitié est de saison.
* **Caractère sain** : toutes les recettes du top 50 sont vérifiées par un nutritionniste dans la semaine, et le calcul automatique s'écarte, en médiane, de moins de 10 points sur 100 de leur évaluation.
* **Recettes sponsorisées** : elles sont diffusées dans le rayon ciblé par les restaurateurs, ne dépassent pas 10 % des recettes affichées, et figurent en première page dans 10 % des recherches qui leur correspondent.
* **Caractère local** : aucune cible chiffrée ; il s'agit de constituer des données pour la stratégie après la bêta.

Le projet se clôt le 31 mars 2027, avant la fin de la bêta : il livrera une mesure intermédiaire de ces cibles et planifiera leur mesure finale.

### Objectifs SMART du projet

Les objectifs du projet suivent les priorités validées par le responsable éditorial à l'issue de l'enquête, avec une échéance par groupe de livrables. Ils sont rédigés selon la méthode SMART :

* **Spécifique** : l'objectif est précis et clair dans sa formulation, il doit être directement relié au travail de la personne en charge de le réaliser.
* **Mesurable** : l'objectif est qualifié ou quantifié (seuil, niveau, valeur à atteindre) que ce soit sur son résultat, ou sa fréquence de rafraîchissement en cas de processus automatique.
* **Acceptable (et ambitieux)** : l'objectif fait sens par rapport à l'activité de l'entreprise et il est accepté par ceux qui le portent ; il est assez ambitieux pour être motivant.
* **Réaliste** : l'objectif doit être possible à atteindre (plus contraignant qu'un simple souhait) compte tenu des moyens et des capacités de ceux qui le réaliseront.
* **Temporellement défini** : l'objectif a un délai et une date butoir.

**O1 : restitutions indispensables à la bêta.** D'ici fin janvier 2027, mettre en service le socle technique (collecte de l'activité des bêta-testeurs et des sources externes, stockage, transformation, contrôles de qualité, mise à disposition ; voir annexe) et quatre tableaux de bord : l'engagement et les usages pour les community managers, l'accueil des contenus maison pour le responsable éditorial, la concrétisation pour les deux. Chaque tableau de bord couvre l'activité collectée depuis le début du bêta-test, est mis à jour chaque semaine et est validé par ses exploitants. L'équipe Data y consacre les huit premières semaines du projet.

**O2 : restitutions intermédiaires.** D'ici mi-mars 2027, en s'appuyant sur le socle livré par O1 : publier chaque semaine le top 50 des tendances sur la plateforme, et les recettes en progression en interne ; calculer automatiquement le score du caractère sain de toutes les recettes structurées convenablement, et signaler chaque semaine aux nutritionnistes les recettes qui entrent dans le top 50 ; migrer la sélection par l'équipe métier des recettes de la plateforme actuelle, anonymisées et contrôlées automatiquement. L'équipe Data y consacre six semaines du projet.

**O3 : restitutions qui peuvent attendre.** Si la marge le permet, avant le 31 mars 2027 : produire chaque mois, pour le chargé de partenariats, un bilan de campagne accessible par annonceur des recettes sponsorisées testées pendant la bêta, et pour le responsable éditorial, le suivi du caractère local. L'enveloppe allouée étant serrée, cet objectif est le premier sacrifié en cas de dérive et reporté après le projet.

**O4 : clôture.** Le 31 mars 2027, remettre à la direction un bilan opérationnel et financier qui donne une mesure intermédiaire de chaque cible métier, explique chaque écart aux objectifs et au budget prévisionnel, et planifie la mesure finale de mi-mai 2027.

### Périmètre fonctionnel

Le périmètre fonctionnel couvre :
* les neuf livrables des objectifs O1 à O3, destinés à l'équipe métier et au chargé de partenariats. À noter que le top 50 des tendances et le score du caractère sain sont aussi affichés aux utilisateurs ;
* le socle technique qui les alimente :
  * l'activité des bêta-testeurs collectée par le MVP (connexions, recherches, interactions),
  * les recettes et leurs métadonnées,
  * une sélection par l'équipe métier des recettes de la plateforme actuelle,
  * des sources de données externes :
    * tables nutritionnelles Ciqual et Open Food Facts,
    * référentiel des produits de saison,
    * référentiel des productions par territoire,
    * référentiel des communes,
    * calendrier des fêtes et événements ;
* la gouvernance de la donnée nécessaire à ces livrables : glossaire métier, registre des traitements, habilitations.

## Étude d'opportunités

L'enquête par les entretiens métier s'est déroulée en novembre 2026, en douze séances : sept entretiens avec les producteurs de données, puis cinq avec les exploitants. La synthèse a été validée début décembre 2026 par le responsable éditorial.

**Constat actuel** : les équipes métier travaillent et décident aujourd'hui sans données fiables (métriques de l'hébergeur, commentaires). Les recherches des utilisateurs ne sont pas enregistrées. L'évaluation d'un nutritionniste d'une recette se fait en 30 minutes, et ne permet pas d'envisager de suivre le volume des recettes communautaires. Le chargé de partenariats, au stade de la prospection, n'a encore aucun moyen de mesure à présenter aux annonceurs.

**Opportunités** :

* **Activité déjà collectée** : le MVP enregistre l'activité des bêta-testeurs depuis novembre 2026. Les tableaux de bord de O1 pourront couvrir rétroactivement toute la phase bêta.
* **Saisie structurée des ingrédients** (choix dans une liste, quantité, unité) : elle rend possibles les calculs automatiques du caractère sain et de la saisonnalité (O2).
* **Données publiques de référence** fondent le score du caractère sain sans coût de licence (O2).
* **Panel appétent** pour les solutions numériques d'aide à la cuisine justifie des cibles d'engagement et de régularité élevées (O1).
* **Demande croissante de recettes de saison** chez les utilisateurs qui se mettent au fait maison (O2).

**Contraintes** :

* **Aucune valeur de référence** : la plateforme actuelle ne mesure presque rien. La mesure intermédiaire du bilan (O4) servira de première référence.
* **Biais du panel** : les bêta-testeurs sont plus motivés que le grand public. Les cibles d'engagement et de régularité (O1) pourraient ne pas tenir après l'ouverture de la plateforme.
* **Croissance du panel**, de 500 à 3 000 bêta-testeurs : en début de bêta, le top 50 pourrait être instable et les comparaisons dans le temps délicates (O2).
* **Sources externes imparfaites** (Ciqual, Open Food Facts) : fiches incomplètes ou erronées, ne couvrant pas tous les produits du commerce. La vérification par les nutritionnistes reste indispensable (O2).
* **Dépendances entre objectifs** : la cible de 5 % de recherches sans résultat (O1) dépend de la taille du catalogue, donc de la reprise des recettes livrée en O2.
* **Exigences RGPD** : une analyse d'impact (AIPD) avant l'exploitation des données de la bêta, aucune collecte de l'engagement passif pendant la bêta, une conservation des données d'activité limitée à 13 mois. Elles conditionnent la mise en service de O1. L'activité peut en outre révéler indirectement des données sensibles, comme les **convictions religieuses** ou l'**état de santé**, au travers des recherches sur des régimes ou des usages durant certaines fêtes.

**Arbitrages** : trois points de tension sont apparus entre les acteurs et ont été arbitrés lors de la validation de la synthèse.

* **Community managers et juriste / DPO** : les métriques individuelles voulues par les premiers se heurtaient au principe de minimisation. Leur accès est réservé aux community managers et tracé.
* **Chargé de partenariats et community managers** : la visibilité attendue par les annonceurs s'opposait à la non-intrusion attendue par la communauté. Les recettes sponsorisées sont plafonnées à 10 % des recettes affichées, avec une couverture minimale garantie.
* **Calcul automatique et intelligence collective** sur la saisonnalité : l'avis validé de la communauté prime, et le responsable éditorial analyse les écarts et corrige les classifications manifestement erronées.

## Étude de la faisabilité et gouvernance de la donnée

### Faisabilité

**Objectifs** : O1 et O2 occupent quatorze des seize semaines du projet. Les deux semaines restantes vont au bilan de clôture (O4) et, si la marge le permet, à O3. Les objectifs ne dépendent d'aucune donnée à créer : l'activité est déjà collectée par le MVP, à quelques événements de suivi près ajoutés par le développeur back-end, et les sources externes sont publiques.

**Qualité** : un livrable est accepté lorsqu'il est validé par ses exploitants, couvre l'activité collectée depuis le début de la bêta (novembre 2026) et est mis à jour à la fréquence attendue (hebdomadaire ou mensuelle). La qualité des données repose sur des contrôles automatiques dès le socle technique (O1). Les recettes reprises passent un contrôle qualité automatique dont le taux de rejet est mesuré, et la vérification du top 50 par les nutritionnistes compense les imperfections des sources externes.

**Coûts** : le budget prévisionnel atteint l'enveloppe allouée de 150 k€ : 142 k€ pour le temps de l'équipe projet (416 jours), 2,4 k€ de dépenses externes plafonnées (hébergement, adaptation des postes de travail) et 5,6 k€ pour la période de surveillance. L'enveloppe étant serrée, O3 sort du budget : il n'est réalisé que sur la marge pour aléas des dernières semaines.

**Délais** : 80 jours ouvrés, du 7 décembre 2026 au 31 mars 2027, une limite ferme qui borne aussi le budget. Les jalons suivent les priorités : J1 fin janvier (O1), J2 mi-mars (O2), J3 avant la clôture si la marge le permet (O3). Les livrables indispensables arrivent environ deux mois et demi après le début de la bêta, ce que compense leur couverture rétroactive.

**Moyens mobilisables** :

* **Équipe Data** : le head of data, qui est aussi chef de projet et architecte, deux data engineers, un analytics engineer et un data analyst, tous à 80 %, ainsi qu'un data steward à 50 %.
* **Appuis ponctuels** : cloud / DevOps (20 %), bases de données (15 %), développement back-end (10 %), UX/UI (10 %), cybersécurité (5 %), juriste / DPO (10 %). La bêta mobilise fortement les équipes Dev, Infra et Base de données : leur disponibilité est le **principal risque** du projet, d'autant que O1 dépend de l'accès aux bases du MVP et des événements de suivi.
* **SI existant** : un cloud français héberge déjà le MVP, avec des services open source managés et sans transfert de données hors UE. Les outils de suivi (GitHub, GitHub Projects) sont en place ; aucun outil de BI n'existe encore, son choix relève de l'étude technique.

**Conclusion** : le projet est faisable, sous quatre conditions : l'AIPD est menée avant la mise en service de O1, les appuis sont disponibles dès janvier, les dépenses externes restent sous leur plafond, et O3 sert de variable d'ajustement.

### Gouvernance de la donnée

La gouvernance encadre les données que le projet collecte, transforme et met à disposition.

**Rôles** :

* Le **propriétaire** d'un domaine de données en fixe les définitions, la qualité attendue, les droits d'accès et les usages autorisés.
* Le **data steward** tient le glossaire métier et le catalogue, suit la qualité et instruit les demandes.
* Les **dépositaires** assurent la partie technique : stockage, sécurité, application des droits.
* Les **analystes** produisent les indicateurs et les restitutions dans le respect du glossaire.
* Le **head of data** définit le cadre de gouvernance et l'architecture.
* Le **DPO** conseille et contrôle la conformité au RGPD. Il n'est propriétaire d'aucun domaine, ce qui préserve son indépendance.

**Domaines** : chacun des sept domaines a un seul propriétaire nommé. Le détail figure en annexe.

**Règles de décision** : une matrice RACI couvre neuf activités, de la définition d'un indicateur à l'intégration d'une nouvelle source externe, avec un seul approbateur par activité (voir annexe).

**Règles d'accès** : un accès accordé est le plus restreint qui suffit (moindre privilège), attribué de préférence par groupe ou par rôle. Il est tracé. Les habilitations sont revues tous les six mois pour les données personnelles et sensibles, tous les ans pour les autres. En cas de départ, les accès sont retirés sans délai par le dépositaire.

**Après le projet** : un dossier de passation remis à la clôture transmet les référentiels (glossaire, catalogue, matrice, registres, liste des accès), et la première revue du cadre a lieu à la fin de la bêta, en même temps que la mesure finale des cibles.

## Conclusions : analyse RICE

La méthode RICE classe les livrables selon le rapport entre leur valeur et leur coût : score = portée × impact × confiance / effort. La **portée** compte les bêta-testeurs touchés sur la durée de la bêta, directement ou par les décisions qu'éclaire le livrable (3 000 au maximum). L'**impact** suit l'échelle standard, de 0,25 (minimal) à 3 (massif). La **confiance** vaut 50, 80 ou 100 %. L'**effort** est estimé en personnes-semaines : le total de chaque groupe découle de la capacité de l'équipe Data sur la durée de l'objectif, et le socle technique, qui pèse plus lourd que les livrables eux-mêmes, est imputé aux livrables qui le mettent en service (O1) ou l'étendent (O2). Le détail figure en annexe.

| Groupe | Livrable                    | Score | Rang dans le groupe |
| ------ | --------------------------- | ----- | ------------------- |
| O1     | Usages                      | 533   | 1                   |
| O1     | Engagement                  | 500   | 2                   |
| O1     | Accueil des contenus maison | 500   | 2                   |
| O1     | Concrétisation              | 455   | 4                   |
| O2     | Top 50 des tendances        | 600   | 1                   |
| O2     | Reprise des recettes        | 400   | 2                   |
| O2     | Caractère sain              | 185   | 3                   |
| O3     | Bilans de campagne          | 75    | 1                   |
| O3     | Caractère local             | 31    | 2                   |

Les groupes restent ceux validés par le responsable éditorial, car ils suivent les dépendances. Les livrables de O2 ont pour prérequis la réalisation du socle commun et de certains livrables de O1. Le RICE ordonne ainsi les livrables **à l'intérieur de chaque groupe**.

* **O1** : malgré le poids du socle, ses livrables obtiennent des scores élevés, portés par un impact fort et une confiance élevée. Les usages passent en premier, la concrétisation, la plus coûteuse, en dernier.
* **O2** : le top 50 des tendances obtient le meilleur score global, parce qu'il réutilise les acquis de O1 pour un effort réduit. Il **ouvre O2**. Le caractère sain, le plus coûteux, ferme le groupe.
* **O3** : les scores faibles, dus à une portée, un impact et une confiance limités (aucun partenariat signé, aucune cible pour le caractère local), confirment que ce groupe est le premier sacrifié en cas de dérive.

Le besoin est établi, le projet est faisable dans les moyens alloués, et l'ordre de réalisation est confirmé : le projet peut être lancé selon les jalons prévus.

## Annexes de la note de synthèse

### Cibles métier détaillées

Définitions communes :

* un **utilisateur actif** d'une semaine s'y est connecté au moins une fois ;
* une **action engageante** est une interaction de niveau 3 ou plus, sur une échelle de cinq niveaux d'engagement :

| Niveau | Type d'engagement                       | Interactions                                                                                                                               |
| ------ | --------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| 1      | **Passif** (invisible)                  | Temps passé sur une page, parcours du catalogue d'un autre utilisateur                                                                     |
| 2      | **Réactif** (visible, sans effort)      | Smiley posé sur un contenu, abonnement à un autre utilisateur                                                                              |
| 3      | **Appropriation et partage**            | Ajout d'une recette à son espace « Inspiration », partage volontaire d'une recette à un autre utilisateur                                  |
| 4      | **Intention, conservation et création** | Ajout d'une recette à son espace « Cuisine », ajout de la recette d'un autre utilisateur à l'un de ses catalogues, création d'une variante |
| 5      | **Réalisation**                         | Réalisation déclarée d'une recette                                                                                                         |

* un compte est **régulier** lorsque, sur les 16 dernières semaines, il a validé au moins autant de semaines qu'il en a manquées ; un nouvel inscrit le devient après 4 semaines consécutives d'utilisation ;
* le **top 50 des tendances** classe les recettes selon leur popularité sur 4 semaines glissantes, calculée à partir des interactions pondérées par niveau d'engagement.

Toutes les cibles sont à atteindre d'ici la fin de la phase bêta (mi-mai 2027).

| Question métier              | Cible                                                                                                                                                                                                                                                                                                                                                                                | Calcul                | Objectif du projet |
| ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------- | ------------------ |
| Engagement de la communauté  | 30 % des utilisateurs actifs de la semaine ont au moins une action engageante dans cette même semaine                                                                                                                                                                                                                                                                                | hebdomadaire          | O1                 |
| Accueil des contenus maison  | Une recette maison suscite, en médiane, 2 fois plus d'actions engageantes qu'une recette communautaire comparable (publiée la même semaine, avec au moins une action engageante), sur les 4 semaines qui suivent sa publication                                                                                                                                                      | hebdomadaire          | O1                 |
| Régularité d'usage           | 60 % des comptes non supprimés, inscrits depuis au moins 4 semaines, sont réguliers ; 60 % des inscrits pendant la bêta suivent le parcours d'initiation jusqu'au bout (toutes les étapes en ligne à la fin de la bêta)                                                                                                                                                              | hebdomadaire          | O1                 |
| Aboutissement des recherches | Au plus 5 % de recherches sans résultat ; 50 % des recherches avec résultats sont abouties, c'est-à-dire suivies d'une action engageante dans la même visite                                                                                                                                                                                                                         | mensuel               | O1                 |
| Tendances                    | Parmi les contenus maison du mois : 25 % partagent le type de plat ou l'ingrédient principal d'une recette du top 50 au moment de leur publication ; 25 % anticipent les tendances (leur type de plat ou leur ingrédient principal entre dans le top 50 dans les 1 à 4 semaines qui suivent) ; 50 % n'utilisent que des ingrédients végétaux de saison, selon un calendrier national | mensuel               | O2                 |
| Caractère sain               | 100 % des recettes du top 50 ont une évaluation vérifiée par un nutritionniste dans la semaine de leur entrée ; l'écart absolu médian entre les notes des nutritionnistes et celles du calcul automatique est inférieur à 10 points sur 100, soit un demi-niveau affiché                                                                                                             | hebdomadaire, mensuel | O2                 |
| Recettes sponsorisées        | 100 % des affichages d'une recette de restaurateur ont lieu auprès d'utilisateurs dont la ville est dans le rayon ciblé ; au plus 10 % de recettes sponsorisées parmi les recettes affichées aux utilisateurs qui n'ont pas désactivé la publicité ; une recette sponsorisée qui correspond à la recherche figure parmi les 10 premiers résultats dans 10 % des cas                  | mensuel               | O3                 |
| Caractère local              | Aucune cible chiffrée : part des actions engageantes portant sur une recette locale pour l'utilisateur qui agit, pour éclairer la stratégie après la bêta                                                                                                                                                                                                                            | mensuel               | O3                 |

### Socle technique

Le socle technique désigne l'ensemble des traitements de données partagés par tous les livrables du projet. Il ne produit aucune restitution par lui-même : il fournit aux restitutions des données fiables et à jour. Il est mis en service avec O1, puis réutilisé et complété par O2 et O3.

* **Collecte** : extraction régulière des données de la plateforme (activité des bêta-testeurs, comptes, catalogues, recettes et leurs métadonnées), de la sélection des recettes de la plateforme actuelle (O2) et des sources externes (tables nutritionnelles, référentiels, calendrier des fêtes).
* **Stockage** : conservation de l'historique depuis le début de la bêta, dans la limite de 13 mois pour les données d'activité rattachées à un compte.
* **Transformation** : nettoyage, rapprochement des sources entre elles et calcul des indicateurs selon les définitions du glossaire métier.
* **Contrôles de qualité** : vérifications automatiques à chaque chargement (par exemple complétude, cohérence, doublons), avec signalement des anomalies.
* **Mise à disposition** : accès des restitutions et de leurs exploitants aux données préparées, selon leurs habilitations.

Les choix d'outils et d'architecture qui le réalisent relèvent de l'étude technique.

### Domaines de données et propriétaires

| Domaine                | Données                                                                                                                                                      | Propriétaire                   |
| ---------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------ |
| Recettes et contenus   | Recettes, versions et liens entre recettes, médias, classifications (saisonnalité, type de plat), référentiels des saisons et des productions par territoire | Responsable éditorial          |
| Caractère sain         | Échelle, scores et évaluations, données nutritionnelles des marques, usage de Ciqual et d'Open Food Facts                                                    | Nutritionniste référent        |
| Comptes utilisateurs   | Pseudo, identifiants de connexion, ville, date d'inscription, consentements, préférences alimentaires, statut de donateur                                    | Directeur des opérations (COO) |
| Communauté et activité | Engagement, régularité d'usage, recherches, avis de l'intelligence collective, récompenses, animations, calendrier des fêtes et événements                   | Community manager référent     |
| Modération             | Décisions de modération, signalements, historique, demandes juridiques                                                                                       | Modérateur référent            |
| Partenariats           | Contrats, campagnes, affichages des recettes sponsorisées, clics de redirection, référentiel des communes                                                    | Chargé de partenariats         |
| Données techniques     | Journaux techniques, métadonnées de traitement                                                                                                               | Head of data                   |

### Matrice RACI de la gouvernance

R : réalise ; A : approuve (un seul par activité) ; C : consulté ; I : informé.

* Les **dépositaires** sont les data engineers, l'administrateur de bases de données et l'équipe Infra & cloud : ils assurent le stockage, la sécurité, les sauvegardes et l'application des droits.
* Les **analystes** sont l'analytics engineer et le data analyst : ils transforment les données en indicateurs et en restitutions (modèles analytiques, tableaux de bord, bilans), dans le respect des définitions du glossaire et des règles de gouvernance.

| Activité                                                                                     | Propriétaire du domaine | Data steward  | Dépositaire      | Analyste | Head of data | DPO                       |
| -------------------------------------------------------------------------------------------- | ----------------------- | ------------- | ---------------- | -------- | ------------ | ------------------------- |
| 1. Définir un terme ou un indicateur du glossaire métier                                     | A                       | R             | C                | C        | I            | —                         |
| 2. Fixer une règle de qualité des données                                                    | A                       | R             | C                | C        | I            | —                         |
| 3. Accorder un accès à des données                                                           | A                       | R (instruit)  | R (applique)     | —        | —            | C si données personnelles |
| 4. Mettre en œuvre un nouveau traitement de données personnelles                             | A                       | R (documente) | R (met en œuvre) | C        | C            | C                         |
| 5. Mettre à disposition une restitution                                                      | A                       | C             | C                | R        | I            | C si données personnelles |
| 6. Modifier un modèle de données                                                             | C                       | C             | R                | C        | A            | C si données personnelles |
| 7. Intégrer une nouvelle source externe                                                      | A                       | R (documente) | R (intègre)      | C        | C            | C si données personnelles |
| 8. Fixer une durée de conservation et sa procédure de suppression (données non personnelles) | A                       | R (documente) | R (applique)     | C        | C            | —                         |
| 9. Classer la sensibilité d'une donnée                                                       | A                       | R             | I                | I        | —            | C                         |

### Analyse RICE détaillée

Effort en personnes-semaines (p-s). Capacité de l'équipe Data : environ 4,5 équivalents temps plein, soit 36 p-s pour O1 (8 semaines) et 27 p-s pour O2 (6 semaines). O3, hors budget prévisionnel, tient dans la marge des deux dernières semaines. Le socle technique représente 31 p-s : sa mise en service (24 p-s) est répartie à parts égales sur les quatre livrables de O1, et ses extensions (7 p-s) sur les livrables de O2 selon ce que chacun ajoute (un flux de publication pour le top 50, une nouvelle source pour la reprise et pour le caractère sain).

| Groupe | Livrable                    | Portée | Justification de la portée                                       | Impact | Confiance | Justification de la confiance                                        | Effort (p-s), dont socle | Score |
| ------ | --------------------------- | ------ | ---------------------------------------------------------------- | ------ | --------- | -------------------------------------------------------------------- | ------------------------ | ----- |
| O1     | Usages                      | 3 000  | Tous les inscrits (régularité, parcours d'initiation)            | 2      | 80 %      | Le parcours est construit progressivement, son effet reste incertain | 9, dont 6                | 533   |
| O1     | Engagement                  | 2 000  | Utilisateurs actifs touchés par les animations                   | 2      | 100 %     | Irritant fort, mesure bien définie                                   | 8, dont 6                | 500   |
| O1     | Accueil des contenus maison | 2 000  | Utilisateurs exposés aux contenus maison                         | 2      | 100 %     | Il conditionne la ligne éditoriale                                   | 8, dont 6                | 500   |
| O1     | Concrétisation              | 2 500  | Utilisateurs qui font des recherches                             | 2      | 100 %     | Rien n'est mesuré aujourd'hui, la mesure est bien définie            | 11, dont 6               | 455   |
| O2     | Top 50 des tendances        | 3 000  | Affiché à tous                                                   | 1      | 80 %      | Les poids et les fenêtres ne sont pas encore éprouvés                | 4, dont 1                | 600   |
| O2     | Reprise des recettes        | 2 500  | Utilisateurs qui font des recherches (catalogue plus riche)      | 2      | 80 %      | Le taux de rejet au contrôle qualité est inconnu                     | 10, dont 3               | 400   |
| O2     | Caractère sain              | 3 000  | Score affiché sur chaque recette                                 | 1      | 80 %      | L'échelle est nouvelle et sa pondération reste à affiner             | 13, dont 3               | 185   |
| O3     | Bilans de campagne          | 1 500  | Utilisateurs avec la publicité activée, plus quelques annonceurs | 0,5    | 50 %      | Ce sont des intentions : aucun partenariat signé, pas d'offre        | 5                        | 75    |
| O3     | Caractère local             | 500    | Effet différé : les décisions viendront après la bêta            | 0,25   | 50 %      | Aucune réflexion préalable, aucune cible                             | 2                        | 31    |
