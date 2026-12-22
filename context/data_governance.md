# Gouvernance de la donnée

Organisation de la gouvernance des données de Humiam, établie pour le projet data. Elle alimente la note de synthèse (C1), la topographie des données (C2) et les droits d'accès des réalisations (E4, E5 et E7, notamment C21).

## Rôles de gouvernance

Modèle de rôles **inspiré du DAMA-DMBOK**. Le DMBOK lui-même est moins tranché : il présente souvent les termes *owner*, *custodian* ou *trustee* comme des synonymes de fonctions de *stewardship*. Le découpage ci-dessous est une pratique courante qui s'en inspire.

| Rôle | Responsabilité | Tenu par |
|---|---|---|
| **Propriétaire** (*data owner*) | Responsable d'un domaine de données : définitions, qualité attendue, droits d'accès, usages autorisés | Un rôle métier par domaine (voir [Domaines et propriétaires](#domaines-et-propriétaires)) |
| **Data steward** | Garant opérationnel : glossaire métier, métadonnées, catalogue, suivi de la qualité, relais entre propriétaires et équipes techniques | Data steward |
| **Dépositaire** (*data custodian*) | Garde technique : stockage, sécurité, sauvegardes, application des droits | Data engineers, administrateur·rice de bases de données, équipe Infra & cloud |
| **Analyste** | Transforme les données en indicateurs et en restitutions (modèles analytiques, tableaux de bord, bilans), dans le respect des définitions du glossaire et des règles de gouvernance | Analytics engineer, data analyst |
| **Head of data** | Définit le cadre de gouvernance et l'architecture data, arbitre les questions techniques | Head of data / data architect |
| **DPO** | Conseille et contrôle la conformité au RGPD : registre des traitements, AIPD, avis sur les accès aux données personnelles | Juriste / DPO |

* **Indépendance du DPO** : il n'est propriétaire d'aucun domaine et ne décide d'aucune finalité. Il contrôle ce que les autres décident. Cette règle protège son indépendance, déjà fragilisée par le cumul avec la fonction de juriste (voir [internal_roles.md](internal_roles.md#équipe-support-4)).

## Domaines et propriétaires

* **Principe** : **un seul propriétaire nommé par domaine**. Quand un rôle compte plusieurs personnes, un·e **référent·e** est désigné·e : une responsabilité partagée n'est tenue par personne.

| Domaine | Données | Propriétaire |
|---|---|---|
| **Recettes et contenus** | Recettes, versions et liens entre recettes (voir [recipe_model.md](recipe_model.md)), médias, information augmentée, classifications (saisonnalité, type de plat), référentiels des saisons et des productions par territoire | Responsable éditorial·e |
| **Caractère sain** | Échelle, scores et évaluations, données nutritionnelles des marques, usage de Ciqual et d'Open Food Facts | Nutritionniste référent·e |
| **Comptes utilisateurs** | Pseudo, identifiants de connexion, ville, date d'inscription, consentements, préférences alimentaires, statut de donateur | Directeur·rice des opérations (COO) |
| **Communauté et activité** | Engagement, régularité d'usage, recherches, avis de l'intelligence collective, récompenses, animations, calendrier des fêtes et événements | Community manager référent·e |
| **Modération** | Décisions de modération, signalements, historique, demandes juridiques | Modérateur·rice référent·e |
| **Partenariats** | Contrats, campagnes, affichages des recettes sponsorisées, clics de redirection, référentiel des communes | Chargé·e de partenariats |
| **Données techniques** | Journaux techniques, métadonnées de traitement | Head of data |

* **Comptes utilisateurs séparés de l'activité** : les community managers **exploitent** les métriques individuelles (accès réservé et tracé, voir [survey_synthesis.md](survey_synthesis.md#rgpd)). Le domaine des comptes, qui porte les données personnelles les plus directes, est confié à un autre propriétaire, qui en **répond** sans les exploiter.

## Règles de validation

Les règles de validation prennent la forme d'une **matrice RACI** : pour chaque activité, qui réalise (R), qui approuve (A, **un seul par activité**), qui est consulté (C) et qui est informé (I).

### Activités couvertes

1. Définir un terme ou un indicateur du glossaire métier
2. Fixer une règle de qualité des données
3. Accorder un accès à des données
4. Mettre en œuvre un nouveau traitement de données personnelles, y compris sa durée de conservation et sa procédure de suppression
5. Mettre à disposition une restitution (tableau de bord, bilan)
6. Modifier un modèle de données
7. Intégrer une nouvelle source externe
8. Fixer une durée de conservation et sa procédure de suppression, pour les données non personnelles
9. Classer la sensibilité d'une donnée

* **Conservation des données personnelles** : elle relève de l'activité 4, pas de l'activité 8. Une donnée anonymisée n'est plus une donnée personnelle et relève donc de l'activité 8.

### Matrice RACI

| Activité | Propriétaire du domaine | Data steward | Dépositaire | Analyste | Head of data | DPO |
|---|---|---|---|---|---|---|
| 1. Définir un terme ou un indicateur du glossaire métier | A | R | C | C | I | — |
| 2. Fixer une règle de qualité des données | A | R | C | C | I | — |
| 3. Accorder un accès à des données | A | R (instruit) | R (applique) | — | — | C si données personnelles |
| 4. Mettre en œuvre un nouveau traitement de données personnelles | A | R (documente) | R (met en œuvre) | C | C | C |
| 5. Mettre à disposition une restitution | A | C | C | R | I | C si données personnelles |
| 6. Modifier un modèle de données | C | C | R | C | A | C si données personnelles |
| 7. Intégrer une nouvelle source externe | A | R (documente) | R (intègre) | C | C | C si données personnelles |
| 8. Fixer une durée de conservation et sa procédure de suppression (données non personnelles) | A | R (documente) | R (applique) | C | C | — |
| 9. Classer la sensibilité d'une donnée | A | R | I | I | — | C |

* **Terme partagé entre domaines** : l'approbateur est le propriétaire du domaine d'où provient la donnée ; les propriétaires des autres domaines qui utilisent le terme sont consultés.
* **Indicateur portant sur des personnes** : il relève aussi de l'activité 4.
* **Demande d'accès** : le demandeur déclenche la demande (données voulues, usage, durée) et reste hors de la matrice. Le data steward l'instruit, ce qui évite que le demandeur soit juge et partie. L'accès accordé est le plus restreint qui suffit (**moindre privilège**), de préférence par groupe ou par rôle, et il est tracé.
* **Nouveau traitement de données personnelles** : le propriétaire fixe la finalité ; le data steward prépare la fiche du registre des traitements (art. 30 : finalité, base légale, données, destinataires, durée de conservation, procédure de suppression) ; le dépositaire met en œuvre le traitement, sa sécurité et la suppression automatique ; le head of data veille à la protection des données dès la conception (art. 25) ; le DPO donne son avis, notamment sur la nécessité d'une AIPD (art. 35). Si le propriétaire ne suit pas l'avis du DPO, il justifie sa décision par écrit (principe de responsabilité, art. 5.2). L'analyste est consulté pour appliquer le principe de minimisation (art. 5.1.c) : agréger ou pseudonymiser dès la conception quand le détail individuel n'est pas nécessaire.
* **Mise à disposition d'une restitution** : le propriétaire valide le contenu et fixe qui peut voir la restitution (accès aux restitutions, distinct de l'accès aux données de l'activité 3). Pour une restitution qui croise plusieurs domaines, l'approbateur est le propriétaire du domaine principal ; les propriétaires des autres domaines affichés sont consultés. Le dépositaire est consulté sur la charge technique, dont la fréquence de rafraîchissement (levier d'éco-conception).
* **Modification d'un modèle de données** : seule activité où le head of data approuve, car un modèle est un choix d'architecture dont un propriétaire métier ne pourrait pas répondre. Une modification qui change le sens d'un terme relève aussi de l'activité 1 ; l'ajout d'une donnée personnelle relève aussi de l'activité 4. L'analyste évalue l'impact sur les modèles analytiques et les restitutions en aval.
* **Nouvelle source externe** : le data steward la documente dans le catalogue (provenance, licence, fréquence de mise à jour, qualité connue) et vérifie ses conditions d'utilisation. Les questions juridiques hors RGPD (licence, par exemple ODbL pour Open Food Facts ; CGU d'un site scrapé ; droit des producteurs de bases de données) ne relèvent pas du DPO : le data steward consulte le **juriste** en cas de doute, hors matrice.
* **Conservation des données non personnelles** : l'analyste indique la profondeur d'historique nécessaire (au moins un peu plus d'un an pour comparer les saisons d'une année sur l'autre) ; le head of data veille au coût de stockage, à l'impact environnemental (RGESN) et à la cohérence avec le cycle de vie du data lake (E7). Le caractère réellement anonyme d'une donnée se tranche à l'activité 4. Certaines durées sont imposées par la loi (pièces comptables : 10 ans, Code de commerce, art. L123-22) : le data steward consulte le juriste en cas de doute.
* **Classement de la sensibilité** : le data steward propose un niveau en appliquant une grille de classification définie par le head of data dans le cadre de gouvernance (grille à définir pour la topographie, C2). Le DPO est toujours consulté : il détermine si la donnée est personnelle et repère les données sensibles au sens de l'art. 9 (par exemple des préférences alimentaires révélant un état de santé ou une religion, voir [rgpd_watchlist.md](rgpd_watchlist.md#comptes-utilisateurs)).

## Instances

* **Pas d'instance dédiée** : une réunion régulière avec tous les propriétaires serait difficile à tenir en pratique.
* **Fonctionnement agile** : une réunion est organisée **à la demande**, dès qu'une question est à trancher, avec les seules personnes concernées.
* **Convocation et participants** : le **data steward** convoque toujours, quelle que soit l'activité ; il est la porte d'entrée unique pour toute question de gouvernance. C'est lui qu'on vient voir pour initier une consultation. Participent l'approbateur (A), les réalisateurs (R) et les consultés (C) de l'activité concernée dans la matrice RACI ; les informés (I) reçoivent la décision.
* **Suppléance** : si le data steward n'est pas disponible (absence connue ou pas de réponse sous 2 jours ouvrés), l'approbateur (A) de l'activité peut initier la consultation. Le data steward en est informé, relit la décision à son retour, l'inscrit au registre et peut la remettre en discussion si nécessaire. Cette règle évite que le data steward, mobilisé à 50 %, devienne un goulot d'étranglement.
* **Forme** : **écrit par défaut** (question soumise par le data steward avec un délai de réponse) ; **réunion courte** (visio ou présentiel) seulement en cas de divergence, de sujet complexe (par exemple un traitement de données personnelles avec AIPD) ou à la demande d'un participant. L'écrit facilite l'agenda, l'accessibilité (chacun répond à son rythme et avec ses outils) et la sobriété (RGESN). En réunion : sous-titres en visio et documents envoyés à l'avance.
* **Registre des décisions de gouvernance** : tenu par le data steward (complété par lui à son retour en cas de suppléance). Chaque entrée indique la date, l'activité de la matrice, la question posée, la décision, l'approbateur (A), les consultés et leurs avis, la justification si un avis du DPO n'est pas suivi et le lien vers l'échange. Le registre prouve les choix faits (principe de responsabilité, art. 5.2), vaut information des informés (I) et évite de redécider une question déjà tranchée. Il est distinct du registre des traitements (art. 30) : une décision de l'activité 4 alimente les deux. Support (Markdown versionné ou GitHub Projects) choisi à la réalisation.
* **Blocages** :
  * **désaccord d'un consulté** : ce n'est pas un blocage, l'approbateur tranche et le désaccord est noté au registre (avec justification écrite si l'avis du DPO n'est pas suivi) ;
  * **absence de réponse d'un consulté** : une relance par le data steward, puis l'approbateur peut décider sans cet avis, ce qui est noté au registre. **Exception** : on ne décide pas sans l'avis du DPO quand il est consulté (art. 35.2 pour une AIPD) ;
  * **opposition entre approbateurs ou absence durable d'un approbateur** : remontée à la direction (voir [internal_roles.md](internal_roles.md#direction-3)) : le COO pour un conflit entre domaines métier, le CTO pour un conflit technique, le directeur·rice général·e pour un conflit entre métier et technique ou touchant le domaine du COO (comptes utilisateurs).

## Après le projet

* **Pérennité** : la gouvernance est mise en place par le projet mais ne s'arrête pas à sa clôture, car elle s'applique à des données qui continuent d'exister. Les rôles de gouvernance sont des **fonctions permanentes** : les propriétaires le restent, le **data steward devient un poste permanent** (son temps après la clôture relève du fonctionnement courant, pas du budget du projet), le head of data reste garant du cadre, et le DPO, les dépositaires et les analystes conservent leurs rôles.
* **Revue des habilitations** : vérification régulière que chaque accès accordé reste justifié (pendant du moindre privilège ; sécurité, art. 32).
  * **Fréquence selon la sensibilité** (classement de l'activité 9) : **tous les 6 mois** pour les données personnelles et sensibles, **tous les ans** pour les autres.
  * **Retraits au fil de l'eau** : accès retirés immédiatement en cas de départ ou de changement de poste ; un accès accordé pour une durée précise expire automatiquement.
  * **Déroulement** : le dépositaire extrait la liste des accès, le data steward la prépare et l'envoie à chaque propriétaire, qui confirme ou retire chaque accès ; le dépositaire applique les retraits et la revue est notée au registre des décisions.
* **Revue du cadre** : révision des règles elles-mêmes (matrice RACI, domaines et propriétaires, grille de classification, durées de conservation, glossaire).
  * **Fréquence** : **annuelle**, plus une revue exceptionnelle en cas d'événement marquant (réorganisation, nouveau système majeur, incident, nouvelle réglementation). **Première revue à la fin de la bêta (mi-mai 2027)**, en même temps que la mesure finale des cibles.
  * **Rôles** : head of data (A), garant du cadre ; data steward (R), qui prépare un bilan à partir du registre des décisions ; propriétaires et DPO (C) ; direction (I).
  * **Indicateurs du bilan** : délai moyen de décision, nombre de suppléances (surcharge du data steward), nombre de remontées à la direction (matrice mal calibrée), questions récurrentes (règle manquante).
  * **Conservation** : vérification que les durées restent justifiées (limitation de la conservation, art. 5.1.e) et que le registre des traitements est à jour.
  * **Forme** : bilan écrit, réunion seulement si des changements sont discutés.
* **Passation** : à la clôture du projet, un **dossier de passation** remet la gouvernance à l'organisation. La reprise des systèmes techniques relève du bilan de projet.
  * **Contenu** : glossaire métier et catalogue ; matrice RACI et règles de fonctionnement ; grille de classification et classement des données ; durées de conservation et procédures de suppression ; registre des décisions et fiches du registre des traitements ; liste des accès en vigueur (point de départ de la première revue des habilitations) ; points ouverts à traiter lors de la première revue du cadre.
  * **Calendrier** : intégré au jalon de clôture (bilan et retour d'expérience, fin mars 2027).
  * **Rôles** : head of data (A), en tant que chef de projet ; data steward (R), principal utilisateur du dossier après le projet ; propriétaires et DPO (I), avec une courte présentation à leur demande.
  * **Accessibilité** : dossier structuré et lisible par un lecteur d'écran.
  * Le data steward restant en poste, la passation est surtout un changement de statut : les livrables du projet deviennent des **référentiels vivants**, maintenus par la gouvernance permanente.
