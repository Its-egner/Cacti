
# Cacti
### Cacti Monitoring Docker Container

For help visit me at http://forum.its-egner.de

Pre Built Images here: https://hub.docker.com/u/itsegner

### News

> 30.12.2026 Its running but Just with spine poller

> 27.12.2026 Just testing how its running on alpine.

> 07.12.2026: added HTTPS Support for self signed certificate

### Installation

At first clone Repo and change Directory 

```bash
git clone -b alpine-apache https://github.com/Its-egner/Cacti.git
cd Cacti
```

Edit .env File, change Passwords! and bring Container up.
```
docker compose up -d
```
Container will build and start

Do Database initialisation with
```
docker exec -ti cacti_app bash /root/init-db.sh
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

