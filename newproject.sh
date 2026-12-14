#!/bin/bash
./newproject.sh magasin
magasin=$1
mkdir "$magasin"
mkdir "$magasin/fronted"
mkdir "$magasin/backend"
echo "# $magasin" > "$magasin/README.md"
echo "project $magasin créé."



