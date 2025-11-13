# makefile pour générer automatiquement README.md

README.md: guessinggame.sh
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "## Date et heure d'exécution du makefile" >> README.md
	date >> README.md
	echo "" >> README.md
	echo "## Nombre de lignes de code dans guessinggame.sh" >> README.md
	wc -l < guessinggame.sh >> README.md
	echo "" >> README.md
	echo "## Description" >> README.md
	echo "Ce projet contient un jeu Bash où l'utilisateur doit deviner le nombre de fichiers dans le répertoire actuel." >> README.md

clean:
	rm -f README.md
