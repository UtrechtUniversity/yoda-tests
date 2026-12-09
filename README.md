# Setup

## Install
```bash
git clone git@github.com:UtrechtUniversity/yoda-tests.git

python3 -m venv venv
. venv/bin/activate

python3 -m pip install -r requirements.txt
```

Install latest gecko driver
https://github.com/mozilla/geckodriver/releases

## Commandline

## Code IDE
Recommend this extension
https://marketplace.visualstudio.com/items?itemName=d-biehl.robotcode

## Against docker
in gitbash:
while true ; do sleep 15 ;  ./docker/run-cronjob.sh copytovault >> ../copytovault.log 2>&1 ; ./docker/run-cronjob.sh publication >> ../publication.log 2>&1 ; done

# Running
``` bash
robot Tests/yoda.robot
```
