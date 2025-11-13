#!/usr/bin/env bash
# guessinggame.sh
# Programme : Deviner le nombre de fichiers dans le répertoire courant

function ask_guess {
    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
    read guess
}

# Obtenir le nombre de fichiers dans le répertoire courant
file_count=$(ls -1 | wc -l)

# Boucle principale
while true
do
    ask_guess

    if [[ $guess -eq $file_count ]]
    then
        echo "Félicitations 🎉 ! Vous avez trouvé le bon nombre de fichiers."
        break
    elif [[ $guess -lt $file_count ]]
    then
        echo "Trop bas ! Essayez encore."
    else
        echo "Trop haut ! Essayez encore."
    fi
done
