# Grille d'entretien des exploitants de données

## Préambule du guide d'entretien

### En-tête

> À compléter avant chaque entretien

* **Rôle interrogé** :
* **Participants** :
* **Date** :
* **Enquêteur** :
* **Durée prévue** : fixée lors de la prise de rendez-vous, selon la disponibilité des personnes interrogées. La grille complète représente l'idéal, environ 1 h 30 à 2 h selon le module ; les questions sont sélectionnées en fonction de la durée retenue. Les durées indiquées pour chaque bloc sont des ordres de grandeur.

### Objectifs de l'enquête

> Cette partie est pour l'enquêteur uniquement

* Comprendre les décisions et les données sur lesquelles elles reposent chez Humiam
* Identifier les irritants et les bloquants de la plateforme actuelle, notamment les décisions prises en l'absence de données, ainsi que leurs contournements
* Comprendre l'impact de la nouvelle plateforme sur les processus de décision basés sur l'exploitation des données, à l'aune de ses enjeux stratégiques : alimentation saine désormais explicite, nouvelle activité de recettes sponsorisées, lancement d'un MVP auprès d'un panel de bêta-testeurs
* Recueillir les seuils et les objectifs sur lesquels reposent les décisions (objectif d'accueil des contenus maison, objectif d'engagement convenu avec une marque…)
* Préciser les mesures envisagées et les paramètres laissés ouverts du besoin

#### Questions auxquelles on cherche à répondre à la suite des entretiens

> Deux types d'étiquettes sont utilisés dans la grille :
> * **étiquettes de rubrique**, en italique entre parenthèses, par exemple *(Stockage)* : chaque relance porte la ou les rubriques ci-dessous auxquelles elle contribue ;
> * **étiquettes de méthode**, en gras entre crochets : **[Tronc commun]** signale un bloc posé à tous les rôles, **[Groupe]** une relance propre à l'entretien de groupe, **[Priorisation]** une relance qui alimente la priorisation des fonctionnalités (classement des attentes, gravité d'un irritant…).

**Données**
* Quelles sont les données exploitées ?

**Processus**
* Existe-t-il des processus de décision sur la base de ces données ?
* Quels traitements (calcul, croisement, agrégation…) sont appliqués à ces données avant ou après leur restitution, et par qui ?
* Quelles sont ces décisions et leurs objectifs ?
* Sur quels seuils reposent ces décisions ?

**Sources extérieures**
* Quelles sont les données entrantes dans ces processus ?

**Restitution**
* Qu'est-ce qui est restitué à l'exploitant ?
* Sous quelle forme : tableau de bord, export, rapport, alerte… ?
* Qu'est-ce qui est transmis à des tiers ?

**Caractérisation**
* Quelle granularité est nécessaire pour les processus de décision ?
* Faut-il des données agrégées ou individuelles ?

**Métadonnées**
* Quelles métadonnées accompagnent ces données pour permettre la prise de décision (date de calcul, provenance, fiabilité…) ?

**Stockage**
* Où sont stockées les données exploitées ?
* Où sont conservées les traces des décisions prises ?

**Temporalité**
* Quel délai est acceptable entre un événement et sa restitution ?
* À quelle fréquence les données sont-elles consultées ?
* À quel rythme les décisions sont-elles prises ou revues ?

**Volume**
* Combien d'indicateurs sont suivis ?
* Quelle profondeur d'historique est nécessaire pour ces indicateurs ?
* Combien de personnes suivent les indicateurs ?

**Accès**
* Y a-t-il des restrictions d'accès aux indicateurs ?

**Juridique**
* Existe-t-il des contraintes juridiques sur les données exploitées ?
* Existe-t-il des contraintes juridiques sur les données transmises à des tiers ?

**Qualité**
* Quel niveau de fiabilité suffit pour prendre une décision ?
* Que se passe-t-il si la qualité des données n'est pas suffisante ?

**Cycle de vie**
* Combien de temps une donnée reste-t-elle utile dans un cycle de décision ?

**Gouvernance**
* Qui prend la responsabilité de la définition des indicateurs utiles aux prises de décision ?

**Accessibilité**
* Les restitutions sont-elles accessibles à tous ?
* Les postes de travail sont-ils adaptés ? *(traité hors grille, individuellement, lors de la prise de rendez-vous : voir l'[introduction](introduction.md))*

**Éco-conception**
* Certains indicateurs ne sont-ils jamais consultés ?
* Certaines données sont-elles rafraîchies plus souvent que nécessaire ?


#### Thèmes à aborder durant l'enquête

Chaque entretien mêle un tronc commun avec un module spécifique au rôle interrogé :

1. **[Tronc commun]** Rôle et responsabilités
2. **[Tronc commun]** Récit d'un cas concret par action ou décision
3. Module spécifique au rôle :
   * Responsable éditorial·e
   * Community manager
   * Modérateur·rice
   * Nutritionniste
   * Chargé·e de partenariats
4. **[Tronc commun]** Irritants et bloquants de l'existant
5. **[Tronc commun]** Attentes vis-à-vis de la nouvelle plateforme

## Corps du guide d'entretien

### Introduction de l'entretien

> C'est ici que démarre l'échange avec les enquêtés
>
> *Durée indicative : 5 min*

* Se présenter
* Poser une question pour briser la glace
* Expliquer l'enjeu de cet entretien
* Indiquer la durée et le déroulé de l'entretien
* Expliquer les formalités :
  * finalité de la prise de notes, durée de conservation, destinataires du compte rendu ;
  * confidentialité : le compte rendu diffusé ne nomme personne ; en entretien de groupe, les propos restent toutefois entendus par les autres participants ;
  * consentement à l'enregistrement ;
  * possibilité de ne pas répondre à une question ou de mettre fin à l'entretien.
* Expliquer la règle de prise de parole : pas de bonne réponse, les avis différents sont bienvenus, pas de jugement, chacun a sa place dans l'échange

### Enquête

> Les blocs **[Tronc commun]** s'appliquent à tous les rôles ; les modules spécifiques ne s'appliquent qu'au rôle concerné.
>
> Le ou la responsable éditorial·e et le ou la chargé·e de partenariats, seul·e·s dans leur rôle, sont interrogé·e·s individuellement : les relances **[Groupe]** sont alors sans objet.
>
> ⚠️ Rôles recrutés pour la nouvelle plateforme (nutritionnistes, chargé·e de partenariats) : ils n'ont pas d'expérience de la plateforme actuelle ; adapter les questions en conséquence.
> * Nutritionnistes : l'**existant** correspond à leur expérience antérieure et au travail de préparation mené depuis leur arrivée.
> * Chargé·e de partenariats : la publicité par recettes sponsorisées est une activité nouvelle et atypique, aucune expérience antérieure n'est supposée. L'**existant** correspond uniquement au **projet en cours** : documents déjà produits et échanges avec des prospects.

#### **[Tronc commun]** Rôle et responsabilités

> Objectif : définir le rôle, les responsabilités qui lui incombent, les rythmes d'action et de décision, les interactions et les outils.
>
> ⚠️ Profils mixtes : tous les rôles exploitants sont aussi producteurs, et ont déjà été interrogés avec la grille des producteurs. Ne pas reposer les questions sur le rôle. Reformuler ce qui a été retenu du compte rendu de l'entretien producteur, le faire valider, puis passer directement aux actions et aux décisions.
>
> *Durée indicative : 10 min*

* Pourriez-vous me décrire votre rôle et les responsabilités qui vous incombent, comme les actions à mener ou les décisions à prendre ?

---
Notes :


---

**Relance**
* *(Temporalité)* À quelle fréquence menez-vous ces actions ou prenez-vous ces décisions ?
* *(Processus)* Avec qui travaillez-vous pour mener ces actions ou pour prendre ces décisions ?
* *(Processus)* Quels outils utilisez-vous pour mener ces actions ou pour prendre ces décisions ?
* *(Gouvernance)* Êtes-vous responsable de ces actions et décisions, ou quelqu'un d'autre doit-il les valider ?
* **[Groupe]** Avez-vous tous les mêmes responsabilités, ou chacun a-t-il une expertise propre ?

#### **[Tronc commun]** Récit d'un cas concret par action ou décision

> Objectif : identifier les données exploitées, les granularités, les métadonnées, les traitements appliqués, les processus d'action ou de décision, les modes de restitution, les lieux de stockage, les rythmes d'exécution, les accès.
>
> *Durée indicative : 25 min*

*(Sélectionner 1 à 3 actions/décisions en fonction du temps alloué à l'entretien)*

* Racontez-moi la dernière fois que vous avez mené cette action ou pris cette décision, comment cela s'est-il fait ?

---
Notes :


---

**Relance** : à chaque étape identifiée, si le récit n'a pas répondu à ces questions :

* ☐ *(Données)* Sur quoi vous basez-vous pour mener cette action ou prendre cette décision ?
* ☐ *(Sources extérieures)* Certaines de ces informations sont-elles extérieures à Humiam ?
* ☐ *(Restitution)* Sous quelle forme ces données vous sont-elles présentées pour aider à l'action ou à la décision ?
* ☐ *(Restitution, Accessibilité)* Cette présentation est-elle lisible par tous ceux qui s'en servent, par exemple sans s'appuyer uniquement sur les couleurs, ou avec une loupe ou un lecteur d'écran ?
* ☐ *(Processus)* Ces informations ont-elles été retravaillées (calcul, croisement, agrégation, tableur…) avant de vous parvenir ou après, et par qui ?
* ☐ *(Stockage)* Où conservez-vous ces informations pour les consulter ou y revenir ?
* ☐ *(Données, Sources extérieures)* Quelle information vous a manqué qui aurait pu vous aider ?
* ☐ *(Processus)* Comment avez-vous pallié ce manque ?
* ☐ *(Métadonnées, Qualité)* Comment savez-vous si une information que vous recevez est pertinente ou fiable pour être prise en compte ?
  * ☐ *(Métadonnées)* Qu'est-ce qui accompagne cette information pour vous y aider : date de mise à jour, provenance, mode de calcul… ?
* ☐ *(Gouvernance)* Qui est responsable de vous fournir des informations de qualité ?
* ☐ *(Qualité)* Que se passe-t-il quand les informations sont jugées peu fiables ?
* ☐ *(Juridique)* Y a-t-il des règles juridiques que vous devez respecter ?
* ☐ *(Volume)* Combien de cas prenez-vous en compte pour mener cette action ou prendre cette décision ?
* ☐ *(Volume)* Combien d'informations ou d'indicateurs différents suivez-vous pour cela ?
* ☐ *(Volume, Cycle de vie)* Jusqu'où remontez-vous dans le passé pour comparer ?
* ☐ *(Volume)* Combien de personnes consultent ces mêmes informations ?
* ☐ *(Caractérisation)* Sur quel périmètre ou échelle de temps porte cette action ou cette décision ?
* ☐ *(Temporalité)* Combien de temps pouvez-vous prendre pour mener cette action ou prendre cette décision ?
* ☐ *(Temporalité)* Et de quand dataient les informations utilisées ?
* ☐ *(Processus)* Quels seuils ou critères de validation avez-vous appliqués pour choisir ?
* ☐ *(Restitution)* Transmettez-vous des informations à quelqu'un en dehors de Humiam ?
* ☐ *(Stockage)* Gardez-vous des traces de vos actions ou de vos décisions ?
* ☐ *(Accès)* Ces actions ou décisions sont-elles confidentielles ?
* ☐ *(Processus)* Qui bénéficie des actions que vous menez ou des décisions que vous prenez ?
* ☐ *(Accessibilité)* Ces actions ou décisions sont-elles transposées sous des formes accessibles à tous ?
* ☐ *(Cycle de vie)* Combien de temps votre action ou votre décision reste-t-elle valable ?
* ☐ *(Éco-conception)* Recevez-vous des informations que vous n'utilisez jamais dans ce processus ?
* ☐ **[Groupe]** Est-ce que vous fonctionnez tous de la même manière ?

#### Modules spécifiques par rôle

> Chaque rôle n'est interrogé qu'avec le module qui le concerne (voir [data_consumers.md](../../../context/data_consumers.md)). La durée indicative est précisée dans chaque module.

##### Module : Responsable éditorial·e

> Objectif : comprendre les processus décisionnels du responsable éditorial·e : les décisions qu'il prend, les données sur lesquelles elles reposent, les objectifs et seuils qu'il fixe, et le rythme de ces décisions ; en particulier, comprendre comment sont décidés la ligne éditoriale et le calendrier, la validation des classifications entre calcul automatique et intelligence collective, et les suites données aux recherches sans résultat. Les données de cadrage elles-mêmes (forme, stockage et historisation du calendrier, de la ligne éditoriale et des objectifs) relèvent de la grille des producteurs.
>
> Lien avec le besoin : questions métier *[Accueil des contenus maison](../../../context/data_need.md#accueil-des-contenus-maison)*, *[Tendances](../../../context/data_need.md#tendances)*, *[Caractère sain](../../../context/data_need.md#caractère-sain)*, *[Caractère local](../../../context/data_need.md#caractère-local)*, *[Concrétisation](../../../context/data_need.md#concrétisation)* (recherches sans résultat) ; axe *[Activité et réactions](../../../context/data_need.md#activité-et-réactions)* ; [paramètres ouverts](../../../context/data_need.md#paramètres-laissés-ouverts) *poids de chaque niveau d'engagement*, *fenêtre de temps des tendances* et *arbitrage de la saisonnalité entre calcul automatique et intelligence collective*.
>
> Exigences transverses : *RGPD* (des données agrégées suffisent à ses décisions : pas d'accès aux données individuelles des utilisateurs), *accessibilité* (restitutions qu'il consulte : lisibilité des tableaux de bord, informations non portées par la seule couleur), *éco-conception* (indicateurs réellement consultés, fréquence de rafraîchissement ajustée au rythme de ses décisions).
>
> *Durée indicative : 25 min*

* Racontez-moi la dernière fois que la ligne éditoriale a été révisée, comment cela s'est-il passé ?

---
Notes :

---

**Relance**

*Ligne éditoriale et calendrier*
* *(Processus)* Qu'est-ce qui vous amène à changer la ligne éditoriale ?
  * *(Processus)* Et le calendrier ?
  * *(Processus)* Comment le calendrier est-il utilisé dans vos prises de décision ?
  * *(Données, Processus)* Comment les caractères sain et local sont-ils pris en compte dans la ligne éditoriale ?
* *(Données, Sources extérieures)* Sur quoi vous appuyez-vous pour modifier la ligne éditoriale ?
  * *(Restitution)* Sous quelles formes ces informations vous sont-elles présentées ?
  * *(Caractérisation)* À quelle échelle : par recette, par thème, par saison… ?
  * *(Stockage)* Où sont consignées les décisions prises sur la ligne éditoriale ?

*Objectifs d'accueil des contenus maison*
* *(Processus)* Qu'est-ce qui vous amène à revoir les objectifs d'accueil des contenus maison par la communauté ?
  * *(Restitution)* Comment suivez-vous le respect de ces objectifs ?
  * *(Qualité)* En l'absence de mesure de consultation, comment savez-vous aujourd'hui si un contenu maison a été bien accueilli ?
  * *(Processus)* Que se passe-t-il quand un objectif n'est pas atteint ?

*Validation des classifications*
* *(Gouvernance)* Sur la nouvelle plateforme, pour classer une recette, comment arbitreriez-vous entre le résultat d'un calcul automatique et l'avis de la communauté ?
  * *(Qualité)* Que se passerait-il si une recette était mal classée ?
  * *(Gouvernance)* Entre le calcul automatique, l'avis de la communauté et la validation de l'équipe métier, qui aurait le dernier mot ?

*Tendances et engagement*
* *(Temporalité)* Selon vous, combien de temps une recette reste-t-elle « à la mode » ?
  * *(Processus)* Que changerait une durée plus courte ou plus longue ?
* *(Données)* Selon vous, qu'est-ce qui montre qu'un utilisateur s'intéresse vraiment à une recette ?
  * *(Processus)* Pour juger de l'engagement, comment compareriez-vous une réaction par smiley, l'enregistrement de la recette dans son espace « Inspiration » ou dans un catalogue, l'intention de la réaliser et sa réalisation déclarée ?
  * *(Gouvernance, Processus)* Qui devrait fixer l'importance de chaque geste, et sur quelle base ?

*Recherches sans résultat*
* *(Données, Qualité)* Comment repérez-vous aujourd'hui les manques du contenu disponible ?
  * *(Processus)* Si vous saviez qu'une recherche n'aboutissait pas, que feriez-vous ?
  * *(Volume, Processus)* Combien de recherches sans résultat faudrait-il pour que cela devienne alarmant ?


##### Module : Community manager

> Objectif : comprendre comment le community manager analyse aujourd'hui le comportement des internautes pour orienter les chefs cuisiniers sur les contenus maison ; sur le MVP, comprendre comment il juge la régularité des internautes, nouveaux inscrits ou non, la concrétisation de leurs recherches et la façon dont ils centralisent leurs propres recettes ou vont chercher celles des autres, comment il exploite les retours des bêta-testeurs et les avis recueillis par l'intelligence collective (seuils, arbitrage en cas d'avis partagés), et comment les bêta-testeurs perçoivent les informations qui leur sont restituées (contenus maison, saisonnalité et type de plat) ; pour les animations, les récompenses et le parcours d'initiation envisagés, comprendre ce qui les déclencherait, comment il jugerait leur efficacité, à quel rythme il les ferait évoluer et quel poids y auraient les tendances. Les données que produisent les community managers (forme des animations et des récompenses, retours des bêta-testeurs, données personnelles manipulées) relèvent de la grille des producteurs.
>
> Lien avec le besoin : questions métier *[Accueil des contenus maison](../../../context/data_need.md#accueil-des-contenus-maison)* (orientation actuelle des chefs cuisiniers), *[Interactivité](../../../context/data_need.md#interactivité)* (comportement des internautes, centralisation de leurs propres recettes ou de celles des autres), *[Régularité d'usage](../../../context/data_need.md#régularité-dusage)* (règles de régularité déjà posées, à confronter à son regard de métier ; parcours d'initiation envisagé), *[Concrétisation](../../../context/data_need.md#concrétisation)* (définitions des recherches abouties, sans suite et sans résultat déjà posées, à confronter de même), *[Tendances](../../../context/data_need.md#tendances)* (saisonnalité et type de plat par l'intelligence collective, poids des tendances dans les animations), *[Caractère local](../../../context/data_need.md#caractère-local)* ; axe *[Activité et réactions](../../../context/data_need.md#activité-et-réactions)* ; [paramètres ouverts](../../../context/data_need.md#paramètres-laissés-ouverts) *fenêtre de temps des tendances* et *modalités de l'intelligence collective pour le caractère local*.
>
> Exigences transverses : *RGPD* (accès aux données individuelles justifié par le suivi de la régularité, des nouveaux inscrits et, à terme, l'attribution des récompenses, à encadrer par des habilitations et à tracer ; inférences sur les habitudes alimentaires tirées de la régularité d'usage ; recherches pouvant révéler des données sensibles ; avis individuels recueillis par l'intelligence collective ; verbatims des bêta-testeurs), *accessibilité* (restitutions qu'il consulte, et informations restituées aux bêta-testeurs : étiquettes de saison et de type de plat, récompenses), *éco-conception* (indicateurs réellement consultés, fréquence de rafraîchissement ajustée au rythme de ses analyses et des animations).
>
> *Durée indicative : 50 min*

* Racontez-moi la dernière fois que vous avez analysé le comportement des internautes pour conseiller les chefs cuisiniers.

---
Notes :


---

**Relance**

***Plateforme actuelle***

*Analyse du comportement des internautes*
* *(Processus)* Qu'est-ce qui vous avait amené à faire cette analyse ?
* *(Temporalité)* À quel rythme faites-vous ce genre d'analyse ?
* *(Données)* Sur quoi vous êtes-vous appuyé ?
  * *(Restitution)* Sous quelle forme ces informations vous parviennent-elles ?
* *(Processus)* Sous quelle forme avez-vous transmis vos conseils aux chefs cuisiniers ?
  * *(Gouvernance)* Qui a décidé de les prendre en compte ?
  * *(Qualité)* Comment avez-vous su si l'orientation donnée aux chefs avait fonctionné ?

***MVP***

*Régularité des internautes*
* *(Données, Temporalité)* Un bêta-testeur vous a-t-il déjà interpellé par la régularité, ou l'irrégularité, de son usage de la plateforme ? Racontez-moi.
  * *(Données)* Sur quoi vous êtes-vous appuyé pour le remarquer ?
  * *(Accès)* Pour suivre ce bêta-testeur, aviez-vous besoin de voir ses données à lui, ou une vue d'ensemble du panel aurait-elle suffi ?
  * *(Accès)* En dehors des community managers, qui devrait pouvoir consulter l'activité d'un utilisateur en particulier ?
  * *(Processus)* Qu'avez-vous fait ensuite ?
* *(Temporalité)* Pour vous, qu'est-ce qu'un internaute « régulier » ?
  * *(Qualité)* Un internaute est aujourd'hui jugé occasionnel lorsque, sur les 16 dernières semaines, ses semaines sans visite sont plus nombreuses que ses semaines avec visite. Cette règle correspond-elle à votre regard de métier ?
  * *(Qualité)* Un nouvel inscrit devient régulier après 4 semaines consécutives d'utilisation. Qu'en pensez-vous ?
* *(Juridique)* Les bêta-testeurs savent-ils que leur activité est enregistrée, et dans quel but ?
* *(Juridique)* En suivant le comportement des internautes, quelles informations l'outil devrait-il vous empêcher de voir ou de déduire, par exemple un régime médical ou une pratique religieuse ?
  > ⚠️ Point sensible : la régularité d'usage, les recettes consultées ou réalisées peuvent révéler un régime médical ou une pratique religieuse, données sensibles au sens de l'article 9 du RGPD (voir [rgpd_watchlist.md](../../../context/rgpd_watchlist.md)). Demander en groupe si une telle déduction a déjà été faite reviendrait à faire reconnaître, devant un collègue, un traitement potentiellement non conforme.

*Concrétisation des recherches*
* *(Qualité)* Aujourd'hui, comment savez-vous si un internaute a trouvé ce qu'il cherchait ?
  * *(Qualité)* Selon vous, une recherche suivie de l'ajout d'une recette à un espace « Inspiration » est-elle aboutie ? Et une recherche dont les résultats ont été consultés sans suite ?
  * *(Processus)* Que faites-vous quand vous constatez qu'une recherche n'aboutit pas ?

*Centralisation des recettes*
* *(Données)* D'après ce que vous observez, les bêta-testeurs centralisent-ils plutôt leurs propres recettes, ou vont-ils chercher celles des autres ?
  * *(Données)* Sur quoi vous appuyez-vous pour le dire ?

*Retours des bêta-testeurs*
* *(Processus)* Racontez-moi la dernière fois que vous avez analysé les retours des bêta-testeurs.
  * *(Processus, Volume)* Qu'est-ce qui a déclenché cette analyse (nombre de retours, événement…) ?
  * *(Temporalité)* Combien de temps s'écoule entre deux analyses ?
  * *(Gouvernance)* Qui participe au traitement de ces retours ?
  * *(Processus)* Qu'est-ce que cette analyse a fait évoluer ?
  * *(Gouvernance)* Qui prend les décisions sur la base de leur synthèse ?
  * *(Processus)* Comment collaborez-vous avec le product owner sur ce sujet ?
* *(Restitution, Qualité)* Comment les bêta-testeurs perçoivent-ils les informations qui leur sont restituées ?
  * *(Restitution)* Pour les contenus maison ?
  * *(Restitution)* Pour les étiquettes de saison et de type de plat ?

*Intelligence collective*
* *(Processus)* Racontez-moi la dernière fois que vous avez examiné les avis de la communauté sur la saison d'un plat.
  * *(Qualité)* À partir de combien d'avis convergents l'information a-t-elle été validée ?
  * *(Qualité)* Que s'est-il passé quand les avis étaient divisés ?
  * *(Gouvernance)* Dans ce cas, qui a tranché ?
  * *(Processus)* Le processus est-il le même pour le type de plat ?
  * *(Processus)* Le prévoiriez-vous identique pour le caractère local d'une recette ?

***Nouvelle plateforme : projections***

*Animations*
* *(Processus)* Comment décideriez-vous de la première animation à mettre en place ?
  * *(Processus)* Qu'est-ce qui la déclencherait ?
  * *(Processus)* Quel objectif viserait-elle ?
  * *(Temporalité)* Combien de temps durerait-elle ?
  * *(Qualité)* Comment jugeriez-vous qu'elle a été utile et efficace ?
* *(Processus)* Quel poids auraient les tendances dans vos choix d'animation ?
  * *(Temporalité)* Combien de temps une tendance devrait-elle durer pour que vous en teniez compte ?
* *(Temporalité)* À quel rythme réviseriez-vous le plan d'animation ?

*Récompenses*
* *(Processus)* Comment décideriez-vous de la première récompense à mettre en place ?
  * *(Processus)* Quel objectif viserait-elle ?
  * *(Données, Processus)* À quelles conditions serait-elle obtenue ?
  * *(Processus)* Comment serait-elle attribuée ?
  * *(Accès)* Pour l'attribuer, auriez-vous besoin de consulter l'activité d'un utilisateur en particulier ?
  * *(Restitution)* Sous quelle forme serait-elle présentée à l'internaute ?
  * *(Temporalité)* Au bout de combien de temps en feriez-vous le bilan ?

*Parcours d'initiation*
* *(Processus)* Sous quelle forme envisageriez-vous le parcours d'initiation ?
  * *(Temporalité, Processus)* Si un nouvel inscrit ne le suivait pas, le relanceriez-vous, et au bout de combien de temps ?
  * *(Données, Processus)* Sur quelle base le feriez-vous évoluer ?

##### Module : Modérateur·rice

> Objectif : comprendre ce qui déclenche une décision de modération et sur quelles informations elle repose (signalements, antécédents de l'auteur, critères) ; comprendre comment les signalements sont priorisés et traités, dans quels délais, et les actions qui suivent une décision, jusqu'à la sanction d'un compte ; comprendre comment l'origine des recettes est exploitée pour répondre aux demandes juridiques ; savoir si une modération s'applique déjà au MVP. La trace d'une décision de modération (forme, stockage, conservation) et le devenir des contenus modérés relèvent de la grille des producteurs.
>
> Lien avec le besoin : question métier *[Interactivité](../../../context/data_need.md#interactivité)* (origine des recettes et demandes juridiques).
>
> Exigences transverses : *RGPD* (accès aux données individuelles, antécédents d'un auteur et émetteur d'un signalement, justifié par la mission de modération, à encadrer par des habilitations et à tracer ; sanctions sur un compte), *accessibilité* (restitutions qu'il consulte : file des signalements, historique d'un compte), *éco-conception* (indicateurs réellement consultés, fréquence de rafraîchissement ajustée aux délais de traitement des signalements).
>
> *Durée indicative : 25 min*

* Racontez-moi la dernière fois que vous avez dû modérer un contenu sur la plateforme actuelle.

---
Notes :


---

**Relance**

***Plateforme actuelle***

*Déclenchement et critères de décision*
* *(Processus)* Un contenu est-il modéré avant sa publication, après un signalement, lors d'un contrôle aléatoire, ou autrement ?
* *(Données)* Sur quoi vous appuyez-vous pour prendre une décision ?
  * *(Gouvernance)* Ces critères sont-ils écrits quelque part ?
* *(Gouvernance)* Qui prend la décision ?

*Traitement des signalements*
* *(Restitution)* Sous quelle forme les signalements vous arrivent-ils ?
* *(Processus, Volume)* Comment choisissez-vous les signalements à traiter en premier (récurrence des signalements, nombre de recettes concernées…) ?
  * *(Volume)* À partir de combien de signalements un contenu passe-t-il en priorité ?
* *(Temporalité)* Combien de temps faut-il pour traiter un signalement ?
* *(Processus)* Quelles actions suivent une décision de modération ?

*Historique et récidive*
* *(Données)* Comment retrouvez-vous les antécédents de l'auteur d'un contenu ?
  * *(Accès)* En dehors des modérateurs, qui peut aujourd'hui consulter l'historique d'un compte ?
  * *(Accès, Juridique)* Garde-t-on une trace de qui a consulté cet historique ?
  * *(Processus)* Qu'est-ce qui peut déclencher une sanction plus lourde ?
  * *(Volume)* À partir de combien de contenus modérés un compte est-il sanctionné ?

*Suppression massive*
* *(Processus, Juridique)* Y a-t-il déjà eu une suppression massive de contenus, par exemple de toutes les recettes issues d'un livre ou d'un site ? Racontez-moi.
  * *(Juridique, Sources extérieures)* Qui a fait la demande ?
  * *(Métadonnées)* Comment avez-vous retrouvé les contenus concernés ?

***MVP***

*Modération du MVP*
* *(Processus)* Les contenus publiés par les bêta-testeurs sont-ils modérés ?
  * *(Processus)* Si oui, selon la même stratégie que sur la plateforme actuelle ?


##### Module : Nutritionniste

> Objectif : comprendre les décisions que le nutritionniste prenait et les actions qu'il menait à partir de l'évaluation du caractère sain d'une recette, dans ses précédentes expériences, et celles déjà menées ou prises sur le MVP depuis son arrivée ; sur la nouvelle plateforme, comprendre les informations qu'il prévoit de suivre et ce qui déclencherait une expertise ou une révision de l'échelle, en particulier à partir de quel écart entre le calcul automatique et son expertise il agirait ; comprendre les actions qu'il mènerait et les décisions qu'il prendrait si les recettes tendance étaient peu saines ou si leur caractère sain se dégradait dans le temps, et à partir de quel niveau il jugerait la situation dégradée ; comprendre la suite donnée à un écart entre les données nutritionnelles publiées par une marque et l'évaluation de Humiam. La construction de l'échelle, l'évaluation du caractère sain et le contrôle des données des marques relèvent de la grille des producteurs.
>
> Lien avec le besoin : questions métier *[Caractère sain](../../../context/data_need.md#caractère-sain)*, *[Tendances](../../../context/data_need.md#tendances)* (caractère sain des recettes tendance), *[Interactivité](../../../context/data_need.md#interactivité)* (évolution du caractère sain pondérée par l'engagement) ; axe *[Données nutritionnelles](../../../context/data_need.md#données-nutritionnelles)* ; [paramètres ouverts](../../../context/data_need.md#paramètres-laissés-ouverts) *échelle du caractère sain* et *articulation entre les données nutritionnelles des marques et l'évaluation de Humiam*.
>
> Exigences transverses : *RGPD* (des données agrégées sur les recettes suffisent à ses décisions : pas d'accès aux données individuelles des utilisateurs, notamment à leurs préférences alimentaires), *accessibilité* (restitutions qu'il consulte : évolution du caractère sain, écarts entre calcul et expertise, informations non portées par la seule couleur), *éco-conception* (indicateurs réellement consultés, fréquence de rafraîchissement ajustée au rythme de ses révisions).
>
> *Durée indicative : 25 min*

* Racontez-moi, dans vos précédentes fonctions, une fois marquante où vous avez mené une action ou pris une décision basée sur l'évaluation du caractère sain de recettes.

---
Notes :


---

**Relance**

***Expérience antérieure***

* *(Processus)* Qu'est-ce qui avait déclenché cette action ou cette décision ?
  * *(Données, Sources extérieures)* Sur quelles autres informations s'appuyait-elle ?
  * *(Processus)* Quel objectif visait-elle ?
  * *(Qualité)* Comment avez-vous jugé si elle avait eu l'effet escompté ?
* *(Temporalité)* À quel rythme meniez-vous ce genre d'action ou preniez-vous ce genre de décision ?
* *(Juridique)* Dans quel cadre juridique s'inscrivaient-elles ?

***MVP***

* *(Processus)* Depuis votre arrivée, avez-vous déjà mené une action ou pris une décision à partir des recettes du MVP ? Racontez-moi.
  * *(Données)* Sur quelles informations vous êtes-vous appuyé ?

***Nouvelle plateforme : projections***

*Suivi du caractère sain*
* *(Données)* Que prévoyez-vous de suivre sur la nouvelle plateforme pour exercer vos missions ?
  * *(Restitution)* Sous quelle forme souhaiteriez-vous consulter ces informations ?
  * *(Temporalité)* À quel rythme les consulteriez-vous ?
* *(Processus)* Imaginons que les recettes tendance soient majoritairement peu saines, ou que leur caractère sain se dégrade au fil des semaines : quelles actions mèneriez-vous, quelles décisions prendriez-vous ?
  * *(Qualité)* Comment jugeriez-vous que la situation est dégradée ? Cela peut-il se traduire par un seuil ?
  * *(Données)* Une recette qui suscite beaucoup d'engagement devrait-elle peser davantage dans ce jugement ?
  * *(Processus)* À l'inverse, quelles actions mèneriez-vous, quelles décisions prendriez-vous si la situation s'améliorait ?
* *(Processus)* Qu'est-ce qui pourrait vous amener à réviser l'échelle du caractère sain ?

*Écart entre calcul et expertise*
* *(Processus)* Imaginons que le calcul automatique attribue à une recette un score qui vous surprend : que feriez-vous ?
  * *(Qualité)* À partir de quel écart entre le calcul automatique et votre évaluation interviendriez-vous ?

*Données des marques*
* *(Processus)* Imaginons qu'une marque publie des données nutritionnelles qui diffèrent de votre évaluation : quelles actions mèneriez-vous, quelles décisions prendriez-vous ?
  * *(Qualité)* À partir de quel écart interviendriez-vous ?
  * *(Gouvernance)* Qui trancherait sur l'information affichée sur la recette ?

##### Module : Chargé·e de partenariats

> Objectif : comprendre comment le chargé de partenariats suivrait une campagne en cours : ce qu'il restituerait aux partenaires (restaurateurs et représentants de marque), sous quelle forme et à quel rythme, et les actions qu'il mènerait ou les décisions qu'il prendrait ; comprendre comment il dresserait et transmettrait le bilan d'une campagne, comment les partenaires en jugeraient l'efficacité et quelles décisions ils prendraient à partir de ces restitutions ; comprendre ce qui déclencherait une proposition de renouvellement, et ce qui l'amènerait à réviser les offres ou la grille tarifaire ; déterminer ses seuils de décision et ceux des partenaires, et si tous ces points sont établis ou encore révisables. La définition des données contractuelles (rayon de ciblage, objectif d'engagement) relève de la grille des producteurs.
>
> Lien avec le besoin : questions métier *[Visibilité générale](../../../context/data_need.md#visibilité-générale)*, *[Ciblage géographique](../../../context/data_need.md#ciblage-géographique-restaurateurs)* (part des affichages dans la zone ciblée, clics de redirection), *[Engagement](../../../context/data_need.md#engagement-représentants-de-marque)* (engagement au regard de l'objectif convenu avec la marque), *[Interactivité](../../../context/data_need.md#interactivité)* (niveaux d'engagement) ; [paramètre ouvert](../../../context/data_need.md#paramètres-laissés-ouverts) *poids de chaque niveau d'engagement*.
>
> Exigences transverses : *RGPD* (seules des statistiques agrégées sont restituées aux annonceurs, sans aucun identifiant d'utilisateur ; les affichages en zone ciblée reposent sur la ville des utilisateurs et sur leur consentement au ciblage géographique), *accessibilité* (bilans transmis aux annonceurs et restitutions qu'il consulte : documents accessibles, informations non portées par la seule couleur), *éco-conception* (indicateurs réellement utiles aux bilans, fréquence des bilans ajustée à la durée des campagnes).
>
> ⚠️ Projet en cours : aucun partenariat n'est encore signé, le module recueille des **intentions** plutôt que des pratiques. Pour chaque élément évoqué, demander s'il est **décidé**, **en cours** de décision ou encore **ouvert** : les éléments décidés deviennent des exigences, les éléments ouverts alimentent les paramètres laissés ouverts du besoin. Un second entretien est à prévoir après la signature des premiers partenariats.
>
> *Durée indicative : 30 min*

* Imaginons que la première campagne d'un restaurateur partenaire démarre : quelles actions mèneriez-vous, quelles décisions prendriez-vous, jusqu'à son bilan ?

---
Notes :


---

**Relance**

*Suivi de campagne*
* *(Restitution)* D'après vos échanges avec les prospects, comment le restaurateur souhaiterait-il savoir si ses recettes sont visibles auprès des utilisateurs qui acceptent la publicité ?
  * *(Restitution)* Sous quelle forme cette information lui serait-elle transmise ?
  * *(Temporalité)* À quel rythme souhaiterait-il la recevoir ?
  * *(Données)* Qu'est-ce qui compterait le plus pour lui : le nombre d'affichages ou leur position dans les résultats ?
  * *(Qualité)* À partir de quelle part des affichages dans sa zone ciblée souhaiterait-il un changement ? Et à partir de quel nombre de clics vers son site ?
    * *(Processus)* Quelles adaptations demanderait-il alors ?
* *(Processus)* Et pour un représentant de marque : qu'est-ce qui se ferait de la même façon, qu'est-ce qui changerait ?
  * *(Qualité)* À partir de quel niveau d'engagement, ou de quel nombre de clics vers son site, chercherait-il une adaptation ?
* *(Processus)* De votre côté, quelles actions mèneriez-vous, quelles décisions prendriez-vous en cours de campagne ?
  * *(Processus)* Qu'est-ce qui les déclencherait ?
  * *(Temporalité)* À quelle fréquence suivriez-vous les campagnes en cours ?
  * *(Qualité)* À partir de quel seuil jugeriez-vous qu'une campagne évolue mal ?
  * *(Qualité)* À l'inverse, à partir de quel seuil jugeriez-vous qu'elle dépasse ses objectifs ?
* *(Juridique, Restitution)* Que prévoyez-vous de communiquer aux annonceurs sur les utilisateurs qui ont vu ou cliqué leurs recettes ?

*Bilan de campagne*
* *(Restitution)* Imaginons maintenant que la campagne prenne fin : comment en dresseriez-vous le bilan ?
  * *(Restitution)* Comment le transmettriez-vous au partenaire ?
  * *(Qualité)* Comment celui-ci jugerait-il l'efficacité de sa campagne ?
  * *(Qualité)* Qu'est-ce qui pourrait le rendre mécontent ?
  * *(Processus)* Qu'est-ce qui serait différent pour un représentant de marque ?
  * *(Juridique, Gouvernance)* Que se passerait-il si l'objectif d'engagement convenu avec la marque n'était pas atteint ?

*Renouvellement de campagne*
* *(Processus)* Qu'est-ce qui vous amènerait à proposer le renouvellement d'une campagne ?
  * *(Qualité)* À partir de quel résultat un restaurateur serait-il susceptible de le demander ou de l'accepter ?
  * *(Qualité)* Et un représentant de marque ?

*Offre et tarification*
* *(Processus)* Qu'est-ce qui vous amènerait à réviser une offre, ou l'ensemble des offres ?
  * *(Processus)* Et la grille tarifaire ?
  * *(Restitution)* Sous quelle forme souhaiteriez-vous consulter les informations qui vous servent à les évaluer ?
  * *(Temporalité)* À quel rythme feriez-vous cette évaluation ?

#### **[Tronc commun]** Irritants et bloquants de l'existant

> Objectif : identifier les freins et les blocages liés aux informations et aux outils de l'existant, leurs conséquences et les personnes concernées.
>
> *Durée indicative : 10 min*

* Dans les informations et les outils dont vous disposez aujourd'hui, qu'est-ce qui vous freine ou vous bloque pour mener vos actions ou prendre vos décisions ?

---
Notes :


---

**Relance** pour chaque élément relevé :
* **[Priorisation]** Cela vous ralentit-il, ou vous empêche-t-il d'aller plus loin ?
* *(Processus)* Pouvez-vous me raconter un cas concret où cela s'est produit ?
* *(Processus)* Quelles conséquences cela a-t-il eues, à court ou à long terme ?
* *(Volume)* Combien de personnes cela touche-t-il ?
* *(Temporalité)* À quelle fréquence cela se produit-il ?
* *(Processus)* Comment faites-vous actuellement pour contourner ce problème ?
  * *(Temporalité)* Combien de temps cela vous prend-il ?
* **[Groupe]** Est-ce que vous rencontrez tous ce problème ?

#### **[Tronc commun]** Attentes vis-à-vis de la nouvelle plateforme

> Objectif : identifier les attentes, les actions ou décisions qu'elles serviraient, et leur priorité.
>
> *Durée indicative : 10 min*

* Si vous aviez une baguette magique, qu'est-ce que vous souhaiteriez avoir à votre disposition dans la nouvelle plateforme pour mener vos actions ou prendre vos décisions ?

---
Notes :


---

**Relance** pour chaque élément relevé :
* *(Processus)* Quelle action ou quelle décision cela vous permettrait-il de mener ou de prendre ?
* *(Restitution, Temporalité)* Sous quelle forme et à quel rythme aimeriez-vous recevoir cette information ?
  * *(Accessibilité)* Cette forme conviendrait-elle à tous ceux qui en auraient besoin, y compris une personne qui ne distingue pas certaines couleurs ou utilise un lecteur d'écran ?

**Relance** une fois tous les éléments relevés :
* **[Priorisation]** Parmi tout ce que vous m'avez cité, dans quel ordre les placeriez-vous en termes d'importance ?


### Clôture

> *Durée indicative : 10 min*

#### Proposition d'ouverture

* Nous arrivons à la fin de cet entretien : y a-t-il un aspect que nous n'avons pas abordé et que vous souhaiteriez détailler ?

---
Notes :


---

#### Résumé et perspectives

* Résumer en quelques points ce qui a été abordé
* Lister les documents types mentionnés (capture d'écran d'un outil, tableur de suivi, bilan de campagne…) et convenir de leur envoi, débarrassés des données personnelles qu'ils contiendraient
* Demander s'il y a d'autres personnes à rencontrer pour compléter l'enquête
* Remercier les participants pour leur temps
* Expliquer la suite du processus après l'enquête : envoi du compte rendu pour relecture et validation, puis synthèse de l'ensemble des entretiens
* Mentionner la possibilité d'un entretien individuel si souhaité
* Demander si les participants ont des suggestions pour améliorer cet exercice

---
Notes :


---
