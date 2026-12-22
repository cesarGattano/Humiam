# Notions sur la gestion de projet

## SMART

![SMART](images/SMART.png)

* Specific / Spécifique
* Measurable / Mesurable
* Achievable / Réaliste
* Relevant / Pertinent
* Time-bound / Temporellement défini

Cet outil est particulièrement utile pour communiquer clairement les objectifs et donner un cap compréhensible à l’ensemble des équipes. Elle est très utilisée dans la fonction commerciale, mais s’applique à tous les contextes managériaux. Clarifier l'objectif dès le départ évite les incompréhensions et aligne tous les collaborateurs sur une vision commune.

### Liens utiles

* https://www.manager-go.com/vente/methode-smart.htm

## RICE

* Reach / Portée
* Impact / Impact
* Confidence / Confiance
* Effort / Effort
  
L’objectif de la RICE roadmap est d’évaluer chaque idée de projet. Le RICE propose ensuite une formule qui permet d’obtenir une note par projet, et de définir votre feuille de route produit en les classant par ordre de priorité : 

‍RICE = (Reach x Impact x Confidence) / Effort 

On va développer plus en détail la méthodologie ci dessous, mais voici un résumé :

* Reach (Portée): combien d’utilisateurs sont affectés par ce projet ? 

* Impact (Impact) : quel serait l’impact sur votre metric en faisant ce projet ? 

* Confidence (Confiance) : dans quelle mesure vous avez confiance en vos estimations du Reach et de l’Impact cités précédemment ? 

* Effort (Effort) : combien de temps de planification et de développement sont nécessaires pour ce projet ? 

### Liens utiles

* https://www.noe.pm/post/methode-rice-comment-prioriser-votre-produit


## Information de la CNIL

### Conservation des données issues des cookies

Limites de conservation des informations d'audience :
* Cookies limités à 13 mois max
* Information issus des cookies limitées à 25 mois max

### Analyse d’impact relative à la protection des données (AIPD)

L’AIPD un outil qui permet de construire un traitement conforme au RGPD et respectueux de la vie privée, lorsqu’un traitement de données personnelles est susceptible d'engendrer un risque élevé pour les droits et libertés des personnes concernées.

### Liens utiles

* https://www.cnil.fr/fr/cookies-solutions-pour-les-outils-de-mesure-daudience
* https://www.cnil.fr/fr/RGPD-analyse-impact-protection-des-donnees-aipd
* https://www.cnil.fr/fr/outil-pia-telechargez-et-installez-le-logiciel-de-la-cnil
  
## RGAA

Référentiel général d’amélioration de l’accessibilité :
L’accessibilité numérique consiste à rendre les contenus et services numériques compréhensibles et utilisables par les personnes en situation de handicap.

### Liens utiles

* https://accessibilite.numerique.gouv.fr/
* https://www.accede-web.com/

## Théorème CAP appliqué à Humiam

Rappel. Dans un système distribué, lors d'une coupure réseau entre les nœuds (P, partition), on doit choisir entre :
* C (cohérence) : toute lecture voit la dernière écriture ;
* A (disponibilité) : toute requête obtient une réponse.
La partition n'est pas optionnelle dès qu'on distribue : le vrai choix se fait entre CP et AP.

Son extension PACELC est souvent plus utile en pratique. Elle dit qu'en l'absence de partition (Else), on arbitre entre latence (L) et cohérence (C).

Appliqué aux familles de données de Humiam, cela donne des profils différents, donc potentiellement des technologies différentes :

| Données | Écritures et lectures | Besoin | Profil |
| --- | --- | --- | --- |
| Comptes, catalogues	| Peu d'écritures, cohérence indispensable (un ajout à un catalogue ne doit pas se perdre)	|Cohérence forte | CP, relationnel (déjà PostgreSQL) |
| Activité |	Énormément d'écritures en ajout seul, restitutions hebdomadaires : un événement visible avec quelques secondes de retard ne gêne personne |	Débit d'écriture, disponibilité | AP, cohérence à terme |
| Recettes |	Peu d'écritures, énormément de lectures. Une recette publiée peut apparaître quelques secondes plus tard sans dommage. En revanche, elle doit toujours être lisible : l'utilisateur est en cuisine, l'assistant en cours |	Disponibilité en lecture, faible latence. Intégrité de la généalogie (une variante pointe vers un parent qui existe) |	Plutôt AP en lecture, avec une cohérence de structure sur les liens |

Cela donne déjà un argument pour le bloc 2 : l'activité et les recettes n'ont pas le même profil. Elles ne vont donc pas forcément dans le même moteur NoSQL.

Options pour les recettes
| Option |	Principe |	Pour | Contre |
| --- | --- | --- | --- |
| A. | Base documents (type MongoDB) |	Une recette = un document (étapes, ingrédients, métadonnées). La variante référence son parent ; la généalogie est parcourue par une requête récursive ($graphLookup) |	Colle à la structure variable. Accueille facilement les recettes reprises par scraping. Réplicas en lecture	Les parcours de généalogie profonds ou croisés (recette → ingrédients → autres recettes) deviennent laborieux |
| B. | Base graphe (type Neo4j) |	Recettes, ingrédients et variantes sont des nœuds reliés |	Parcours de généalogie et de relations naturels et rapides. Ouvre la voie aux recommandations	Mal adaptée au stockage d'un contenu riche (étapes, textes). En édition libre, la mise en grappe est limitée (à vérifier) |
| C. | Multimodèle (documents + graphe dans un seul moteur, type ArangoDB) |	Le contenu en documents, les liens en graphe, dans le même moteur |	Le meilleur des deux, sans synchronisation	Moteur moins répandu, licence à vérifier (elle a changé récemment) |
| D. | Polyglotte |	Une base documents pour le contenu, une base graphe pour les liens |	Chaque outil fait ce qu'il sait faire	Deux bases à synchroniser : double écriture, risque d'incohérence entre elles. Le coût de simulation double |

Impasses à anticiper, quelle que soit l'option
* Références croisées : les ingrédients sont dans PostgreSQL, les recettes ailleurs. Une recette référence des identifiants d'ingrédients sans clé étrangère possible. L'intégrité doit donc être contrôlée par un traitement, ce qui fait un bon sujet de qualité des données, mais c'est un coût.
* Simulation : le MVP n'existe pas. Chaque base du MVP doit tourner en local et être remplie de données synthétiques. Chaque moteur en plus alourdit la charge.
* E4 et MERISE : la base que construit le projet data en E4 doit être modélisée en MERISE. Les recettes du MVP y seront donc remises à plat sous forme relationnelle. Ça se fait, et c'est même une bonne démonstration, mais la transformation est à prévoir.
* Doublon possible avec l'activité : si recettes et activité utilisent le même moteur NoSQL, l'argument CAP ci-dessus disparaît. Ce n'est pas bloquant, mais c'est moins riche à défendre.

## Gouvernance de données

Les rôles selon DAMA-DMBOK (Data Management Body of Knowledge)

| Rôle | Responsabilité	| Tenu par |
| --- | --- | --- |
| Propriétaire (data owner) |	Responsable d'un domaine de données : définitions, qualité attendue, droits d'accès, usages autorisés |	Un rôle métier par domaine (voir ci-dessous) |
| Data steward |	Garant opérationnel : glossaire métier, métadonnées, catalogue, suivi de la qualité, relais entre propriétaires et techniciens |	Le data steward (mobilisé à 50 %) |
| Dépositaire (data custodian) |	Garde technique : stockage, sécurité, sauvegardes, application des droits |	Data engineers, administrateur·rice de bases de données, Infra |
| Head of data |	Définit le cadre de gouvernance et l'architecture, arbitre les questions techniques	| Head of data (toi) |
| DPO |	Conseille et contrôle la conformité RGPD : registre, AIPD, avis sur les accès aux données personnelles	| Juriste / DPO |

### Liens utiles

* https://snowflake.com/fr/data-governance/frameworks/dama-dmbok/
* https://datacrossroads.nl/2019/12/13/data-management-and-data-governance-104-the-yin-force-of-data-governance-part-2-roles/