#!/bin/bash
# newproject.sh : crée les dossiers d'un projet full-stack
# utilisation : ./newproject.sh <nom-du-projet>

name=$1

mkdir "$name"
mkdir "$name/frontend"
mkdir "$name/backend"
echo "# $name" > "$name/README.md"

echo "project $name créé."




