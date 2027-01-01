if [ -d /var/www/html/cacti/plugins/syslog ]; then

	printf 'Syslog is already installed.'
	printf 'Do you want to upgrade Syslog? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		mv syslog backup_syslog
		wget https://github.com/Cacti/plugin_syslog/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_syslog-develop syslog
		cp backup_syslog/config.php syslog/config.php
		chown -R 33:33 syslog
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=syslog --upgrade
	fi
else
	printf 'Do you want to install Syslog? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		wget https://github.com/Cacti/plugin_syslog/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_syslog-develop syslog
		cp syslog/config.php.dist syslog/config.php
		chown -R 33:33 syslog
		sed -i "s/hostname = 'localhost'/hostname = \'$CACTI_DB_HOST\'/g" /var/www/html/cacti/plugins/syslog/config.php
		sed -i "s/username = 'cactiuser'/username = \'$CACTI_DB_USER\'/g" /var/www/html/cacti/plugins/syslog/config.php
		sed -i "s/password = 'cactiuser'/password = \'$CACTI_DB_PASS\'/g" /var/www/html/cacti/plugins/syslog/config.php
		echo ""
		echo "You have to install and enable Syslog in GUI ! - Configuration -> Plugins"
		echo ""
		#sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=syslog --install --enable
	fi
fi

if [ -d /var/www/html/cacti/plugins/thold ]; then

	printf 'Thold is already installed.'
	printf 'Do you want to upgrade Thold? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		mv thold backup_thold
		wget https://github.com/Cacti/plugin_thold/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_thold-develop thold
		chown -R 33:33 thold
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=thold --upgrade
	fi
else
	printf 'Do you want to install Thold? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		wget https://github.com/Cacti/plugin_thold/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_thold-develop thold
		chown -R 33:33 thold
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=thold --install --enable
	fi
fi

if [ -d /var/www/html/cacti/plugins/intropage ]; then

	printf 'Intropage is already installed.'
	printf 'Do you want to upgrade Intropage? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		mv intropage backup_intropage
		wget https://github.com/Cacti/plugin_intropage/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_intropage-develop intropage
		chown -R 33:33 intropage
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=intropage --upgrade
	fi
else
	printf 'Do you want to install Intropage? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		wget https://github.com/Cacti/plugin_intropage/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_intropage-develop intropage
		chown -R 33:33 intropage
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=intropage --install --enable
	fi
fi

if [ -d /var/www/html/cacti/plugins/mactrack ]; then

	printf 'Mactrack is already installed.'
	printf 'Do you want to upgrade Mactrack? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		mv mactrack backup_mactrack
		wget https://github.com/Cacti/plugin_mactrack/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_mactrack-develop mactrack
		chown -R 33:33 mactrack
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=mactrack --upgrade
	fi
else
	printf 'Do you want to install Mactrack? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		wget https://github.com/Cacti/plugin_mactrack/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_mactrack-develop mactrack
		chown -R 33:33 mactrack
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=mactrack --install --enable
	fi
fi

if [ -d /var/www/html/cacti/plugins/routerconfigs ]; then

	printf 'Routerconfigs is already installed.'
	printf 'Do you want to upgrade Routerconfigs? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		mv routerconfigs backup_routerconfigs
		wget https://github.com/Cacti/plugin_routerconfigs/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_routerconfigs-develop routerconfigs
		chown -R 33:33 routerconfigs
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=routerconfigs --upgrade
	fi
else
	printf 'Do you want to install Mactrack? (y/n)? '
	read answer
	if [ "$answer" != "${answer#[Yy]}" ] ;then
		cd /var/www/html/cacti/plugins
		wget https://github.com/Cacti/plugin_routerconfigs/archive/refs/heads/develop.zip
		unzip develop.zip
		rm -f develop.zip
		mv plugin_routerconfigs-develop routerconfigs
		chown -R 33:33 routerconfigs
		sudo -u www-data php /var/www/html/cacti/cli/plugin_manage.php --plugin=routerconfigs --install --enable
	fi
fi
