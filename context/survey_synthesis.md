# Synthèse de l'enquête

Synthèse des entretiens menés auprès des producteurs et des exploitants de données de la nouvelle plateforme Humiam (étape 4 du plan d'enquête, voir [introduction.md](../deliverables/bloc1/evaluation1/introduction.md#plan-denquête)). Elle alimente la note de synthèse de l'évaluation E2.

## Déroulé de l'enquête

* **Période** : novembre 2026.
* **Séances** : les 12 séances prévues se sont tenues :
  * 7 entretiens producteurs (voir [data_producers.md](data_producers.md)) ;
  * 5 entretiens exploitants, chacun mené après l'entretien producteur du même rôle (voir [data_consumers.md](data_consumers.md)).
* **Validation** : la synthèse a été validée par le responsable éditorial·e début décembre 2026. À cette occasion, il ou elle a arbitré les paramètres que les entretiens n'avaient pas permis de trancher (voir [Paramètres arbitrés](#paramètres-arbitrés)).

## Constats par question métier

### Définition commune

* **Utilisateur actif** : utilisateur qui a validé la semaine considérée, c'est-à-dire qui s'est connecté au moins une fois (voir [Régularité d'usage](data_need.md#régularité-dusage)).

### Interactivité

*Portée par les community managers (voir [Interactivité](data_need.md#interactivité)).*

* **Pratique actuelle** : l'interactivité est difficile à apprécier. Les community managers s'appuient sur les commentaires, les compteurs globaux de pages vues fournis par l'hébergeur et le nombre de pages créées.
* **Irritant** : impossible de savoir ce que font les utilisateurs lorsqu'ils consultent une recette.
* **Attentes** :
  * distinguer les consultations simples des appropriations, des intentions et des réalisations (niveaux d'engagement) ;
  * restitution **hebdomadaire**, à l'échelle de la **communauté entière** ;
  * **centralisation** (part des recettes de l'utilisateur et des recettes des autres dans ses catalogues, origine des recettes personnelles) : suivi souhaité pour comprendre les usages, **sans objectif chiffré**.
* **Cible** : d'ici la **fin de la phase bêta**, **30 % des utilisateurs actifs** de la semaine ont au moins un engagement de **niveau 3 ou plus** dans cette même semaine.

### Tendances

*Portée par le responsable éditorial·e, épaulé·e des community managers (voir [Tendances](data_need.md#tendances)).*

* **Pratique actuelle** : sur la plateforme actuelle, les tendances sont repérées principalement à partir des compteurs globaux de pages vues.
* **Irritant** : rien ne permet de distinguer la saisonnalité propre aux ingrédients d'une recette. Or c'est une demande croissante des utilisateurs qui se mettent au fait maison : trouver des recettes à base de produits de saison.
* **Attentes** :
  * connaître chaque **semaine** les recettes les plus tendance, et suivre leur **évolution dans le temps** ;
  * repérer les recettes **en progression**, pour anticiper les tendances à venir et permettre aux chefs cuisiniers de préparer des recettes susceptibles de plaire.
* **Cibles**, calculées **chaque mois** sur les contenus maison publiés dans le mois, à atteindre d'ici la **fin de la phase bêta** :
  * **25 % des contenus maison** correspondent aux tendances en cours : ils partagent le **type de plat** ou l'**ingrédient principal** d'une recette du **top 50** des tendances au moment de leur publication ;
  * **25 % des contenus maison** anticipent les tendances à venir : ils sont choisis parmi les recettes repérées en progression, mais l'objectif est évalué **a posteriori**, sur les contenus maison **effectivement devenus tendance** par la suite : leur **type de plat** ou leur **ingrédient principal** entre dans le **top 50** des tendances dans les **1 à 4 semaines** qui suivent la semaine de publication. La part d'un mois n'est donc connue que 4 semaines après sa fin ;
  * **50 % des contenus maison** utilisent des produits de saison : tous leurs **ingrédients végétaux** sont de saison au moment de la publication, selon un calendrier **national** (France). L'ouverture à l'Europe demandera un référentiel par pays.
* Les deux premières cibles portent sur des contenus distincts ; la troisième peut les recouper.
* La cible sur les produits de saison suppose un **référentiel des produits de saison** (source externe, voir [external_actors.md](external_actors.md#fournisseurs-de-données)).

### Caractère sain

*Portée par les nutritionnistes (voir [Caractère sain](data_need.md#caractère-sain)).*

* **Expérience antérieure** : les nutritionnistes, recrutés pour la nouvelle plateforme, évaluaient les recettes **à la main** : correspondance de chaque ingrédient avec un aliment de la table **Ciqual** dans un tableur, conversion des quantités en grammes, calcul des apports par portion, puis jugement d'expert. Pour les produits transformés, ils s'appuyaient sur **Open Food Facts** ou sur les étiquettes.
* **Préparation depuis leur arrivée** : principes de l'échelle Humiam posés sans être figés, première **table de correspondance** entre les ingrédients courants et les codes Ciqual, méthode testée sur un échantillon de recettes maison.
* **Irritants** :
  * **temps** : une évaluation manuelle prend de l'ordre de 20 à 30 minutes par recette, ce qui ne permet pas de suivre le volume des recettes communautaires ;
  * **saisie des ingrédients** : noms libres et ambigus, quantités vagues ou absentes, unités hétérogènes ;
  * **sources externes** : Open Food Facts, alimenté de façon participative, a des fiches parfois incomplètes ou erronées ; Ciqual ne couvre pas tous les produits du commerce.
* **Attentes** :
  * les recettes tendance ont **systématiquement** une évaluation du caractère sain vérifiée par un nutritionniste ;
  * connaître chaque **semaine** la **note médiane** du caractère sain des recettes du **top 50**, et son évolution d'une semaine à l'autre.
* **Cibles**, à atteindre d'ici la **fin de la phase bêta** :
  * **100 % des recettes du top 50** ont une évaluation vérifiée par un nutritionniste, réalisée **dans la semaine** de leur entrée dans le top 50 ;
  * l'**écart absolu médian** entre les notes des nutritionnistes et celles du calcul automatique, calculé **chaque mois** sur les recettes évaluées des deux façons, est inférieur à **10 points** sur 100, soit un demi-niveau affiché (voir [Échelle du caractère sain](#échelle-du-caractère-sain)).

### Caractère local

*Portée par le responsable éditorial·e, avec les community managers pour l'intelligence collective (voir [Caractère local](data_need.md#caractère-local)).*

* **Pratique actuelle** : seul le savoir-faire des chefs cuisiniers permet de dire si une recette est locale. Aucun suivi, aucune donnée enregistrée.
* **Irritant** : le caractère local des recettes n'a jamais fait l'objet d'une réflexion.
* **Attentes** :
  * commencer à mesurer, **chaque mois**, la part des **actions engageantes** (niveau 3 ou plus) qui portent sur une recette **locale pour l'utilisateur qui agit**, c'est-à-dire pour sa région. On compte des actions, pas des recettes : une même recette peut être locale pour un utilisateur et ne pas l'être pour un autre ;
  * ces données agrégées éclaireront les décisions sur l'évolution de la plateforme après la phase bêta, par exemple proposer des contenus maison adaptés à la région de l'utilisateur.
* **Cible** : **aucune cible chiffrée**. L'objectif est d'accumuler des données agrégées pour éclairer la stratégie future.

### Accueil des contenus maison

*Portée par le responsable éditorial·e (voir [Accueil des contenus maison](data_need.md#accueil-des-contenus-maison)).*

* **Pratique actuelle** : l'accueil est apprécié à partir des compteurs globaux de pages vues et des commentaires laissés sur la recette.
* **Irritants** : le compteur de pages vues n'est pas fiable, et le traitement des commentaires textuels prend beaucoup de temps.
* **Attentes** :
  * un **tableau de bord hebdomadaire** qui compare, pour chaque contenu maison, le nombre d'**actions engageantes** (niveau 3 ou plus) reçues lors des semaines **+1, +2, +3 et +4** après sa semaine de publication, à celui des autres recettes ;
  * ces données alimentent l'ajustement de la ligne éditoriale dans le temps : choix des recettes, type et format des informations augmentées, etc.
* **Cible** : d'ici la **fin de la phase bêta**, une recette maison suscite, **en médiane**, **2 fois plus** d'actions engageantes qu'une recette communautaire **comparable** :
  * actions comptées sur les **4 semaines** qui suivent la semaine de publication, pour les deux populations ;
  * recettes communautaires comparables : publiées **la même semaine** et ayant reçu **au moins une** action engageante. Sans ce filtre, la médiane des recettes communautaires serait proche de 0, la plupart d'entre elles ne recevant aucune action engageante.

### Régularité d'usage

*Portée par les community managers (voir [Régularité d'usage](data_need.md#régularité-dusage)).*

* **Pratique actuelle** : aucun suivi à l'échelle de l'utilisateur. Les community managers n'ont qu'une vision globale du nombre d'adresses IP qui accèdent au site, fournie par l'hébergeur.
* **Irritants** : impossible d'identifier des profils d'utilisateurs pour répondre à leurs besoins ; des décisions prises sans anticiper l'expérience utilisateur.
* **Attentes** : un **tableau de bord des usages** qui présente :
  * les mesures de régularité **agrégées** sur l'ensemble des utilisateurs, à plusieurs granularités (**semaine**, **mois**, **année**), avec l'indication des **fêtes et événements** pour croiser facilement leur évolution ;
  * des **métriques individuelles** par utilisateur : statut du compte (régulier ou occasionnel), avancement dans le parcours d'initiation progressif.

  Ces données servent à juger l'effet des animations, l'attribution des récompenses et la pertinence du parcours d'initiation.
* **Cibles**, à atteindre d'ici la **fin de la phase bêta** :
  * **60 % des comptes** sont réguliers. La cible est élevée, car la participation à la bêta traduit une appétence des bêta-testeurs pour les solutions numériques d'aide à la cuisine. Sont comptés les comptes **non supprimés**, inscrits depuis **au moins 4 semaines** : le panel est **ouvert**, et un compte inscrit tardivement ne peut pas encore être régulier ;
  * **60 % des inscrits** pendant la phase bêta suivent le parcours d'initiation progressif **jusqu'au bout**, c'est-à-dire toutes les étapes en ligne à la fin de la bêta. Le parcours est construit progressivement sous forme de **mini-tutoriels** : chaque bêta-testeur est invité à suivre une nouvelle étape dès sa mise en ligne, s'il a validé la précédente.
* **Objectif d'analyse**, sans cible chiffrée : identifier les fêtes et événements qui s'accompagnent d'une hausse du nombre de semaines validées dans la communauté.

### Concrétisation

*Portée par le responsable éditorial·e et les community managers (voir [Concrétisation](data_need.md#concrétisation)).*

* **Pratique actuelle** : les recherches ne sont pas enregistrées, aucune mesure ne porte donc sur les recherches sans résultat. Seules les recherches de test des salariés de Humiam révèlent parfois un manque de contenu.
* **Irritants** : impossible de connaître l'intention des utilisateurs lorsqu'ils font une recherche, ni de savoir s'ils trouvent ce qu'ils cherchent.
* **Attentes** :
  * des mesures fondées sur les recherches réelles des utilisateurs, réparties entre les trois catégories (**aboutie**, **sans suite**, **sans résultat**), en **nombre** et en **pourcentage**, avec leur **évolution dans le temps** ;
  * pour les recherches sans résultat, la **liste des recherches précises** qui n'ont retourné aucune recette. Elle est **détachée des comptes**, **filtrée** pour ne garder que les recherches en lien avec la cuisine, et **classée** selon le nombre d'utilisations de chaque expression ;
  * pour les recherches abouties, la répartition par **niveau d'engagement** atteint ;
  * une vue de l'utilisation des outils de l'espace « Cuisine » : consultation de la recette, assistant pas à pas, déclaration de réalisation ;
  * restitution **hebdomadaire**.
* **Cibles**, calculées sur une fenêtre **mensuelle**, à atteindre d'ici la **fin de la phase bêta** :
  * les recherches **sans résultat** n'excèdent pas **5 %** des recherches. Cette cible dépend de la taille du catalogue de recettes pendant la bêta, de la tolérance du moteur de recherche (fautes de frappe, synonymes) et de la reprise éventuelle des recettes de la plateforme actuelle (voir [Opportunités, contraintes et points de tension](#opportunités-contraintes-et-points-de-tension)) ;
  * **50 %** des recherches **ayant retourné des résultats** sont **abouties**. Les deux cibles restent ainsi indépendantes : la première mesure la couverture du contenu, la seconde la pertinence des résultats.

### Recettes sponsorisées : visibilité, ciblage géographique, engagement

*Portées par le chargé·e de partenariats, second commanditaire (voir [Second commanditaire](data_need.md#second-commanditaire)). L'entretien recueille des intentions plutôt que des pratiques.*

* **Projet en cours** : le chargé·e de partenariats en est au stade de la **prospection**. Il ou elle recueille les attentes des représentants de marque et des restaurateurs, par des sondages et des rendez-vous. Il n'existe encore **ni grille tarifaire, ni modèle de contrat**.
* **Recettes sponsorisées pendant la bêta** : des recettes sponsorisées pourront être testées pendant la phase bêta, **gratuitement** et **sans contrat**, avec les représentants de marque et les restaurateurs qui auront contribué de façon significative à l'étude de marché.
* **Questions des restaurateurs** :
  * comment mesurer l'effet de la publicité sur les réservations de table ?
  * quelle assurance que les utilisateurs qui voient le contenu sont susceptibles de venir au restaurant, parce qu'ils habitent à proximité ?
  * quelle réflexion est menée sur les touristes, plus susceptibles d'aller au restaurant ?
  * combien de personnes de cette catégorie verront le contenu ?
  * à quel tarif, et sur quelle base (nombre d'affichages, abonnement sur une période donnée) ?
  * faudra-t-il fournir une recette complète et reproductible, ou une recette qui incite à venir la goûter sur place ?
* **Questions des représentants de marque** :
  * comment évaluer l'effet du contenu sur les ventes ? Quels outils de contrôle permettront de juger de la pertinence de la publicité ?
  * combien de personnes verront le contenu ?
  * comment le contenu sera-t-il mis en avant sur la plateforme ?
* **Attentes** : les deux catégories d'annonceurs veulent un **bilan de campagne périodique**, sans attendre la fin de la campagne. Une fréquence **mensuelle** leur conviendrait.
* **Mesure de l'effet** : l'effet des recettes sponsorisées est mesuré uniquement à partir des **clics de redirection** vers le site de l'annonceur ou son moyen de réservation.
* **Touristes** : la question n'avait pas été envisagée. Elle demande une réflexion plus approfondie et n'est retenue que pour les évolutions futures de la nouvelle plateforme ; elle n'entre dans aucune cible.
* **Affichage** : les résultats de recherche sont affichés **10 par 10**, avec **au plus une** recette sponsorisée par page.
* **Cibles**, calculées sur une fenêtre **mensuelle** pour les recettes sponsorisées testées pendant la bêta, à atteindre d'ici la **fin de la phase bêta** :
  * **restaurateurs** : **100 %** des affichages d'une recette de restaurateur ont lieu auprès d'utilisateurs dont la ville se trouve dans le rayon ciblé. C'est une règle de diffusion, appliquée par construction ; l'indicateur sert de contrôle et répond à la question des restaurateurs sur la proximité des utilisateurs touchés ;
  * **plafond**, pour les deux catégories : **au plus 10 %** des recettes affichées aux utilisateurs qui n'ont pas désactivé la publicité sont sponsorisées. C'est une garantie de non-intrusion, cohérente avec le modèle publicitaire (voir [business_model.md](business_model.md#publicité-payante)) ;
  * **couverture**, pour les deux catégories : lorsqu'une recette sponsorisée correspond à la recherche, elle apparaît dans **10 %** des cas parmi les **10 premiers** résultats, c'est-à-dire sur la première page.

## Paramètres arbitrés

Paramètres laissés ouverts dans [data_need.md](data_need.md#paramètres-laissés-ouverts), arbitrés par le responsable éditorial·e lors de la validation de la synthèse.

### Reprise des recettes de la plateforme actuelle

* **Périmètre** : une **sélection** des recettes communautaires de la plateforme actuelle est **reprise** dans la nouvelle plateforme.
* **Sélection** : elle est faite par l'**équipe métier**, qui choisit les recettes à reprendre (précision du 23 décembre 2026).
* **Conditions juridiques** : les CGU de la plateforme actuelle autorisent cette reprise ; elle ne soulève pas de difficulté juridique.
* **Rattachement aux auteurs** : les recettes reprises sont **anonymisées** ; leurs auteurs ne peuvent pas les revendiquer. Les **photos ne sont pas reprises**, et le texte repris ne doit pas permettre d'identifier l'auteur.
* **Qualité** : chaque recette passe par un **contrôle qualité automatique**, réalisé par l'équipe technique. Les recettes qui ne le passent pas sont **rejetées**.

### Poids des niveaux d'engagement

* Les poids servent à calculer la **popularité** d'une recette (voir [Tendances](data_need.md#tendances)). Ils suivent une progression **exponentielle**, sans le niveau passif :

| Niveau | Type d'engagement | Poids |
|---|---|---|
| 1 | Passif | 0 |
| 2 | Réactif | 1 |
| 3 | Appropriation et partage | 2 |
| 4 | Intention, conservation et création | 4 |
| 5 | Réalisation | 8 |

* Le niveau passif est exclu, car c'est le signal le moins fiable, et son suivi exige un consentement : les utilisateurs qui le refusent fausseraient le classement.
* La réalisation déclarée n'est qu'une borne basse des réalisations réelles. Le niveau 5 tient donc aussi compte de l'usage des outils de l'espace « Cuisine », qui reçoivent une part du poids maximal :

| Signal de réalisation | Part du poids maximal | Poids |
|---|---|---|
| Consultation de la recette depuis l'espace « Cuisine » | 12,5 % | 1 |
| Ouverture de l'assistant pas à pas | 25 % | 2 |
| Assistant pas à pas suivi sur au moins 80 % de ses étapes | 75 % | 6 |
| Déclaration de réalisation | 100 % | 8 |

* Pour un même utilisateur et une même recette, chaque signal **remplace** le précédent : seul le plus fort est retenu, sans cumul.

### Fenêtre de temps des tendances

* **Top 50 des tendances** : classement des recettes selon leur popularité sur **4 semaines glissantes**. Cette fenêtre stabilise le classement publié chaque semaine.
* **Recettes en progression** : recettes **hors du top 50** sur 4 semaines, mais qui y entreraient si leur popularité était calculée sur **7 jours glissants**. La comparaison des deux classements fait ressortir les recettes qui décollent.

### Arbitrage entre calcul automatique et intelligence collective

* **Granularité de la saison** : la saisonnalité d'une recette s'exprime en **mois de l'année**.
* **Validation d'un avis de la communauté** : au moins **5 avis**, dont au moins **deux tiers concordants**. Pour la saisonnalité, la règle s'applique **mois par mois** : un mois est retenu si au moins deux tiers des avis le retiennent.
* **Saisonnalité** : en cas de désaccord, l'avis **validé de la communauté prime** sur le calcul automatique. Les recettes concernées par un écart sont **consignées pour analyse**.
* **Type de plat** : **pas de calcul automatique**. Le type de plat repose d'abord sur le classement de l'**auteur**, puis sur celui de la **communauté**, qui le remplace une fois validé. Une piste envisageable pour un calcul automatique ultérieur : l'analyse du texte des recettes par le NLP engineer.
* **Rôle du responsable éditorial·e** : il ou elle analyse les écarts consignés et peut **corriger** une classification manifestement erronée. C'est un garde-fou contre les avis farfelus ou malveillants.

### Échelle du caractère sain

* **Principe** : un **score interne de 0 à 100**, affiché à l'utilisateur en **5 niveaux** de 20 points chacun. Le calcul et la mesure des écarts se font sur le score fin ; l'utilisateur voit une échelle simple.
* **Composition du score**, fondée sur des références publiques :

| Bloc | Critère | Points | Référence | Attribution |
|---|---|---|---|---|
| **Nutrition** (60) | Énergie par portion | 8 | Nutri-Score, données Ciqual | Maximum si l'apport reste modéré, puis dégressif |
| | Sucres | 8 | Idem | Idem |
| | Graisses saturées | 7 | Idem | Idem |
| | Sel | 7 | Idem | Idem |
| | Fibres | 10 | Idem | Croissant avec la teneur |
| | Protéines | 8 | Idem | Croissant avec la teneur |
| | Fruits, légumes, légumineuses, fruits à coque | 12 | Idem | Croissant avec leur part dans la recette |
| **Critères Humiam** (40) | Degré de transformation des ingrédients | 15 | Classification NOVA, en partie fournie par Open Food Facts | Maximum sans aucun produit ultra-transformé |
| | Part de végétal | 13 | Programme national nutrition santé (PNNS) | Croissant avec la part de végétal |
| | Mode de cuisson | 12 | Expertise des nutritionnistes | Maximum pour le cru ou la vapeur, minimum pour la friture |

* Le bloc **Nutrition** équilibre 30 points pour les éléments à limiter et 30 points pour les éléments à favoriser, comme le Nutri-Score. Il se calcule automatiquement à partir de Ciqual et d'Open Food Facts.
* Le bloc **Humiam** fait davantage appel à l'expertise des nutritionnistes : c'est là que se concentrent les écarts attendus entre le calcul automatique et leur évaluation. Le degré de transformation y pèse le plus, car c'est le critère qui distingue le mieux une cuisine maison d'une cuisine industrielle.
* Le score d'une recette est **fixe dans le temps**. La saisonnalité et le caractère local n'y entrent pas : ils sont suivis séparément, et les plats de saison sont mis en avant par d'autres moyens.

### Données nutritionnelles des marques

* **Score affiché** : le score Humiam d'une recette de marque est **calculé comme pour toute recette**, à partir de ses ingrédients. Les données publiées par la marque sont affichées à part, avec la mention « déclarées par la marque ». Humiam garde ainsi la maîtrise de son échelle, et une marque ne peut pas influencer sa note.
* **Contrôle** : chaque recette de marque est **vérifiée par un nutritionniste avant publication**.
* **Écart confirmé** : après échange, la marque est invitée à corriger ses données. Les deux valeurs, celle de la marque et celle de Humiam, restent affichées.

### Intelligence collective pour le caractère local

* **Reporté** : aucune contribution de la communauté au caractère local pendant la phase bêta. Le caractère local repose uniquement sur le référentiel externe des productions par territoire.
* **Responsable** : le responsable éditorial·e, qui fixera les modalités à la **fin de la phase bêta**, à partir des premières mesures.

## Priorités exprimées

Classement d'ensemble des livrables data, retenu lors de la validation de la synthèse. Il sert de base à l'analyse RICE de la note de synthèse ; l'effort sera estimé avec les équipes techniques.

| # | Livrable | Exploitants | Visible des utilisateurs | Priorité |
|---|---|---|---|---|
| 1 | Tableau de bord de l'engagement (Interactivité, centralisation) | Community managers | Non | **Indispensable pour la bêta** |
| 5 | Tableau de bord de l'accueil des contenus maison | Responsable éditorial·e | Non | **Indispensable pour la bêta** |
| 6 | Tableau de bord des usages (régularité, parcours d'initiation) | Community managers | Non | **Indispensable pour la bêta** |
| 7 | Tableau de bord de la concrétisation (recherches, espace « Cuisine ») | Responsable éditorial·e, community managers | Non | **Indispensable pour la bêta** |
| 2 | Top 50 des tendances et recettes en progression | Responsable éditorial·e, community managers | Oui (top 50) | Intermédiaire |
| 3 | Score du caractère sain et son suivi | Nutritionnistes | Oui (score affiché) | Intermédiaire |
| 9 | Reprise des recettes de la plateforme actuelle | Tous, indirectement | Oui (catalogue) | Intermédiaire |
| 8 | Bilans de campagne des recettes sponsorisées | Chargé·e de partenariats, annonceurs | Non | Peut attendre |
| 4 | Suivi du caractère local | Responsable éditorial·e | Non | Peut attendre |

* Les livrables **intermédiaires** sont livrés **pendant** la phase bêta, après les indispensables : les cibles des Tendances, du Caractère sain et de la Concrétisation sont à atteindre d'ici sa fin.
* Le socle technique (collecte des données internes et des sources externes, stockage, transformation, contrôles de qualité, mise à disposition ; alignement du 23 décembre 2026 sur la note de synthèse) et la gouvernance (glossaire, registre des traitements, habilitations) ne sont pas priorisés : ce sont des prérequis, dont le coût entre dans l'effort des livrables qui en dépendent.

### Éléments pour l'analyse RICE

* **Portée** : nombre de bêta-testeurs touchés sur la durée de la bêta, directement ou par les décisions qu'éclaire le livrable (3 000 au maximum en fin de bêta).
* **Impact** : échelle RICE standard, 3 (massif), 2 (fort), 1 (moyen), 0,5 (faible), 0,25 (minimal).
* **Confiance** : 100 %, 80 % ou 50 %.

| # | Livrable | Portée | Justification de la portée | Impact | Confiance | Justification de la confiance |
|---|---|---|---|---|---|---|
| 1 | Engagement | 2 000 | Utilisateurs actifs touchés par les animations | 2 | 100 % | Irritant fort, mesure bien définie |
| 5 | Accueil des contenus maison | 2 000 | Utilisateurs exposés aux contenus maison | 2 | 100 % | Il conditionne la ligne éditoriale |
| 6 | Usages | 3 000 | Tous les inscrits (régularité, parcours d'initiation) | 2 | 80 % | Le parcours est construit progressivement, son effet reste incertain |
| 7 | Concrétisation | 2 500 | Utilisateurs qui font des recherches | 2 | 100 % | Rien n'est mesuré aujourd'hui, la mesure est bien définie |
| 2 | Top 50 des tendances | 3 000 | Affiché à tous | 1 | 80 % | Les poids et les fenêtres ne sont pas encore éprouvés |
| 3 | Caractère sain | 3 000 | Score affiché sur chaque recette | 1 | 80 % | L'échelle est nouvelle et sa pondération reste à affiner |
| 9 | Reprise des recettes | 2 500 | Utilisateurs qui font des recherches (catalogue plus riche) | 2 | 80 % | Le taux de rejet au contrôle qualité est inconnu |
| 8 | Bilans de campagne | 1 500 | Utilisateurs avec la publicité activée, plus quelques annonceurs | 0,5 | 50 % | Ce sont des intentions : aucun partenariat signé, pas d'offre |
| 4 | Caractère local | 500 | Effet différé : les décisions viendront après la bêta | 0,25 | 50 % | Aucune réflexion préalable, aucune cible |

* L'**effort** est estimé en personnes-semaines (p-s) lors de la rédaction de la note de synthèse (décision du 23 décembre 2026).
  * **Total par groupe** : il découle de la capacité de l'équipe Data (environ 4,5 équivalents temps plein) et de la durée de chaque objectif. O1 : 8 semaines, soit 36 p-s ; O2 : 6 semaines, soit 27 p-s.
  * **Socle technique** : 31 p-s. Sa mise en service (24 p-s) est imputée à parts égales aux quatre livrables de O1 ; ses extensions (7 p-s) sont imputées aux livrables de O2 selon ce que chacun ajoute : un flux de publication vers la plateforme pour le top 50, une nouvelle source pour la reprise (plateforme actuelle) et pour le caractère sain (Ciqual, Open Food Facts, NOVA). Le socle pèse ainsi deux fois plus que les livrables de O1 eux-mêmes (répartition revue le 23 décembre 2026, sans changer l'effort total des livrables).
  * **Répartition** : estimation relative au jugé, sans décomposition en tâches.

| # | Livrable | Part du socle | Effort propre | Effort |
|---|---|---|---|---|
| 1 | Engagement | 6 | 2 | 8 |
| 5 | Accueil des contenus maison | 6 | 2 | 8 |
| 6 | Usages | 6 | 3 | 9 |
| 7 | Concrétisation | 6 | 5 | 11 |
| 2 | Top 50 des tendances | 1 | 3 | 4 |
| 3 | Caractère sain | 3 | 10 | 13 |
| 9 | Reprise des recettes | 3 | 7 | 10 |
| 8 | Bilans de campagne | — | 5 | 5 |
| 4 | Caractère local | — | 2 | 2 |

* **Effort de O3** : sans total imposé, car O3 sort du budget prévisionnel ; il tient dans la marge des deux dernières semaines (environ 9 p-s, partagées avec le bilan de clôture).

* **Impact de la reprise des recettes** : porté de 1 à 2 le 23 décembre 2026.
* **Lecture du RICE** (décision du 23 décembre 2026) : les groupes de priorité restent ceux validés par le responsable éditorial, car ils suivent les dépendances (le socle et les interactions pondérées de O1 sont des prérequis). Le RICE ordonne les livrables **à l'intérieur de chaque groupe**. Le top 50 des tendances obtient le meilleur score global (600), parce qu'il réutilise O1 : il **ouvre O2**.

## Thèmes transverses

### Fraîcheur des données

* Les restitutions attendues sont **hebdomadaires** ou **mensuelles** ; la vérification des nutritionnistes se fait dans la semaine.
* Les community managers aimeraient constater l'effet des animations **jour après jour**, sans que ce soit nécessaire. L'étude technique pourra le traiter comme une option, par exemple un indicateur quotidien léger sur le tableau de bord de l'engagement. Aucun besoin de temps réel n'a été exprimé.

### Volumes

* **Contenus maison** : chaque chef cuisinier publie **une recette par jour ouvré**, soit environ **80 recettes maison par mois** pour les 4 chefs.
* **Médias** :
  * recettes maison : **une photo par recette** ; une **mini-vidéo** facultative peut montrer certaines étapes. Seuls les chefs cuisiniers produisent des vidéos ;
  * recettes communautaires : une photo **facultative**, qui doit respecter des règles de publication facilitant le respect du RGPD : le **plat uniquement**, sans élément permettant d'identifier une personne.

### Qualité des données

* **Saisie des ingrédients** : la saisie est **structurée** (ingrédient choisi dans une liste, quantité, unité). Un utilisateur peut demander l'ajout d'un ingrédient absent de la liste ; son existence est validée par un chef cuisinier. Les **produits industriels** sont choisis dans **Open Food Facts**, par leur nom ou leur code-barres ; le **texte libre** ne sert qu'en dernier recours, et l'ingrédient concerné n'entre alors pas dans le calcul automatique du caractère sain.

### RGPD

*Positions du juriste / DPO, consulté pendant l'enquête (voir [rgpd_watchlist.md](rgpd_watchlist.md)).*

* **Engagement passif** : il n'est **pas collecté** pendant la phase bêta. Aucune restitution ne l'exige, et il est exclu du calcul de la popularité.
* **Durée de conservation des données d'activité** rattachées à un compte : **13 mois**, ce qui permet de comparer une année complète ; elles sont ensuite agrégées ou anonymisées.
* **Analyse d'impact (AIPD)** : à réaliser **dès maintenant**, avant l'exploitation des données de la bêta, en raison du suivi d'activité et des inférences possibles (fêtes célébrées, régimes). C'est une action planifiée de l'avant-projet.
* **Métriques individuelles** (statut du compte, avancement dans le parcours d'initiation) : leur accès est réservé aux **community managers**, et il est tracé. Les bêta-testeurs en sont informés à l'inscription.
* **Activité collectée par le MVP avant la définition des finalités** : elle est réexaminée au regard des finalités désormais définies ; ce qui ne sert à aucune restitution fait l'objet d'une **suppression planifiée à la fin de la phase bêta**.

### Accessibilité

* **Exploitants** : aucun besoin d'adaptation n'a été exprimé lors de la prise de rendez-vous. Les restitutions sont conçues accessibles par défaut.
* **Restitutions** : elles respectent les exigences usuelles du RGAA pour des tableaux de bord : contrastes suffisants, information jamais portée par la couleur seule, tableau de données associé à chaque graphique, navigation au clavier. Les bilans de campagne remis aux annonceurs suivent un format accessible.
* **Utilisateurs finaux** : l'assistant pas à pas, qui énonce les étapes à voix haute, est déjà un atout pour les personnes malvoyantes. La communauté demande le **sous-titrage des mini-vidéos**.

### Éco-conception

* Aucune attente particulière n'a été exprimée par les métiers. Le sujet est porté par l'équipe technique, dans l'étude technique.

### Invention de recettes

*Portée par les community managers, au nom de la communauté.*

* **Pratique actuelle** : le MVP ne permet que la dérivation simple, c'est-à-dire créer une variante à partir d'une seule recette.
* **Attente de la communauté** : pouvoir **inventer facilement de nouvelles recettes** à partir de celles déjà présentes dans ses catalogues, explorer des variantes et faciliter ses recherches. Les utilisateurs veulent à la fois retrouver les recettes qu'ils aiment et tenter des variations légères. La **fusion** de recettes et la **composition** (sous-recettes) y répondent.
* Ce n'est pas une restitution de données : le besoin porte sur le modèle des recettes de la plateforme (liens de dérivation, de composition et de ressemblance), décrit dans [recipe_model.md](recipe_model.md). Il n'entre donc pas dans le classement des [livrables data](#priorités-exprimées).

## Opportunités, contraintes et points de tension

### Opportunités

* La demande de recettes à base de produits de saison progresse chez les utilisateurs qui se mettent au fait maison.
* Le panel de bêta-testeurs est appétent pour les solutions numériques d'aide à la cuisine.
* La saisie structurée des ingrédients rend possibles les calculs automatiques (caractère sain, saisonnalité).
* Des données publiques de référence sont disponibles : Ciqual, Open Food Facts, classification NOVA, recommandations du PNNS.
* Les liens entre recettes (variantes, sous-recettes, ressemblances) multiplient les combinaisons possibles : une source riche pour inventer et pour étudier les influences entre recettes (voir [Invention de recettes](#invention-de-recettes)).

### Contraintes

* **Aucune valeur de référence** : la plateforme actuelle ne mesure presque rien. Les cibles sont fixées sans point de départ mesuré.
* **Biais du panel** : les bêta-testeurs sont plus motivés que le grand public. Les cibles d'engagement et de régularité pourraient ne pas tenir après l'ouverture de la plateforme.
* **Croissance du panel** (de 500 à 3 000 bêta-testeurs) : en début de bêta, les indicateurs portent sur peu d'utilisateurs, ce qui rend le top 50 instable et les comparaisons dans le temps délicates.
* **Recherches sans résultat** : la cible de 5 % dépend de la taille du catalogue, de la tolérance du moteur de recherche et de la reprise des recettes de la plateforme actuelle, qui n'est livrée qu'en position intermédiaire.
* **Bilans de campagne** : classés « peut attendre », ils ne seront livrés qu'en cours de bêta. Les cibles des recettes sponsorisées ne seront mesurées qu'à partir de leur livraison.

### Points de tension

* **Community managers et juriste / DPO** : les métriques individuelles, voulues par les premiers, se heurtaient au principe de minimisation. Arbitrage : un accès réservé aux community managers et tracé.
* **Chargé·e de partenariats et community managers** : la visibilité attendue par les annonceurs s'opposait à la non-intrusion attendue par la communauté. Arbitrage : un plafond de 10 % de recettes sponsorisées et une couverture minimale garantie.
* **Calcul automatique et intelligence collective** sur la saisonnalité. Arbitrage : l'avis validé de la communauté prime, et le responsable éditorial·e analyse les écarts et corrige les classifications manifestement erronées.
