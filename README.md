
# Cacti
### Cacti Monitoring Docker Container

For help visit me at http://forum.its-egner.de

Pre Built Images here: https://hub.docker.com/u/itsegner

### News

> 11.12.2026 Build also tested on arm with Debian 13

> 07.12.2026: Updated to Ubuntu 26 and added HTTPS Support for self signed certificate

### Installation

At first clone Repo and change Directory 

```bash
git clone https://github.com/Its-egner/Cacti.git
cd Cacti
```

Edit .env File, change Passwords! and bring Container up.
```
docker compose up -d
```
Container will build and start

Do Database initialisation and enter your MySql root Password from compose file
```
docker exec -ti cacti_app bash /var/www/html/init-db.sh
```
visit cacti <your_IP>:7070/cacti

If prompt for Login use admin admin

If you want to use Spine, enter config Path
```
/usr/local/spine/etc/spine.conf
```

If you want to migrate from nativ installation:
```bash
cp -r /var/www/html/cacti/rra/ /yourpath/Cacti/cacti_rra/
mysqldump -u cactiuser -pyourpassword cacti > cacti.sql
docker exec -i cacti_app mysql -u cacti -pyourpassword cacti < cacti.sql
```

### Update

First backup your Passwords, inside the folder do:

```bash
git pull
```

Then

```bash
docker compose build
```

Finally update the Container
```bash
docker compose up -d
```

### Install Plugins to Cacti

You can now install the following Plugins easy with Script

| Plugin | Used for |
| --- | --- |
| THold	  |      Graph based Fault Management |
| Syslog|	        Log based Fault Management |
| MacTrack|	Device Tracking and notification |
| Intropage|	Dashboarding of the main Cacti console page |
| Router Configs|	Router backup and compare functions |

```bash
docker exec -ti cacti_app bash /root/install-plugins.sh
```
### Also you can upgrade Plugins if you just run the script again

### You can now use SSL connection to Container.

### Update to Ubuntu 26

Shutdown current Container

```
cd Cacti
docker compose down
cd ..
```

```
mv Cacti/docker-compose.yml Cacti/docker-compose.bak
mv Cacti Cacti-old
git clone https://github.com/Its-egner/Cacti.git
mv Cacti-old/cacti_db Cacti/
mv Cacti-old/cacti_log Cacti/
mv Cacti-old/cacti_plugins Cacti/
mv Cacti-old/cacti_rra Cacti/

Copy your Passwords from Cacti-old//docker-compose.bak to Cacti/docker-compose.yml
cd Cacti
```

Edit docker-compose File, change Passwords! and bring Container up.
```
docker compose up -d
```

You can now use SSL connection to Container.

Just edit this in docker-compose.yml

```bash
    ports:
      - "7070:80"
```

to this 

```bash
    ports:
      - "7070:443"
```

or this 

```bash
    ports:
      - "7070:7070"
```

