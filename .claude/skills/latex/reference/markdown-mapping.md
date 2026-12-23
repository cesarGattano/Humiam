# Correspondances Markdown → LaTeX

| Markdown | LaTeX |
|---|---|
| `# Titre` (titre du `.md` source, un élément du livrable) | `\chapter{}`, précédé de `% Source: ../<fichier>.md` ; le titre du document (`\title{}`) reprend la dénomination du livrable dans le règlement |
| `## Partie` | `\section{}` |
| `### Sous-partie` | `\subsection{}` |
| niveau plus profond | `\subsubsection{}` ou `\paragraph{}` non numéroté, ou restructurer avec César |
| `## Annexes…` d'un élément | après `\appendix`, `\chapter{}` d'annexes de l'élément ; ses `###` deviennent des `\section{}` |
| `**gras**` | `\textbf{}` |
| `*italique*` | `\emph{}` |
| `` `code` `` | `\code{}` (seuls `%` et `#` s'échappent ; voir [class-api.md](class-api.md)) |
| bloc ` ```langage ` | `lstlisting` avec `language=`, `caption={}` et `label={code:…}` |
| `* élément` / `- élément` | `itemize` + `\item` |
| `1. élément` | `enumerate` + `\item` |
| `[texte](https://…)` | `\href{https://…}{texte}` |
| `[texte](fichier.md)` (lien interne) | `\ref{}` vers le chapitre correspondant, ou texte simple |
| `> citation` | `quote` |
| `"texte"` ou `« texte »` | `\enquote{texte}` |
| tableau Markdown | `tabularx` (ou `xltabular` s'il est long) sur `\linewidth`, colonnes de texte en `Y`, colonnes courtes en `l`/`c`/`r`, `booktabs`, `\tableheader` sur la ligne d'en-tête (voir [class-api.md](class-api.md)) |
| `![alt](image.png)` | `figure` + `\includegraphics[alt={alt}]{image}` + `\caption{}` |
| `---` (séparateur) | à supprimer, ou saut de chapitre selon le contexte |

## Règles

- Échapper les caractères spéciaux du texte : `&` → `\&`, `%` → `\%`, `#` → `\#`, `_` → `\_`, `$` → `\$`.
- Ne pas saisir d'espace avant `:`, `;`, `!`, `?` : `babel` l'ajoute, et une espace manuelle se cumulerait avec la sienne.
- Points de suspension : `\ldots{}`.
- Un `\label{}` (préfixes `chap:`, `sec:`, `tab:`, `fig:`) sur chaque élément référencé.
- Tableau trop long pour une page : `xltabular` sur `\linewidth`, en répétant la ligne d'en-tête sur chaque page.
