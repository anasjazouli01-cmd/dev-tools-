#!/bin/bash
# save.sh : ajoute et commite toutes les notifications en une commande
# Utilisation : ./save.sh "message du commit" 

message=$1

if [ -z "$message" ]; then 
echo "Erreur : indiquez un message de commit." 
echo "Utilisation : ./save.sh \"message du commit\"" 
exit 1 
fi 

git add . 
git commit -m "$message" 
echo "Enregistré. Derniers commits :" 
git log --oneline -3


