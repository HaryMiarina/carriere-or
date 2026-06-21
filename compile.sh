#!/bin/bash

echo "===================================="
echo " Compilation des classes Java"
echo "===================================="
echo

ENCODING="UTF-8"
DEST="WEB-INF/classes"
LIBS="WEB-INF/lib/ojdbc17.jar"

# Nettoyer les anciennes classes
rm -rf "$DEST/*"
mkdir -p "$DEST"

# Compiler **tous les fichiers source en une seule commande**
echo "[1] Compilation de tous les fichiers Java..."
javac -encoding "$ENCODING" -d "$DEST" -cp "$LIBS" $(find src/com -name "*.java")

if [ $? -ne 0 ]; then
    echo "❌ ERREUR lors de la compilation"
    exit 1
fi

# ---------------------------
# Déployer automatiquement dans Tomcat9
# ---------------------------
TOMCAT_WEBAPPS="../server/webapps"

echo "[2] Déploiement dans Tomcat 9..."
# Supprime l'ancien projet si existant
sudo rm -rf "$TOMCAT_WEBAPPS"
# Copie le projet compilé
sudo cp -r . "$TOMCAT_WEBAPPS"

echo
echo "===================================="
echo " ✅ Compilation et déploiement terminés avec succès"
echo "Projet disponible dans Tomcat sous : $TOMCAT_WEBAPPS"
echo "Accès via navigateur : http://localhost:8080/carriere_or/"
echo "===================================="
