# Exploitants de données

Rôles internes qui exploitent, ou seront amenés à exploiter, les données de la nouvelle plateforme Humiam, au stade MVP à l'heure actuelle. Un exploitant s'appuie sur les données pour **prendre une décision ou mener une action** : c'est cette décision qui justifie la donnée et fixe ses exigences (forme de restitution, granularité, fraîcheur, fiabilité).

La plateforme actuelle ne mesure ni les consultations ni l'usage (voir [data_need.md](data_need.md#contexte)) : aujourd'hui, les exploitants décident surtout **sans données mesurées**, à partir de leur expérience, des retours qu'ils reçoivent et de constats ponctuels. La plupart sont donc des exploitants **à venir** : les entretiens recueillent les décisions qu'ils prennent déjà, la manière dont ils s'y prennent faute de données, et ce dont ils auront besoin.

**Critère de sélection** : un rôle est interrogé comme exploitant s'il **porte une question métier** du besoin (voir [data_need.md](data_need.md)) et **prend des décisions** à partir de ses réponses. Les rôles qui construisent, transforment ou restituent la donnée sans en tirer de décision métier, ou qui consomment les exigences issues de l'enquête plutôt que les données, sont hors périmètre.

Ce document sert de base à la grille d'entretien des exploitants de données (évaluation E1).

## Synthèse

| Rôle                     | Équipe           | Effectif | Lien avec l'exploitation                       | Données exploitées                                                                                  | Décisions éclairées                                                                  | Questions métier concernées (voir [data_need.md](data_need.md))                                  |
| ------------------------ | ---------------- | -------- | ---------------------------------------------- | --------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| Responsable éditorial·e  | Métier           | 1        | Direct (commanditaire)                         | Accueil des contenus maison au regard des objectifs, tendances, recherches sans résultat           | Ligne éditoriale, calendrier, objectifs, validation des classifications              | Accueil des contenus maison, Tendances, Caractère sain, Caractère local, Concrétisation          |
| Nutritionniste           | Métier           | 2        | Direct                                         | Caractère sain des recettes tendance et engageantes, données nutritionnelles externes et des marques | Évolution de l'échelle, contrôle des marques        | Caractère sain, Tendances, Interactivité                                                         |
| Modérateur·rice          | Métier           | 3        | Direct                                         | Signalements, origine des recettes, historique des décisions                                        | Décisions de modération, suppressions au titre du droit d'auteur                     | Interactivité (origine des recettes)                                                             |
| Community manager        | Métier           | 2        | Porte-parole de la communauté, et direct       | Engagement, régularité d'usage, centralisation des recettes, tendances, retours des bêta-testeurs  | Orientation des contenus maison avec les chefs, animations, récompenses, parcours d'initiation, sollicitation de l'intelligence collective | Interactivité, Régularité d'usage, Concrétisation, Tendances, Accueil des contenus maison, Caractère local               |
| Chargé·e de partenariats | Support          | 1        | Second commanditaire, porte-parole des annonceurs | Affichages, positions, ciblage, clics et engagement des recettes sponsorisées                    | Bilans de campagne, renouvellement, construction de l'offre                          | Visibilité générale, Ciblage géographique, Engagement                                            |

## Modalités des entretiens

* Les entretiens sont menés **par rôle**, en groupe : par exemple, les modérateurs sont interrogés ensemble plutôt que séparément.
  * Avantages : approche plus efficace, et l'entretien planifié peut se tenir même si l'un des membres a un contretemps.
* Chaque entretien porte sur :
  * l'**existant** : les décisions prises aujourd'hui sur la plateforme actuelle, et la façon dont elles sont prises en l'absence de données mesurées. Pour les rôles recrutés pour la nouvelle plateforme, il est adapté :
    * nutritionnistes : leur **expérience antérieure** et le travail de préparation mené depuis leur arrivée ;
    * chargé·e de partenariats : uniquement le **projet en cours** (documents déjà produits, échanges avec des prospects), aucune expérience antérieure n'étant supposée ;
  * les **irritants et points bloquants** rencontrés ;
  * les **attentes** vis-à-vis de la nouvelle plateforme.
* Tous les rôles exploitants sont aussi producteurs de données : ils sont donc aussi interrogés avec la grille des producteurs (voir [data_producers.md](data_producers.md)), lors d'un **entretien séparé** :
  * une séance commune durerait plus de 3 h, et chaque grille a son propre angle : la production d'un côté, l'usage des données pour décider de l'autre ;
  * l'entretien producteur est mené **en premier** ; l'entretien exploitant s'appuie sur son compte rendu, pour ne pas reposer les questions déjà traitées.
* À l'issue des entretiens, la **synthèse** de l'ensemble est soumise au responsable éditorial pour validation.

## Responsable éditorial·e

Le responsable éditorial s'appuie sur les données pour piloter la production de contenus de l'équipe métier :

* suivi de l'**accueil des contenus maison** au regard des objectifs fixés à l'avance (voir [Accueil des contenus maison](data_need.md#accueil-des-contenus-maison)) ;
* suivi des **tendances**, de leur saisonnalité, de leur caractère sain et local, pour ajuster la ligne éditoriale et le calendrier ;
* repérage des **recherches sans résultat**, qui révèlent les manques du contenu disponible (voir [Concrétisation](data_need.md#concrétisation)) ;
* validation des classifications (saisonnalité, type de plat) : analyse des écarts entre le calcul automatique et l'avis de la communauté, et correction des classifications manifestement erronées (voir [survey_synthesis.md](survey_synthesis.md#arbitrage-entre-calcul-automatique-et-intelligence-collective)).

C'est un profil mixte : il est aussi producteur des données de cadrage et commanditaire du projet.

Modalités propres à ce rôle :

* **entretien individuel** : sa vision du besoin est déjà recueillie en tant que commanditaire (voir [data_need.md](data_need.md#commanditaire)). L'entretien porte donc sur la façon dont il prend aujourd'hui ses décisions éditoriales et sur les restitutions dont il aura besoin ;
* **absence des entretiens des autres rôles** : il encadre l'équipe métier, et sa présence pourrait influencer les réponses ;
* **validation de la synthèse** de tous les entretiens, une fois ceux-ci terminés, et **arbitrage** des [paramètres laissés ouverts](data_need.md#paramètres-laissés-ouverts) que les entretiens n'ont pas permis de trancher.

## Nutritionniste

Le nutritionniste exploite les données relatives au caractère sain des recettes :

* caractère sain des **recettes tendance** et évolution dans le temps du caractère sain des recettes qui suscitent de l'engagement (voir [Caractère sain](data_need.md#caractère-sain)) ;
* écarts entre le calcul automatique et son expertise, pour faire évoluer l'**échelle** ;
* données nutritionnelles publiées par les représentants de marque, qu'il **contrôle**.

Il exploite aussi des données externes (Ciqual, Open Food Facts), qu'il choisit et interprète.

Les deux nutritionnistes ont été **recrutés pour la nouvelle plateforme**, qui fait de l'alimentation saine un axe explicite : ils n'ont pas d'expérience de la plateforme actuelle.

## Modérateur·rice

Le modérateur garantit la qualité et la légalité des contenus publiés. Il exploite les données pour décider :

* **signalements** reçus : contenu visé, motif, émetteur, récurrence ;
* **origine** des recettes (création personnelle, site, livre), pour répondre aux demandes juridiques, par exemple la suppression de tous les contenus issus d'un site ou d'un livre au titre du droit d'auteur (voir [Interactivité](data_need.md#interactivité)) ;
* **historique** des décisions sur un contenu ou un compte, pour assurer la cohérence des décisions et repérer les récidives.

## Community manager

Le community manager est le **porte-parole** de la communauté, bénéficiaire du projet (voir [data_need.md](data_need.md#commanditaire)) : il relaie la façon dont les internautes perçoivent les données qui leur sont restituées (tendances, caractère sain, recommandations).

Sur la plateforme actuelle, il analyse d'un point de vue métier les **choix et le comportement des internautes**, et s'en sert pour orienter, avec les chefs cuisiniers, la création des **contenus maison**.

Sur la nouvelle plateforme, son rôle s'étend à la **fidélisation** des utilisateurs à un usage régulier, par des animations et un système de récompense, qui n'existent pas encore (voir [data_need.md](data_need.md#mvp)). Il exploite aussi directement les données pour cela :

* **engagement** et **régularité d'usage** des utilisateurs, pour cibler les animations et attribuer les récompenses ;
* **centralisation** des recettes : part des recettes personnelles et des recettes des autres dans les catalogues des utilisateurs, pour comprendre comment ils s'approprient la plateforme et adapter ses actions en conséquence (voir [Interactivité](data_need.md#interactivité)) ;
* suivi des nouveaux inscrits, pour faire évoluer le **parcours d'initiation** ;
* **tendances**, pour construire le plan d'animation ;
* **retours des bêta-testeurs**, qu'il synthétise pour le pilotage produit ;
* avis de la communauté recueillis par l'**intelligence collective** : saisonnalité et type de plat dès le MVP, caractère local selon des modalités à définir.

C'est un profil mixte : il épaule le responsable éditorial dans l'expression du besoin (voir [data_need.md](data_need.md#commanditaire)), et il est aussi producteur de données.

## Chargé·e de partenariats

Second commanditaire du projet (voir [data_need.md](data_need.md#second-commanditaire)), il est le **porte-parole** des restaurateurs et des représentants de marque, exploitants externes des bilans de campagne. Il raisonne dans le cadre des contrats établis avec eux.

Il exploite les données pour :

* produire les **bilans de campagne** : affichages et position des recettes sponsorisées, part des affichages dans la zone ciblée, clics de redirection, engagement au regard de l'objectif convenu avec la marque ;
* préparer le **renouvellement** des campagnes ;
* construire l'**offre** et sa tarification, à partir des résultats observés.

Le chargé·e de partenariats a été **recruté pour la nouvelle plateforme** : la publicité par recettes sponsorisées est une nouvelle activité, et aucun partenariat n'existe encore. Le modèle publicitaire de Humiam (contextuel, non intrusif, désactivable) n'étant pas standard, aucune expérience antérieure n'est supposée : l'entretien porte uniquement sur le **projet en cours**, à travers :

* les documents déjà produits : projet d'offre, grille tarifaire, modèle de contrat, liste de prospects ;
* les échanges avec des prospects, restaurateurs ou marques, dont il relaie les attentes ;
* le déroulé d'une campagne fictive, de la signature au bilan, en distinguant ce qui est décidé, en cours ou encore ouvert.

Ce témoignage recueille des **intentions** plutôt que des pratiques : un second entretien est à prévoir après la signature des premiers partenariats.

Seul·e dans son rôle, le chargé·e de partenariats est interrogé·e en **entretien individuel**.

## Parties prenantes consultées

* **Juriste / DPO** : il n'exploite pas les données pour décider, mais il est consulté sur les limites de leur exploitation : finalité, minimisation, profilage, données restituées aux annonceurs, habilitations d'accès aux données individuelles (voir [rgpd_watchlist.md](rgpd_watchlist.md)).

## Exploitants externes représentés

Les exploitants extérieurs à Humiam ne sont pas interrogés directement : leur voix est portée par un rôle interne.

* **Communauté** : elle exploite les données qui lui sont restituées (tendances, caractère sain, recommandations) ; portée par les community managers.
* **Restaurateurs et représentants de marque** : ils exploitent les bilans de campagne ; portés par le chargé·e de partenariats.

## Hors périmètre

* **Direction** : sponsor du projet (voir [data_need.md](data_need.md#commanditaire)), elle gouverne l'entreprise à partir des synthèses que lui remontent les rôles de chaque équipe. Les données qu'elle exploitera indirectement sont donc déjà couvertes par ces rôles, notamment le responsable éditorial·e, les community managers et le chargé·e de partenariats. C'est aussi elle qui valide le MVP avant le remplacement de la plateforme actuelle : cette décision stratégique s'appuie sur les synthèses de ces rôles et ne relève pas du projet data. Sa disponibilité limitée plaide aussi pour ne pas la solliciter dans cet exercice.
* **Chefs cuisiniers** : ils n'analysent pas les données pour décider des recettes à préparer. Ils reçoivent les orientations du responsable éditorial·e et des community managers, définies lors de réunions de l'équipe métier. Ce sont ces deux rôles qui exploitent les données en amont. Les chefs restent interrogés en tant que producteurs (voir [data_producers.md](data_producers.md)).
* **Pilotage produit** (product manager, product owner, business analyst, UX/UI designer) : rattaché au CTO parmi les équipes techniques (voir [organization.md](organization.md#liens-hiérarchiques)), il ne porte pas de question métier. Ses membres portent la vision du produit, traduisent les besoins en fonctionnalités, les priorisent et conçoivent les parcours : ils consomment donc les **exigences issues de l'enquête** plutôt que les données de la plateforme. Ils sont sollicités lors de la priorisation des fonctionnalités et de l'étude technique.
* **Équipes techniques**, y compris les équipes data et IA : elles exploitent les données pour les transformer ou les restituer (pipelines, tableaux de bord, système de recommandation, analyse des textes et des médias). Ce sont des exploitants techniques, qui ne relèvent pas des entretiens métiers : elles sont sollicitées lors de l'étude technique.