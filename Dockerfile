# Introducing the dockerfile
FROM ubuntu:26.04 AS build

ARG DEBIAN_FRONTEND=noninteractive

RUN apt update && \
    apt upgrade -y && \
    apt install -y  locales git build-essential autoconf automake dos2unix gzip help2man m4 make wget libtool libsnmp-dev libmariadb-dev libmariadb-dev-compat libmariadb-dev

# Set the locale
RUN sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen && \
    locale-gen
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8
ENV COMPOSER_ALLOW_SUPERUS=1

WORKDIR /root/
RUN git clone -b develop https://github.com/Cacti/spine.git
RUN cd /root/spine && libtoolize --force && aclocal && autoheader && automake --force-missing --add-missing && autoconf && ./configure --enable-warnings && make clean && make && make install && cp /usr/local/spine/etc/spine.conf.dist /usr/local/spine/etc/spine.conf

FROM ubuntu:26.04 AS final
COPY --from=build /usr/local/spine/ /usr/local/spine/
#COPY --from=build /usr/lib/x86_64-linux-gnu/libmariadb.so.3 /usr/lib/x86_64-linux-gnu/libmariadb.so.3

RUN chown root /usr/local/spine/bin/spine && chmod u+s /usr/local/spine/bin/spine

LABEL maintainer="admin@its-egner.de"
LABEL version="1.3"
LABEL description="Docker container for Cacti Monitoring"

# set environment variables
ARG CACTI_DB_HOST
ARG CACTI_DB_USER
ARG CACTI_DB_PASS
ARG CACTI_DB_NAME

ARG TZ
ENV TZ=$TZ
ENV CACTI_DB_HOST=$CACTI_DB_HOST
ENV CACTI_DB_USER=$CACTI_DB_USER
ENV CACTI_DB_PASS=$CACTI_DB_PASS
ENV CACTI_DB_NAME=$CACTI_DB_NAME

# ensure apt will not ask for things interactively
ARG DEBIAN_FRONTEND=noninteractive

# update & install base packages
RUN apt update && \
    apt upgrade -y && \
    apt install -y  cron \
                    supervisor \
                    curl \
                    wget \
                    unzip \
                    vim \
                    vim-tiny \
                    snmp \
                    openssl \
                    iproute2 \
                    iputils-ping \
                    fping \
                    #git \
                    libapache2-mod-php \
                    php-cli \
                    php-mysql \
                    php-gd \
                    php-json \
                    php-bcmath \
                    php-mbstring \
                    php-curl \
                    php-apcu \
                    php-pear \
                    php-net-socket \
                    php-intl \
                    php-memcache \
                    php-pspell \
                    php-tidy \
                    php-xmlrpc \
                    php-snmp \
                    php-gmp \
                    php-xml \
                    php-common \
                    php-ldap \
                    php-sqlite3 \
                    composer \
                    nodejs \
                    npm \
                    mariadb-client \
                    rrdtool \
                    apache2 \
                    locales \
                    libmariadb3  

# Set the locale
RUN sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen && \
    locale-gen
ENV LANG=en_US.UTF-8  
ENV LANGUAGE=en_US:en  
ENV LC_ALL=en_US.UTF-8  


RUN rm -f /etc/apache2/sites-available/* \
       /etc/cron.d/* \
       /etc/cron.hourly/* \
       /etc/cron.daily/* \
       /etc/cron.weekly/* \
       /etc/cron.monthly/* \
       /etc/logrotate.d/* \
       /etc/supervisord/conf.d/* && \
    rm -fr /var/log/* && \
    mkdir /var/log/apache2

WORKDIR /var/www/html

#RUN git clone -b develop https://github.com/Cacti/cacti.git
#RUN chown -R www-data:www-data /var/www/html/cacti && cp /var/www/html/cacti/include/config.php.dist /var/www/html/cacti/include/config.php

RUN wget https://github.com/Cacti/cacti/archive/refs/heads/develop.zip && unzip develop.zip && mv cacti-develop cacti && rm -f develop.zip  && chown -R www-data:www-data /var/www/html/cacti && cp /var/www/html/cacti/include/config.php.dist /var/www/html/cacti/include/config.php

RUN cd /var/www/html/cacti && composer install && npm install

COPY init-db.sh /var/www/html/init-db.sh
COPY cacti-init.sh /root/cacti-init.sh
COPY bashrc /root/.bashrc
COPY timezone.sql  /var/www/html/cacti/timezone.sql
COPY cacti-cron.conf  /etc/cron.d/cacti-poller
COPY supervisord.conf /etc/supervisord.conf
COPY cacti-web.conf /etc/apache2/sites-available/000-default.conf


RUN chmod 700 /var/www/html/init-db.sh && chmod a+x /root/cacti-init.sh && chmod 644 /var/www/html/cacti/timezone.sql && chmod 644 /etc/cron.d/cacti-poller && a2enmod php8.5 && \
    a2enmod rewrite && a2enmod ssl && \
    chmod 644 /etc/apache2/sites-available/000-default.conf

COPY supervisord.conf /etc/supervisord.conf
ENTRYPOINT [ "/usr/bin/supervisord", "-c", "/etc/supervisord.conf" ]

# expose tcp port
EXPOSE 80/tcp
EXPOSE 443/tcp
EXPOSE 7070/tcp
