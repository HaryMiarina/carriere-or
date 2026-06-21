#!/bin/bash

echo "===================================="
echo " Compilation des classes Java"
echo "===================================="
echo
APP_NAME="carriere-or"
ENCODING="UTF-8"
DEST="WEB-INF/classes"
LIBS="WEB-INF/lib/*"
BUILD_DIR="build"
TOMCAT_WEBAPPS="../server/webapps"

# Nettoyer les anciennes classes
rm -rf "$DEST"/*
mkdir -p "$DEST"

# Compiler **tous les fichiers source en une seule commande**
echo "[1] Compilation de tous les fichiers Java..."
javac -encoding "$ENCODING" -d "$DEST" -cp "$LIBS" $(find src -name "*.java")

if [ $? -ne 0 ]; then
    echo "❌ ERREUR lors de la compilation"
    exit 1
fi

# Nettoyage et création du répertoire temporaire
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

# Copier les fichiers web (web.xml, JSP, etc.)
cp -r WEB-INF "$BUILD_DIR/"
cp *.jsp "$BUILD_DIR/" 2>/dev/null || true

# Copier les assets (css, js, images, pages, etc.) depuis src/main/webapp/
if [ -d "src/main/webapp" ]; then
    cp -r src/main/webapp/* "$BUILD_DIR/" 2>/dev/null || true
fi

# Générer le fichier .war dans le dossier build
cd "$BUILD_DIR" || exit
jar -cvf "$APP_NAME.war" *
cd ..

# Déploiement dans Tomcat
cp -f "$BUILD_DIR/$APP_NAME.war" "$TOMCAT_WEBAPPS/"

echo
echo "===================================="
echo " ✅ Compilation et génération du WAR terminées avec succès"
echo "Fichier généré : $BUILD_DIR/$APP_NAME.war"
echo "Accès via navigateur : http://localhost:8080/carriere-or/"
echo "===================================="
