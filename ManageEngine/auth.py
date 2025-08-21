import urllib.parse
import os
from pathlib import Path
from dotenv import load_dotenv

# Carrega variáveis do arquivo keys.env (no mesmo diretório deste script)
load_dotenv(dotenv_path=Path(__file__).with_name('keys.env'))
client_id_env = os.getenv("CLIENT_ID")
client_secret_env = os.getenv("CLIENT_SECRET")

# Grant Token

"""
https://accounts.zoho.com/oauth/v2/auth?scope={scope}&
client_id={client_id}&
response_type=code&
access_type={offline or online}&
redirect_uri={redirect_uri}

ZohoAccounts -> https://accounts.zoho.com	
"""

base_url = 'https://accounts.zoho.com/oauth/v2/auth'
callback = 'http://localhost:8000/callback'

def build_grant_token():
    params = {
        "scope":"DesktopCentralCloud.Inventory.READ",
        "response_type" : "code",
        "client_id" : client_id_env,
        "access_type":'offline',
        "rediect_uri" : callback,
    }
    url = f"{base_url}?{urllib.parse.urlencode(params)}"
    return url

# Acces Token

"""
<https://accounts.zoho.com/oauth/v2/token>
?code=1000.****************************f160
&grant_type=authorization_code
&client_id=1000.R2Z0W*********************Q5EN
&client_secret=39c**********************************921b
&redirect_uri=https://zylkerapps.com/oauth2callback
&scope=DesktopCentralCloud.Common.READ,DesktopCentralCloud.Common.Update
"""

def build_acces_token():
    params ={
        "code":''
    }
    pass