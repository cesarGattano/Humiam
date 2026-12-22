# Besoin data

## Organisation du projet

* Les axes décrits ci-dessous forment un **projet global**.
* Chaque axe peut être traité comme un **module séparé**, pour répondre aux différentes évaluations de la certification.

## Contexte

### Plateforme actuelle

* Humiam exploite déjà une **plateforme actuelle** de recettes :
  * collection de **recettes communautaires**, publiées par les internautes inscrits ;
  * recettes consultables et trouvables par **recherche par mot-clé** uniquement ;
  * aucune organisation possible des recettes par l'internaute (ni catalogue, ni espace personnel) ;
  * aucun suivi des consultations par internaute, aucune personnalisation pour un abonné : seuls des **compteurs globaux de pages vues**, fournis par l'hébergeur, sont disponibles ;
  * l'ensemble est devenu difficile à utiliser et **irritant** pour les internautes ;
  * la publicité en particulier est devenue trop intrusive dans l'expérience.

### Nouvelle plateforme

* Le projet consiste à **créer une nouvelle plateforme**, indépendante de l'actuelle, de façon modulaire.
* La nouvelle plateforme s'accompagne de **deux orientations stratégiques nouvelles** :
  * **alimentation saine** : sur la plateforme actuelle, aucun objectif explicite ne visait à promouvoir des recettes saines ; les chefs cuisiniers le faisaient de façon implicite, dans leur pratique. Avec la nouvelle plateforme, l'entreprise fait de ce thème, en progression dans le monde de la cuisine, un axe explicite ;
  * **publicité par recettes sponsorisées** : nouvelle activité commerciale que l'entreprise souhaite explorer, auprès des restaurateurs comme des représentants de marque (voir [business_model.md](business_model.md)).
* Ces orientations justifient des **recrutements** : les deux nutritionnistes et le chargé·e de partenariats (voir [internal_roles.md](internal_roles.md)).
* Les deux plateformes sont indépendantes : **aucun compte n'est repris** de la plateforme actuelle.
* Les données disponibles au départ pour la nouvelle plateforme sont :
  * les **recettes communautaires de la plateforme actuelle**, dont la reprise reste à trancher (voir [Paramètres laissés ouverts](#paramètres-laissés-ouverts)) ;
  * des **données libres** ou des **données extraites de sites web** (voir [external_actors.md](external_actors.md)).
* Dans le cadre de la certification, des **données artificielles** peuvent être générées pour alimenter les bases de données.
* Périmètre géographique : **France** au lancement, ouverture à l'**Europe** ensuite, puis à l'**international**.
* Objectifs principaux de la plateforme :
    1. faciliter le quotidien des personnes en cuisine en leur permettant de gérer des catalogues de recettes et de facilement retrouver une recette pour préparer un repas.
    2. commencer à constituer une communauté d'utilisateurs autour du besoin de préparer à manger tous les jours et leur permettre d'interagir via des partages de recettes et des smileys en réaction aux recettes.

### MVP

* Une **version MVP** de la nouvelle plateforme est mise à disposition d'un **panel de bêta-testeurs**, qui alimente ses premières données par une pratique régulière. La **phase bêta dure 6 mois** ; le panel reste **ouvert** aux inscriptions pendant toute sa durée. Il compte environ **500 bêta-testeurs au lancement** et vise environ **3 000 en fin de bêta**. Une fois validée par la **direction**, elle **remplace** la plateforme actuelle, qui est **fermée à moyen terme**.
* Le MVP comprend déjà :
  * les **recettes des bêta-testeurs**, qui commencent à publier leurs propres recettes ;
  * les premiers **contenus maison**, que l'équipe métier commence à produire ;
  * les **catalogues** et les espaces personnels « **Inspiration** » et « **Cuisine** » (voir [Espaces personnels](#espaces-personnels)) ;
  * la **recherche** par mot-clé, par ingrédients et par temps disponible ;
  * les **réactions par smileys**, l'**abonnement** à un autre utilisateur et le **partage** de recettes ;
  * l'**assistant pas à pas** (voir [Besoin premier](#besoin-premier)) ;
  * une **première version de l'intelligence collective**, qui permet d'étiqueter la **saisonnalité** et le **type de plat** des recettes (voir [Tendances](#tendances)).
* L'**activité** des bêta-testeurs est **collectée** (connexions, recherches, interactions), mais pas encore exploitée : aucun indicateur ni aucune restitution n'est disponible pour l'équipe métier. C'est l'objet du projet data.
* Ne sont pas encore en place :
  * le **système de récompenses** ;
  * les **animations** de la communauté, qui n'existent pas non plus sur la plateforme actuelle ;
  * le **parcours d'initiation** des nouveaux inscrits, construit progressivement pendant la phase bêta sous forme de mini-tutoriels ;
  * l'**affichage du caractère sain**, dont l'échelle reste à définir par les nutritionnistes ;
  * les **recettes sponsorisées** : aucun partenariat n'est encore signé (voir [data_producers.md](data_producers.md)) ;
  * la **fusion** de recettes (une variante à plusieurs parents) et la **composition** (sous-recettes) : le MVP ne permet que la dérivation simple (voir [recipe_model.md](recipe_model.md#placement-dans-le-narratif)).

## Besoin premier

Permettre aux utilisateurs de gérer leurs catalogues de recettes et de se faciliter le quotidien en cuisine.

Exemple d'usage :

* Centraliser toutes les recettes utilisées au quotidien, quelle que soit leur origine : site internet, livre de cuisine, création personnelle.
* Les retrouver facilement.
* Lancer un assistant sur son téléphone qui énonce les étapes l'une après l'autre, au rythme de leur réalisation.

### Espaces personnels

En plus de ses catalogues, chaque utilisateur dispose de deux espaces distincts :

* **Inspiration** : les recettes qui lui donnent envie, sans intention précise de les réaliser.
* **Cuisine** : les recettes qu'il a l'intention de réaliser. La plateforme lui demande ensuite s'il les a réalisées ; s'il répond oui, il peut qualifier le résultat avec un smiley (le même système de smileys que pour les réactions, classés par humeur), ajouter la recette à un catalogue, etc.

## Commanditaire

* **Sponsor** : la **direction** finance le projet et arbitre ses orientations.
* **Expression du besoin** : le **responsable éditorial·e**, épaulé·e des **community managers**.
* La grande majorité des données sont publiées par les utilisateurs. Sur la nouvelle plateforme, les premières données sont produites par le **panel de bêta-testeurs**.
* L'équipe métier fournit des recettes de haute qualité suivant un fil conducteur qui évoluera au fil des saisons. Elle promeut une alimentation saine et de saison, favorisant les produits locaux.
* La communauté n'est pas commanditaire : elle est **bénéficiaire** du projet. Le commanditaire porte sa voix au sein de l'organisation.

### Questions métier et mesures

#### Interactivité

* **Question** : quel est le taux d'interactivité de la communauté ? Les utilisateurs centralisent-ils leurs propres recettes ou vont-ils plutôt chercher celles des autres ?
* **Mesures envisagées** : les interactions sont hiérarchisées en niveaux d'engagement croissants.

| Niveau | Type d'engagement                       | Interactions                                                                                                                                |
| ------ | --------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| 1      | **Passif** (invisible)                  | Temps passé sur une page, parcours du catalogue d'un autre utilisateur                                                                      |
| 2      | **Réactif** (visible, sans effort)      | Smiley posé sur un contenu, abonnement à un autre utilisateur                                                                               |
| 3      | **Appropriation et partage**            | Ajout d'une recette à son espace « Inspiration », partage volontaire d'une recette à un autre utilisateur (notification privée par exemple) |
| 4      | **Intention, conservation et création** | Ajout d'une recette à son espace « Cuisine », ajout de la recette d'un autre utilisateur à l'un de ses catalogues, création d'une variante  |
| 5      | **Réalisation**                         | Réalisation déclarée d'une recette                                                                                                          |

* Pour savoir si les utilisateurs centralisent leurs propres recettes ou vont chercher celles des autres : part des recettes de l'utilisateur et part des recettes des autres dans ses catalogues.
* Pour ses propres recettes, distinction selon leur **origine** : création personnelle, import depuis un site, saisie depuis un livre.
* L'origine (site ou livre source) est conservée : elle permet de répondre à des demandes juridiques, par exemple supprimer tous les contenus issus d'un site ou d'un livre au titre du droit d'auteur.

#### Tendances

* **Question** : quelles recettes sont en vogue à un instant t ? Suivent-elles une saisonnalité (ingrédients de saison, street food…) ?
* **Mesures envisagées** :
  * popularité d'une recette : interactions reçues sur une fenêtre de temps, pondérées selon leur niveau d'engagement (voir [Interactivité](#interactivité)) ;
  * les poids des niveaux sont différents les uns des autres ; leurs valeurs et la fenêtre de temps restent à définir ;
  * saisonnalité et type de plat (street food, plat de fête…) des recettes, renseignés de deux façons :
    * **calcul automatique** pour la saisonnalité uniquement, à partir de la saison des ingrédients ; le type de plat est classé par l'auteur de la recette ;
    * **intelligence collective** : l'équipe métier dispose d'un outil décisionnel qui met la communauté à contribution ; chaque utilisateur peut estimer la saisonnalité d'un plat, et l'information n'est validée qu'à partir de plusieurs avis convergents ;
  * règles d'arbitrage entre calcul automatique et avis de la communauté : à définir.

#### Caractère sain

* **Question** : les plats tendance du moment sont-ils sains ? Comment évolue dans le temps le caractère sain des recettes qui suscitent de l'engagement ?
* **Principe** : le caractère sain de chaque recette est évalué par un **calcul automatique** et par l'**expertise des nutritionnistes** de l'équipe métier. Il est affiché à l'utilisateur à chaque consultation d'une recette.
* **Mesures envisagées** :
  * caractère sain des recettes tendance (voir [Tendances](#tendances)) ;
  * évolution dans le temps du caractère sain des recettes, pondérée par l'engagement qu'elles suscitent (voir [Interactivité](#interactivité)) ;
  * échelle d'évaluation : **échelle propre à Humiam**, à définir par les nutritionnistes de l'équipe métier.

#### Caractère local

* **Question** : les recettes engageantes privilégient-elles les produits locaux ?
* **Principe** : le caractère local d'une recette ne dépend pas de la recette seule, mais du lien entre ses ingrédients et le lieu de l'utilisateur. Il ne se définit pas par une distance, mais à l'échelle minimale d'une **région**, voire d'un **pays ou d'un État** pour les grands pays.
* **Mesures envisagées** :
  * croisement de la ville de l'utilisateur avec les productions de sa région, à partir d'un référentiel externe des productions par territoire ;
  * contribution possible de l'intelligence collective, selon des modalités à définir.

#### Accueil des contenus maison

* **Question** : les recettes de l'équipe métier sont-elles bien accueillies ?
* **Mesures envisagées** :
  * la création de contenu interne est une création **alternative** à la création naturelle de la communauté ; son existence se justifie par sa **reprise par la communauté** ;
  * l'accueil est évalué par rapport à un **objectif fixé à l'avance** par l'équipe métier ;
  * l'objectif porte sur l'engagement suscité par les recettes maison (voir [Interactivité](#interactivité)), au service de la promotion de recettes saines, de saison et à base de produits locaux.

#### Régularité d'usage

* **Question** : les utilisateurs utilisent-ils la plateforme régulièrement ou occasionnellement ? Un usage occasionnel traduit-il un besoin particulier (repas de fête…) ?
* **Mesures envisagées** :
  * unité de mesure : la **semaine**, car la planification des repas d'un foyer se fait généralement à cette échelle ;
  * une semaine est **validée** si l'utilisateur se connecte au moins une fois ;
  * la régularité s'apprécie au fil des semaines : le cas idéal est une validation chaque semaine sans interruption ;
  * la régularité est évaluée sur une **fenêtre glissante des 16 dernières semaines** : un compte est considéré comme **occasionnel** lorsque le nombre de semaines manquées y dépasse le nombre de semaines validées ;
  * les semaines antérieures à l'inscription ne comptent pas comme manquées ;
  * un **nouvel inscrit** est occasionnel par défaut ; il devient régulier après **4 semaines consécutives** d'utilisation. Cette règle ne s'applique qu'une fois : ensuite, seule la fenêtre glissante compte ;
  * durant cette période, un **parcours d'initiation progressif** à la plateforme peut inciter les nouveaux inscrits à devenir réguliers ;
  * pour relier un usage occasionnel à un besoin particulier, l'équipe métier croise :
    * la **temporalité** de l'usage avec un **calendrier des fêtes et événements** (source externe) ;
    * le **type de plats** recherchés (voir la classification prévue dans [Tendances](#tendances)).

#### Concrétisation

* **Question** : les recherches aboutissent-elles ? Les utilisateurs ajoutent-ils la recette à un catalogue, à leur espace « Inspiration » ou « Cuisine », la réalisent-ils ?
* **Mesures envisagées** :
  * aboutissement des recherches, défini à partir des niveaux d'engagement (voir [Interactivité](#interactivité)) :
    * une **visite** est une période d'utilisation continue de la plateforme (session) ;
    * **recherche aboutie** : suivie, dans la même visite, d'une action de niveau 3 ou plus sur l'une des recettes trouvées ;
    * **recherche sans suite** : des résultats sont consultés, mais aucune action n'est réalisée ;
    * **recherche sans résultat** : aucune recette ne correspond ; ce signal révèle à l'équipe éditoriale les manques du contenu disponible ;
  * ajout d'une recette à un catalogue, à l'espace « Inspiration » ou à l'espace « Cuisine » ;
  * réalisation déclarée depuis l'espace « Cuisine » : mesure déclarative, qui ne donne qu'une borne basse du nombre de recettes réellement réalisées ;
  * signal complémentaire possible : lancement de l'assistant pas à pas.

## Second commanditaire

* **Chargé·e de partenariats**, pour tout ce qui concerne la visibilité des contenus des restaurateurs et des représentants de marque.

### Questions métier du chargé·e de partenariats

#### Visibilité générale

* **Question** : une recette sponsorisée est-elle présente dans les recherches des utilisateurs qui n'ont pas désactivé la publicité ?
* **Principe** : une recette sponsorisée n'apparaît que si elle correspond à la recherche de l'utilisateur. La publicité doit répondre à ses attentes, jamais être intrusive. Elle est clairement identifiée comme sponsorisée.
* **Mesures envisagées** :
  * nombre d'affichages de la recette sponsorisée parmi les résultats de recherche pertinents ;
  * position de la recette dans ces résultats.

#### Ciblage géographique (restaurateurs)

* **Question** : les recettes sponsorisées sont-elles diffusées auprès d'utilisateurs géographiquement susceptibles de venir au restaurant ?
* **Principe** : le restaurateur définit lui-même le rayon autour de son restaurant qu'il souhaite cibler. Un utilisateur est dans la zone si sa ville s'y trouve.
* **Mesures envisagées** :
  * part des affichages de la recette sponsorisée auprès d'utilisateurs situés dans la zone ciblée ;
  * clics de redirection vers le site du restaurant ou son moyen de réservation ;
  * le calcul suppose un référentiel des communes avec leurs coordonnées géographiques (source externe).

#### Engagement (représentants de marque)

* **Question** : les recettes sponsorisées déclenchent-elles de l'engagement chez les utilisateurs ?
* **Mesures envisagées** :
  * engagement suscité par les recettes sponsorisées, selon les niveaux d'engagement (voir [Interactivité](#interactivité)) ;
  * clics de redirection vers le site de la marque ;
  * évalué par rapport à un **objectif convenu avec la marque** au moment de la vente de l'offre.

## Axes envisagés

### Recettes en graphe

* Une recette peut être transformée : ajout ou remplacement d'un ingrédient, changement du mode de cuisson, etc.
* Les recettes peuvent être vues comme un arbre généalogique.
* Chaque recette s'accompagne de ses métadonnées et de ses médias (photos, vidéos).
* Décisions détaillées (liens, versions, suppression, stockage) : voir [recipe_model.md](recipe_model.md).

### Comptes utilisateurs

* Minimisation des données personnelles pour respecter le RGPD

Exemple de minimisation :

* pseudos plutôt que prénom, nom
* Localisation géographique limitée à la **ville** : bon compromis entre une donnée vague et son utilité pour le ciblage géographique des restaurateurs (voir [Ciblage géographique](#ciblage-géographique-restaurateurs)) et pour l'évaluation du caractère local (voir [Caractère local](#caractère-local))

### Activité et réactions

* Collecte, stockage et transformation des données d'activité du réseau social.
* Les utilisateurs ne communiquent pas par texte mais par smileys.
* Les smileys sont personnalisables à l'infini avec des éléments du monde de la cuisine (fraise, pomme de terre, assiette…), tout en restant classables par type d'humeur.

### Données nutritionnelles

* Elles servent à évaluer le caractère sain des recettes (voir [Caractère sain](#caractère-sain)).
* Elles proviennent de données ouvertes (Ciqual, Open Food Facts…) ; les nutritionnistes définissent l'échelle du caractère sain et apportent leur expertise.
* Les représentants de marque publient aussi les données nutritionnelles de leurs recettes, par transparence envers la communauté.
* Mode de gestion détaillé non défini : dépend des données disponibles en open data.

## Paramètres laissés ouverts

Paramètres volontairement non fixés à ce stade, qui pourront être précisés lors des entretiens :

* reprise des recettes communautaires de la plateforme actuelle dans la nouvelle (périmètre, conditions juridiques, rattachement aux auteurs, qualité des données) ;
* poids de chaque niveau d'engagement ;
* fenêtre de temps des tendances ;
* règles d'arbitrage entre calcul automatique et intelligence collective pour la saisonnalité ;
* échelle du caractère sain, à définir par les nutritionnistes ;
* articulation entre les données nutritionnelles publiées par les marques et l'évaluation de Humiam (calcul automatique et nutritionnistes) ;
* modalités de l'intelligence collective pour le caractère local.

Ces paramètres ont été arbitrés à l'issue de l'enquête, sauf le dernier, reporté à la fin de la phase bêta (voir [survey_synthesis.md](survey_synthesis.md#paramètres-arbitrés)).

## Hors périmètre

* Données de fonctionnement interne de l'entreprise (RH, temps de travail, management…).

## Points de vigilance

* Les données personnelles évoquées sont recensées dans [rgpd_watchlist.md](rgpd_watchlist.md).
