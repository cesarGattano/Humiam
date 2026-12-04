# API de la classe `humiam.cls` (v0.1)

Classe de base : KOMA-Script `scrreprt`, A4, recto, 11 pt, paragraphes séparés par une demi-ligne (`parskip=half`). Moteur : LuaLaTeX.

Marges réduites (`geometry`) : 16 mm à gauche et à droite, 14 mm en haut et en bas, en-tête et pied compris dans ces marges. Seule la page de titre garde les marges larges par défaut de KOMA-Script (31,5 mm sur les côtés, 29,7 mm en haut, 59,4 mm en bas), via `\newgeometry` / `\restoregeometry` dans `\maketitle`.

## Préambule type

```latex
\documentclass{humiam}

\title{Titre du livrable}
\shorttitle{Titre court}          % en-tête ; par défaut : \title
\author{César Gattano}
\evaluation{Évaluation E1}        % page de titre + en-tête à droite
\competences{Compétences C1 à C4} % page de titre
\docversion{0.1}                  % page de titre
\date{\today}
% \logo{fichier.pdf}              % page de titre ; par défaut : humiam_logo_stacked.pdf
% \headerlogo{fichier.pdf}        % en-tête ; par défaut : humiam_logo_horizontal.pdf
% \certification{...}             % par défaut : mention RNCP37638 / Simplon
```

Pas de `\DocumentMetadata` : les PDF ne sont pas balisés (voir [SKILL.md](../SKILL.md)). La langue du PDF (`fr-FR`) est déclarée par hyperref.

## Logos et en-tête

- **Page de titre** : logo empilé (« Humiam » au-dessus du symbole), 4 cm de haut, avec le texte alternatif « Logo Humiam ». Si le fichier est introuvable, un cadre de remplacement s'affiche.
- **En-tête** de toutes les pages sauf la page de titre, pages de chapitre comprises : logo horizontal à gauche (14 pt de haut), titre court et évaluation à droite, filet bleu.
- **Pied** : « page / total ». Le total du corps du document s'arrête avant les annexes ; dans les annexes, la numérotation redémarre en chiffres romains (i, ii…) et le total ne compte que les annexes.
- Les logos sont trouvés via `TEXINPUTS` (`ensure_path('TEXINPUTS', '../../../logo//')` dans `.latexmkrc`).
- Les PDF des logos sont générés à partir des SVG de `logo/` : après toute modification d'un SVG, régénérer le PDF correspondant (par exemple `rsvg-convert -f pdf -o logo/x.pdf logo/x.svg`, paquet `librsvg2-bin`).

## Structure

| Niveau | Commande | Numérotation | Rendu |
|---|---|---|---|
| 1 | `\chapter{}` | 1, 2… | nouvelle page, espace blanc de 3 lignes, grand numéro bleu, titre bleu, filet ocre |
| 2 | `\section{}` | 1.1 | numéro et titre bleus |
| 3 | `\subsection{}` | 1.1.1 | anthracite, gras |

Les trois niveaux figurent dans la table des matières (`\tableofcontents`), avec des entrées cliquables (titre et numéro de page, `linktoc=all`). Ne pas descendre plus bas que `\subsection`.

Annexes : `\appendix` puis des `\chapter{}` numérotés A, B…, regroupés sous l'intertitre « Annexes » dans la table des matières.

## Éléments

- **Listes** : `itemize` (puces ocre, tiret au niveau 2), `enumerate` (numéros bleus), réglées avec `enumitem` (options locales possibles, ex. `[nosep]`).
- **Tableaux** : toujours sur **toute la largeur** de la zone de texte, avec `booktabs` (`\toprule`, `\midrule`, `\bottomrule`) et `\tableheader` au début de la ligne d'en-tête (fond bleu glacier).
  - Tableau sur une page : environnement `table` avec `\caption` au-dessus, puis `\begin{tabularx}{\linewidth}{...}`.
  - Tableau long, sur plusieurs pages (grilles, matrices) : `\begin{xltabular}{\linewidth}{...}` hors flottant, avec `\caption{}\\` en première ligne, puis `\endfirsthead` / `\endhead` pour répéter l'en-tête.
  - Au moins une colonne `X` (ou `Y`, la même alignée à gauche, recommandée pour du texte) absorbe la largeur restante ; les colonnes courtes restent en `l`, `c`, `r`.
  - Coche : `\yes` (dessinée avec `pict2e`, car Fira Sans n'a pas le glyphe ✓). Ne pas saisir ✓ directement.
  - En-tête pivoté pour les colonnes étroites (matrices) : `\rothead{Ligne 1\\Ligne 2}`, en gras ; couper les intitulés longs avec `\\` pour limiter la hauteur de la ligne d'en-tête.
- **Blocs de code** : `lstlisting` (package `listings`), avec `language=...`, `caption={...}` et `label={code:...}`. Fond bleu glacier, filet ocre à gauche, Fira Mono ; mots-clés en bleu, commentaires en gris, chaînes en ocre foncé. Les commentaires du code restent en anglais.
- **Code dans le texte** : `\code{...}` (Fira Mono), utilisable partout, y compris dans les tableaux, légendes et titres. Les caractères `_ & $ ^ ~` et les accolades équilibrées s'écrivent tels quels ; seuls `%` et `#` s'échappent (`\%`, `\#`). Ne pas y mettre de commande LaTeX : une barre oblique inverse suivie d'un mot est affichée avec une espace parasite. Ne pas utiliser `\lstinline`.
- **Grilles d'entretien** :
  - Consignes à l'enquêteur (citations `>` du Markdown) : environnement `guidance` (fond bleu glacier, filet ocre à gauche, sécable sur plusieurs pages).
  - Étiquettes : `\rubric{Stockage}` → *(Stockage)* ; `\method{Tronc commun}` → **[Tronc commun]**.
  - Intertitre d'un groupe de relances (`*Titre*` seul sur sa ligne) : `\relancegroup{Titre}`, solidaire de la liste qui suit.
  - Avertissement (⚠️, absent de Fira) : `\warningsign{}`.
- **Champs remplissables** (formulaires `hyperref`) : à placer dans un environnement `Form` qui englobe les chapitres concernés. Cadre dessiné par LaTeX (visible même sans prise en charge des formulaires et à l'impression), champ transparent par-dessus ; le texte saisi s'affiche dans la police du lecteur PDF (Helvetica).
  - Cadres : liseré bleu, sans fond, pour économiser l'encre à l'impression.
  - `\notes[hauteur]` : intitulé « Notes : » et zone multiligne pleine largeur (4 cm par défaut).
  - `\notesfill` : à la place de `\pagebreak`, remplit le reste de la page avec une zone de notes, puis change de page (simple saut de page s'il reste moins de 3 cm).
  - `\inlinefield[largeur]` : champ d'une ligne (9 cm par défaut), par exemple dans l'en-tête d'une grille.
  - `checklist` : liste à puces dont chaque puce est une case à cocher (Markdown `* ☐ …`).
- **Figures** : environnement `figure`, `\includegraphics[width=..., alt={description}]{fichier}`, `\caption` en dessous.
  - Diagramme large : page paysage avec l'environnement `landscape` (`pdflscape`, page pivotée dans les lecteurs PDF), figure en `[p]`.
  - Découper une image sans créer de fichier : `trim={gauche bas droite haut}, clip`. Un PNG sans résolution déclarée compte 1 px = 1 bp.
- **Liens** : `\href{url}{texte}` (bleu) ; renvois internes `\ref` (anthracite).
- **Guillemets** : `\enquote{}`.

## Palette et règle de lisibilité

Règle de mise en page issue des recommandations Valentin Haüy / Atalan - AcceDe (contrastes), conservée bien que les PDF ne soient pas balisés.

Palette « bleu électrique et ocre doré » : le bleu domine, l'ocre est l'accent.

| Nom | Code | Usage autorisé | Contraste sur blanc |
|---|---|---|---|
| `HumiamInk` | `#24292F` | texte courant | ~14,6:1 |
| `HumiamBlue` | `#2357D9` | titres, numéros, liens, tout texte | ~6,1:1 |
| `HumiamOchre` | `#E0A458` | éléments graphiques uniquement (filets, puces, bandeaux, logo) ; fond possible sous du texte `HumiamInk` (~6,7:1) | ~2,2:1 |
| `HumiamMuted` | `#57606A` | en-tête, pied, mentions secondaires | ~6,4:1 |
| `HumiamIce` | `#EEF3FF` | fonds uniquement | — |
| `HumiamOchreDark` | `#8C5A16` | chaînes de caractères dans les blocs de code | ~5,3:1 sur `HumiamIce` |

Ne jamais écrire de texte en `HumiamOchre` sur fond blanc, quelle que soit sa taille.

## Polices

Fira Sans (corps et titres, gras = SemiBold) et Fira Mono (code), fournies avec TeX Live.
