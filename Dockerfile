# Introducing the dockerfile
FROM alpine AS build

RUN apk upgrade --no-cache && \
    apk add git build-base autoconf automake dos2unix gzip help2man m4 make wget libtool net-snmp-dev mariadb-dev

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

WORKDIR /root/
RUN git clone -b 1.2.x --depth 1 https://github.com/Cacti/spine.git
RUN cd /root/spine && libtoolize --force && aclocal && autoheader && automake --force-missing --add-missing && autoconf && \
    ./configure --enable-warnings && make clean && make && make install && cp /usr/local/spine/etc/spine.conf.dist /usr/local/spine/etc/spine.conf

FROM alpine AS final
COPY --from=build /usr/local/spine/ /usr/local/spine/

RUN chown root /usr/local/spine/bin/spine && chmod u+s /usr/local/spine/bin/spine

LABEL maintainer="admin@its-egner.de"
LABEL version="1.2.32"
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

ENV ENV=/root/.bashrc
ENV MARIADB_TLS_DISABLE_PEER_VERIFICATION=1

# update & install base packages
RUN apk upgrade --no-cache && \
    apk add supervisor \
	curl \
	wget \
	unzip \
	vim \
	net-snmp \
	net-snmp-tools \
	sudo \
	iproute2 \
	fping \
	iputils-ping \
	mariadb-client \
	php-apache2 \
	php-cli \
	php-pdo_mysql \
	php-snmp \
	php-sockets \
	php-posix \
	php-pcntl \
	php-ctype \
	php-json \
	php-snmp \
	php-xml \
	php-mbstring \
	php-gd \
	php-gmp \
	php-zip \
	php-ldap \
	php-intl \
	php-curl \
	php-sqlite3 \
	php-pdo_sqlite \
	php-session \
	php-simplexml \
	php-gettext \
	mariadb-connector-c \
	rsyslog \
	rsyslog-mysql \
	rsyslog \
	rsyslog-mysql \
	perl \
	apache2 \
	apache2-ssl \
	rrdtool

# Set the locale

ENV LANG=en_US.UTF-8  
ENV LANGUAGE=en_US:en  
ENV LC_ALL=en_US.UTF-8  

RUN mkdir -p /var/www/html
WORKDIR /var/www/html

RUN adduser -S -D -G www-data -u 82 www-data

RUN wget https://github.com/Cacti/cacti/archive/refs/heads/1.2.x.zip && unzip 1.2.x.zip && mv cacti-1.2.x cacti && rm -f 1.2.x.zip
RUN chown -R www-data:www-data /var/www/html/cacti && cp /var/www/html/cacti/include/config.php.dist /var/www/html/cacti/include/config.php

COPY init-db.sh /root/init-db.sh
COPY cacti-init.sh /root/cacti-init.sh
COPY bashrc /root/.bashrc
COPY install-plugins.sh /root/install-plugins.sh
COPY timezone.sql  /root/timezone.sql
COPY supervisord.conf /etc/supervisord.conf
COPY cacti-cron.conf  /etc/crontabs/root
COPY cacti-web.conf /etc/apache2/conf.d/cacti-web.conf


RUN chmod 700 /root/init-db.sh /root/install-plugins.sh && chmod a+x /root/cacti-init.sh && chmod 644 /root/timezone.sql && chmod 644 /etc/apache2/conf.d/cacti-web.conf

ENTRYPOINT [ "/usr/bin/supervisord", "-c", "/etc/supervisord.conf" ]

# expose tcp port
EXPOSE 80/tcp
EXPOSE 443/tcp
EXPOSE 514/udp
EXPOSE 7070/tcp
