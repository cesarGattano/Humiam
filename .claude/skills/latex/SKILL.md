---
name: latex
description: Conventions LaTeX des livrables Humiam. À utiliser pour toute conversion d'un livrable Markdown en LaTeX ou PDF, toute création ou modification d'un fichier .tex de livrable, et toute modification de la classe humiam.cls ou du template.
---

# Livrables Humiam en LaTeX

## Principe

Le fond des livrables est rédigé par César en Markdown (`deliverables/blocN/evaluationN/*.md`). Le passage en LaTeX est **purement de la mise en forme** :
- convertir fidèlement le `.md` source, sans rien ajouter, retirer ni reformuler sur le fond ;
- signaler (sans corriger) toute incohérence de fond repérée pendant la conversion ;
- César reprend ensuite les formulations directement dans le `.tex`.

## Fichiers

- Classe commune (unique source du style) : `deliverables/template/latex/humiam.cls`
- Template de départ : `deliverables/template/latex/template.tex`
- Configuration de compilation : `deliverables/template/latex/.latexmkrc`
- Livrable : `deliverables/blocN/evaluationN/<name>.tex`, à côté du `.md` source
- Logos : `logo/*.svg` (sources) et leurs versions PDF `logo/*.pdf`, utilisées par la classe (LaTeX ne lit pas le SVG)

Ne jamais recopier ni redéfinir dans un livrable un réglage de style : tout changement de style se fait dans `humiam.cls`, puis se reporte dans [reference/class-api.md](reference/class-api.md).

## Démarrer un livrable

1. Copier `template.tex` dans le dossier de l'évaluation, sous le nom du livrable.
2. Créer à côté un `.latexmkrc` qui reprend celui du template et ajoute le chemin de la classe :
   ```perl
   $pdf_mode = 4;
   $pdflatex = 'lualatex %O %S';
   $aux_dir = 'build';
   ensure_path('TEXINPUTS', '../../../logo//');
   ensure_path('TEXINPUTS', '../../template/latex//');
   ```
3. Renseigner les métadonnées de la page de titre (voir [reference/class-api.md](reference/class-api.md)).
4. Remplacer le contenu de démonstration par la conversion du `.md` (voir [reference/markdown-mapping.md](reference/markdown-mapping.md)).

## Compiler

Depuis le dossier du livrable : `latexmk <name>.tex` (LuaLaTeX imposé par `.latexmkrc`). César compile aussi via LaTeX Workshop dans VSCode, qui utilise le même `.latexmkrc`. Les PDF ne sont pas versionnés.

## Accessibilité : pas de balisage PDF

Décision de César (3 décembre 2026) : les PDF LaTeX remis au jury ne sont **pas balisés** pour l'accessibilité (pas de `\DocumentMetadata`). Le balisage est incompatible avec KOMA-Script et avec plusieurs packages courants (`listings`, `caption`…). L'exigence RGAA reste valable dans le contexte métier fictif de Humiam, pas pour la mise en forme de ces PDF.

En revanche, les règles de mise en page gratuites (recommandations Valentin Haüy / Atalan - AcceDe) restent appliquées : contrastes, police sans empattement, hiérarchie des titres, textes alternatifs `alt={...}` dans les sources, aucune information portée par la seule couleur. Les documents liés à des critères d'accessibilité de la grille (C4, C5, C7, C14) sont à examiner au cas par cas avec César.

Ne pas réintroduire `\DocumentMetadata` sans l'accord de César. Les packages standard sont utilisables (`tabularx`, `xltabular`, `enumitem`, `listings`…). L'avertissement KOMA `\float@addtolists detected!`, déclenché par `listings`, est attendu et sans effet.

## Checklist avant de rendre la main

- [ ] `latexmk` compile sans erreur
- [ ] aucun `Overfull \hbox` dans `build/<name>.log`
- [ ] `pdfinfo <name>.pdf` affiche le bon titre et l'auteur
- [ ] `pdffonts <name>.pdf` : polices Fira uniquement (hors images), toutes embarquées
- [ ] chaque `\includegraphics` a une clé `alt={...}` descriptive
- [ ] tous les tableaux sont en pleine largeur (`tabularx` ou `xltabular` sur `\linewidth`)
- [ ] couleurs utilisées selon la règle de lisibilité de [reference/class-api.md](reference/class-api.md)
- [ ] typographie française : `\enquote{}` pour les guillemets, espaces insécables gérées par `babel`, pas d'espace manuelle avant `:;!?`
- [ ] contrôle visuel : `pdftoppm -r 80 -png <name>.pdf <scratchpad>/page`, puis lecture des pages
- [ ] contenu fidèle au `.md` source (rien d'ajouté ni de retiré)
