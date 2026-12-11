
# Cacti
### Cacti Monitoring Docker Container

For help visit me at http://forum.its-egner.de

Pre Built Images here: https://hub.docker.com/u/itsegner

### News

> 11.12.2026 Image also tested on arm with Debian 13

> 07.12.2026: Updated to Ubuntu 26 and added HTTPS Support for self signed certificate

### Installation

At first clone Repo and change Directory 

```bash
git clone https://github.com/Its-egner/Cacti.git
cd Cacti
```

Edit docker-compose File, change Passwords! and bring Container up.
```
docker compose up -d
```
Container will build and start

Chown the Files to
```
chown 33:33 cacti_log/ cacti_plugins/ cacti_rra/
```
Do Database initialisation with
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

