sconfig=/usr/local/spine/etc/spine.conf

sed -i '/DB_Database/d' $sconfig
sed -i '/DB_Host/d' $sconfig
sed -i '/DB_User/d' $sconfig
sed -i '/DB_Pass/d' $sconfig
sed -i '/Cacti_Log/d' $sconfig

echo -e "
Cacti_Log     /var/www/html/cacti/log/cacti.log
DB_Database	$CACTI_DB_NAME
DB_Host	$CACTI_DB_HOST
DB_User	$CACTI_DB_USER
DB_Pass	$CACTI_DB_PASS" >> $sconfig

deluser www-data
delgroup www-data
addgroup -S -g 33 www-data 
adduser -S -D -u 33 www-data
addgroup www-data www-data

echo -e "
date.timezone = $TZ
memory_limit = 512M
max_execution_time = 60
" >> /etc/php85/php.ini

echo -e "[client]
skip-ssl = true" >> /root/.my.cnf
