#!/bin/bash

# Se placer dans le dossier de déploiement
cd /opt/OpenIMSCore/FHoSS/deploy

# Construire dynamiquement le CLASSPATH
CLASSPATH=.:../lib/*

echo "Classpath is $CLASSPATH."

# Lancer HSS
exec java -cp "$CLASSPATH" de.fhg.fokus.hss.main.HSSContainer "$@"
