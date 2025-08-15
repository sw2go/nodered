Docker
------
run docker desktop and login with sw2go
open command prompt and cd to ./Docker in this repo

docker build . -t sw2go/nodered                           ... build local image   
docker run -it -p 1880:1880 --name mynored sw2go/nodered  ... create & run local container
Ctrl C                                                    ... to stop 
docker image push sw2go/nodered                           ... push to dockerhub           

docker start mynored                  ... rerun container            
docker stop  mynored                  ... stop  container            
docker rm    mynored                  ... remove container  

docker exec -it mynored sh            ... bash into running local container


Azure
-----

https://portal.azure.com and login with ...@outlook.com account

Deployment

- Container type:          Single Container
- Registry source:         Docker Hub
- Repository access:       Public
- Full Image Name and Tag: sw2go/nodered:latest
- Startup file or command: <empty>

Settings

- Set the environment variables


Environment variables
---------------------

WEBSITES_ENABLE_APP_SERVICE_STORAGE   ... true (to persist /home in azure app service)

NODERED_CREDENTIAL_SECRET             ... key to encrypt secrets (once defined do not change)

NODERED_ADMIN_PW_HASH                 ... Passwort-Hash
NODERED_USER_PW_HASH                  ... Passwort-Hash


How to create a Password-Hash (for use in environment variables or directly in Docker/settings.json)
-----------------------------
Container lokal starten
cd /usr/src/node-red
node -e "console.log(require('bcryptjs').hashSync(process.argv[1], 8));" your-password-here


Node-RED
--------

After initial setup in Azure or when running locally login as admin
and Import a file from ./Flows 
if some nodes already exist select "view nodes ..." and if the existing ones are only config nodes leave them unchecked and just "Import selected"
check if connection credentials are set i.e. to HiveMQ
When exporting select "all flows"




