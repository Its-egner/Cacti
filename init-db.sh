echo "Enter mysql Root Password for Setting up Database"
read -p "Enter Root Password: " mysqlroot

checkdb=$(mariadb -u root -p$mysqlroot -h $CACTI_DB_HOST -e "SHOW TABLES FROM $CACTI_DB_NAME;" | grep "^.*$" -c)

if [ $checkdb == "0" ];then

        echo "DB is empty"
        echo "Import Cacti template"
        mariadb -h $CACTI_DB_HOST -uroot -p$mysqlroot $CACTI_DB_NAME < /var/www/html/cacti/cacti.sql
        mariadb -h $CACTI_DB_HOST -uroot -p$mysqlroot -e "GRANT SELECT ON mysql.time_zone_name TO $CACTI_DB_USER"
        mariadb -h $CACTI_DB_HOST -u root -p$mysqlroot mysql < /root/timezone.sql
        echo "Cacti Template imported"
else
        echo "DB not empty, aborting!"
fi
