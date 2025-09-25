# Utiliser une image OpenJDK 8 accessible
FROM eclipse-temurin:8-jdk

LABEL maintainer="Yan Grunenberger <yan@grunenberger.net>"

ENV DEBIAN_FRONTEND=noninteractive
ENV JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8

# Configurer les dépôts Debian archivés pour Buster (au cas où)
RUN sed -i 's|deb http://deb.debian.org/debian buster main|deb http://archive.debian.org/debian buster main|' /etc/apt/sources.list \
 && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until

# Installer les dépendances nécessaires pour compiler FHoSS
RUN apt-get update && apt-get install -y \
    ant ca-certificates wget libxerces2-java \
    && rm -rf /var/lib/apt/lists/*

# Détecter dynamiquement JAVA_HOME
RUN export JAVA_HOME=$(dirname $(dirname $(readlink -f $(which java)))) \
 && echo "JAVA_HOME=$JAVA_HOME" >> /etc/environment

# Créer le répertoire de travail
RUN mkdir -p /opt/OpenIMSCore
WORKDIR /opt/OpenIMSCore

# Copier FHoSS localement
COPY FHoSS /opt/OpenIMSCore/FHoSS

WORKDIR /opt/OpenIMSCore/FHoSS

# Compiler et déployer FHoSS
RUN ant -Dfile.encoding=UTF-8 compile deploy

# Copier le script run.sh
COPY root/run.sh /root/run.sh
RUN chmod +x /root/run.sh

# Lancer HSS au démarrage
ENTRYPOINT ["/root/run.sh"]

