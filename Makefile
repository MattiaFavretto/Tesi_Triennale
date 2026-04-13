# Sposta tutti i file (incluso il PDF) in una sottocartella "out"
$out_dir = 'out';

# Opzionale: Se vuoi che il PDF venga copiato fuori dalla cartella out 
# nella cartella principale alla fine della compilazione:
$pdflatex = 'pdflatex %O %S; cp out/%D .';