#!/bin/bash
# newproject.sh : crée les dossiers d'un projet full-stack
# utilisation : ./newproject.sh <nom-du-projet>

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

mkdir "$name" 
mkdir "$name/frontend"
mkdir "$name/backend" 
echo "# $name" > "$name/README.md" 
echo "Project $name créé."


mkdir "$name" 
for folder in frontend backend docs; do
mkdir "$name/$folder" 
touch "$name/$folder/.gitkeep" 
echo " créé : $name/$folder"
done

echo "# $name" > "$name/README.md"
echo "node_modules/" > "$name/.gitignore" 
echo ".env" >> "$name/.gitignore"

# démarrer un dépôt Git dans le nouveau projet
cd "$name" 
git init -q
git add .
git commit -q -m "Premier commit" 

echo "Projet $name créé, avec Git prêt."

for folder in frontend backend docs database; do
mkdir -p "$PROJECT/$dossier"
done 


