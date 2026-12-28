# Configuration de latexmk : la commande « latexmk » suffit pour tout compiler
# (LaTeX, bibliographie, index, puis autant de passes que nécessaire).
#
#   latexmk        produit memoire.pdf
#   latexmk -pvc   recompile à chaque enregistrement
#   latexmk -c     supprime les fichiers intermédiaires

@default_files = ('memoire.tex');
$pdf_mode = 1;                 # pdfLaTeX
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$bibtex_use = 2;               # latexmk -c supprime aussi le .bbl
$clean_ext = 'run.xml synctex.gz lol ilg';
