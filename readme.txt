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

If additional nodes are required, add them to the packages.json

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
run container locally
cd /usr/src/node-red
node -e "console.log(require('bcryptjs').hashSync(process.argv[1], 8));" your-password-here


Node-RED
--------

After initial setup in Azure or when running locally
- login as admin
- import a file from ./Flows 
- if some nodes already exist select "view nodes ..." and if the existing ones are only config nodes leave them unchecked and just "Import selected"
- check if connection credentials are set i.e. to HiveMQ
- When exporting select "all flows"


GSheet-Node usage
-----------------
1. Create a Google Cloud Project
- Go to the Google Cloud Console.
- Click “Select Project” → “New Project” → give it a name → click “Create”.
2. Enable Required APIs
- In the left sidebar, go to “APIs & Services” → “Library”.
- Search for and enable:
- Google Sheets API
- Google Drive API (needed for file access)
3. Create a Service Account
- Go to “APIs & Services” → “Credentials”.
- Click “Create Credentials” → “Service Account”.
- Fill in a name (e.g., node-red-sheets-bot) and description.
- Click “Create and Continue”.
- Assign a role like Editor (or just skip if you’ll manage permissions manually).
- Click “Done”.
4. Generate a JSON Key
- In the Service Accounts list, click your new account.
- Go to the “Keys” tab → click “Add Key” → “Create new key”.
- Choose JSON → click Create.
- Download the JSON file — this is your credentials file.
5. Share the Google Sheet with the Service Account
- Open your Google Sheet.
- Click “Share”.
- Paste the service account’s email address (found in the JSON file, usually like your-bot@your-project.iam.gserviceaccount.com).
- Give it Editor access.

- In Node-RED create a GSheet Node (requires "node-red-contrib-google-sheets" in package.json)
  Creds:  Paste the content of the JSON Key file (with the Google Service-Account Credentials)
  Method: Append Row
  SpreadsheetID: see url-segment after https://docs.google.com/spreadsheets/d/
  Cells: Name of the Spreadsheet-Tab and first cell to start from: i.e. Sheet1!A1
- In Node-RED create a Function Node to write to the GSheet Node
  Sample to log the incoming payload to Sheet with 2 columns: 
  msg.payload = [ new Date().toISOString(), msg.payload ];
  return msg;
   
