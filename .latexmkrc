$pdf_mode = 4;
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';
$bibtex = 'bibtex';
$makeindex = 'mendex -U %O -o %D %S';

$out_dir = ".";
$emulate_aux = 1;
$aux_dir = ".tex_intermediates";
