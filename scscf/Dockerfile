FROM debian:12
LABEL maintainer="Yan Grunenberger <yan@grunenberger.net>"
ENV DEBIAN_FRONTEND=noninteractive

# Installer tous les paquets nécessaires
RUN apt-get update && apt-get -y upgrade \
    && apt-get install -y git gcc flex bison libmariadb-dev libmariadb-dev-compat make libssl-dev \
       libcurl4-openssl-dev libxml2-dev libpcre3-dev mariadb-client ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Préparer le dossier pour Kamailio
RUN mkdir -p /usr/local/src/kamailio-4.3
WORKDIR /usr/local/src/kamailio-4.3

# Cloner Kamailio 4.3 depuis GitHub
RUN git clone --depth 1 --branch 4.3 https://github.com/kamailio/kamailio.git kamailio-src

# PATCH MySQL dans le répertoire racine du dépôt cloné
WORKDIR /usr/local/src/kamailio-4.3/kamailio-src
RUN sed -i 's/ptr->con->reconnect = 1;//g' modules/db_mysql/km_my_con.c \
    && sed -i 's/ptr->con->reconnect = 0;//g' modules/db_mysql/km_my_con.c || true

# Générer le Makefile
RUN make cfg

# Supprimer les modules problématiques pour éviter les erreurs de compilation
RUN rm -rf modules/corex modules/sipcapture modules/siptrace modules/siputils modules/sms

# Compiler Kamailio avec les modules S-CSCF nécessaires
RUN make include_modules="db_mysql presence ims_usrloc_pcscf ims_registrar_pcscf ims_auth ims_charging ims_icscf ims_isc ims_qos ims_registrar_scscf ims_usrloc_scscf dialog_ng cdp cdp_avp" \
    && make install

# Copier le fichier de configuration S-CSCF depuis le dossier config
COPY config/kamailio-scscf.cfg /usr/local/etc/kamailio/kamailio-scscf.cfg

# Commande de démarrage
ENTRYPOINT ["/usr/local/sbin/kamailio","-f","/usr/local/etc/kamailio/kamailio-scscf.cfg","-D"]
