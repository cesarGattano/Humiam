# latexmk configuration for Humiam deliverables
# Always build with LuaLaTeX, even if a recipe passes -pdf (LaTeX Workshop default)
$pdf_mode = 4;
$pdflatex = 'lualatex %O %S';
# Keep intermediate files out of the source folder; the PDF stays next to the .tex
$aux_dir = 'build';
# Logos (PDF versions of logo/*.svg) at the repository root
ensure_path('TEXINPUTS', '../../../../logo//');
# Common Humiam class
ensure_path('TEXINPUTS', '../../../template/latex//');
