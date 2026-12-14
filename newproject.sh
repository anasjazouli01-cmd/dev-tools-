#!/bin/bash
# newproject.sh : crée les dossiers d'un projet full-stack
# utilisation : ./newproject.sh <nom-du-projet>

name=$1

mkdir "$name"
mkdir "$name/frontend"
mkdir "$name/backend"
echo "# $name" > "$name/README.md"

echo "project $name créé."

name=$1
if [ -z "$name" ]; then
echo "Erreur : indiquez un nom de projet."
echo "Utilisation : ./newproject.sh <nom-du-projet>"
exit 1
fi 
if [ -d "$name" ]; then 
echo "Erreur : le dossier $name existe déjà."
exit 1 
fi




