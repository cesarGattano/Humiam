# Modèle des recettes

Décisions sur la nature des recettes de Humiam, leurs liens et leur stockage. Elles précisent l'axe « Recettes en graphe » de [data_need.md](data_need.md#recettes-en-graphe). Les choix de modélisation détaillés et de technologie sont faits au bloc 2.

## Vision

* Humiam se veut un **réseau social culinaire** dans lequel les recettes elles-mêmes forment un réseau : on étudie les **influences** et les **connexions** entre recettes.
* Les combinaisons possibles (variantes, sous-recettes, substitutions) rendent le nombre de recettes **quasi infini**. C'est une source très riche, qui permet d'**inventer à foison**.
* Elle répond à deux attentes des utilisateurs, qui coexistent :
  * la **stabilité** : retrouver les recettes qu'ils aiment, telles qu'ils les connaissent ;
  * l'**innovation** : tenter des variations légères.
* La cuisine est ici considérée comme un art : la valeur tient autant aux liens entre recettes qu'aux recettes elles-mêmes.

## Besoin exprimé

* Porté par les **community managers**, au nom de la communauté : pouvoir **inventer facilement de nouvelles recettes** à partir de celles déjà présentes dans ses catalogues, explorer des variantes et faciliter les recherches (voir [survey_synthesis.md](survey_synthesis.md#invention-de-recettes)).
* À terme, usage **analytique** : recommandation, recherche des variantes d'un plat apprécié, étude des influences entre recettes.
* **Argument écarté** : le volume. Mutualiser des étapes n'économise rien de significatif, car le texte d'une recette pèse quelques Ko, moins qu'une seule photo. Le choix d'un graphe se justifie par les **relations** entre recettes, pas par le volume.

## Liens entre recettes

Les recettes et leurs liens forment un **graphe orienté**. Trois types de liens sont distincts :

| Lien | Sens | Multiplicité | Origine |
|---|---|---|---|
| **Dérivation** | Une variante dérive d'une ou plusieurs recettes | Plusieurs parents possibles (**fusion** de recettes) | Déclaré à la création de la variante |
| **Composition** | Une recette inclut une ou plusieurs sous-recettes (ex. une béchamel dans un gratin) | Plusieurs sous-recettes possibles | Déclaré par l'auteur |
| **Ressemblance** | Deux recettes créées indépendamment se ressemblent (ex. deux brownies) | Quelconque | **Calculé**, pour les besoins analytiques |

### Composition

* Le lien porte la **quantité** ou la **proportion** de la sous-recette utilisée. La mise à l'échelle est un calcul simple.
* Les **cycles sont interdits** (A inclut B qui inclut A) : c'est un contrôle à l'écriture.
* Une sous-recette apparaît comme **une étape** de la recette principale : l'assistant pas à pas la traite comme les autres étapes.
* Le lien de composition pointe vers une **recette précise**.
* Il n'y a pas une béchamel, mais plusieurs : remplacer une sous-recette par une autre recette équivalente (une autre béchamel) produit une **variante** tout à fait valable. De même, une variante peut naître de l'utilisation d'une **variante de l'une de ses sous-recettes**.
* Un **ingrédient peut être une recette à part entière** : la béchamel s'achète (produit industriel) ou se prépare (recette).
* La **recherche par ingrédients** tient compte des ingrédients des sous-recettes.

### Ressemblance

* Les liens de dérivation et de composition ne relient que les recettes créées par ces fonctions. Deux recettes écrites indépendamment, ou reprises par scraping, n'ont aucun lien déclaré.
* Le lien de ressemblance les relie a posteriori, pour les besoins analytiques.

## Versions

* Les versions d'une recette sont **immuables** : toute modification crée une nouvelle version.
* Numérotation **majeur.mineur** :
  * **majeure** : un vrai changement culinaire. Elle **ne se propage pas** aux recettes qui en dépendent (variantes, recettes composées) ;
  * **mineure** : une correction sans effet sur la cuisine (typographie, formulation). Elle **peut se propager**.
* Les recettes qui dépendent d'une autre **suivent ses corrections mineures** : une variante suit celles de la recette dont elle dérive, une recette composée celles de ses sous-recettes. Leur lien vise une version majeure et suit sa dernière version mineure.

## Suppression et propriété

* Lorsque son auteur supprime son compte, une recette est **conservée sous forme anonymisée** : elle appartient alors à la plateforme.
* La **suppression d'une recette**, quelle qu'en soit la raison, doit aussi être prévue :
  * une recette utilisée **en composition** ne peut pas disparaître. Retranscrire son contenu dans la recette composée reviendrait à la conserver : on la garde donc, anonymisée ;
  * une recette liée seulement par **dérivation** peut disparaître ; les conséquences sont moindres.

## Stockage

* Les recettes forment une **catégorie de stockage à part**, distincte des autres données transactionnelles (voir [project_resources.md](project_resources.md#pile-technique-du-mvp)) : une **base graphe**.
* **Choix de compétence assumé** : César veut construire cette base pour la présenter à la certification et développer cette compétence, même si elle n'intervient pas directement dans le projet data. Le narratif est adapté en conséquence. Le besoin, lui, est porté par la communauté (voir [Besoin exprimé](#besoin-exprimé)).

### Placement dans le narratif

* La base graphe est la **base des recettes du MVP** : elle fait partie du SI existant. César la construit réellement pour simuler le MVP.
* **Au lancement du MVP**, seule la **dérivation simple** est en place : une variante a un seul parent.
* **Pendant la bêta**, la **fusion** (dérivation à plusieurs parents) et la **composition** sont ajoutées pour répondre à l'attente exprimée par les community managers. Le modèle de la base évolue donc pendant le projet data.
* **Présence dans la certification** :

| Évaluation | Ce qui est démontré |
|---|---|
| E2 | C2 : un modèle de données de plus dans la topographie. C3 : la décision d'architecture et l'analyse CAP |
| E4 | Construction et alimentation de la base pour simuler le MVP, puis extraction vers la base modélisée en MERISE, avec la remise à plat du graphe en tables |
| E7 | Source d'alimentation du data lake (variété des données), et calculs batch sur les liens entre recettes (influences), mis à disposition des équipes IA |
* **Théorème CAP** : les recettes sont peu écrites et très lues, et l'utilisateur en cuisine doit toujours pouvoir lire sa recette. Il faut donc privilégier la **disponibilité en lecture** et accepter une cohérence à terme, tout en garantissant la cohérence de structure des liens.
* **Moteurs candidats**, à départager au bloc 2 :
  * **Neo4j Community** : le plus mûr et le plus répandu, interrogé en Cypher (proche de la norme ISO GQL). En édition libre, pas de grappe et sauvegarde à chaud limitée (à vérifier) ;
  * **Apache AGE** : extension graphe de PostgreSQL, interrogée en openCypher, qui partage le moteur des données transactionnelles. Moins mûre ; disponibilité chez un cloud français à vérifier.
* **Contrainte de la fiction** : aucun graphe managé n'est proposé par les clouds français, à notre connaissance. L'administrer revient à l'équipe Infra, déjà très chargée par la bêta.

### Esquisse de modèle

Base de discussion pour le bloc 2, antérieure à certaines décisions ci-dessus (ressemblance, versions majeur.mineur).

```
(:Recipe)-[:HAS_VERSION]->(:RecipeVersion)
(:RecipeVersion)-[:HAS_STEP {rank}]->(:Step)
(:RecipeVersion)-[:USES_INGREDIENT {quantity, unit}]->(:Ingredient)
(:RecipeVersion)-[:INCLUDES {rank, quantity, unit}]->(:RecipeVersion)
(:RecipeVersion)-[:DERIVES_FROM {kind}]->(:RecipeVersion)
```

## Points ouverts

* **Évolution pendant la bêta** : date de mise en ligne de la fusion et de la composition, équipe qui la porte (Dev et Base de données, déjà très chargées), effet sur les extractions du projet data.
* **Qualification d'une version** : qui décide qu'un changement est majeur ou mineur (l'auteur, une règle automatique, un modérateur) ?
* **Score du caractère sain** : il est « fixe dans le temps » (voir [survey_synthesis.md](survey_synthesis.md#échelle-du-caractère-sain)). Est-il rattaché à la version majeure ? Comment se calcule-t-il pour une recette composée ?
* **Calcul de la ressemblance** : méthode (analyse du texte, ingrédients communs), porteur (NLP engineer ?), seuil.
* **Suppression imposée** : une obligation légale (droit d'auteur, contenu illicite) peut exiger de supprimer une recette utilisée en composition. Comment lever le verrou ?
* **Visibilité** : peut-on dériver ou inclure une recette privée ?
* **Référentiel des ingrédients** : maître dans PostgreSQL avec une copie dans le graphe, ou maître dans le graphe ?
* **Vue mise à plat** pour la lecture (affichage, assistant, recherche) : forme et stockage.
