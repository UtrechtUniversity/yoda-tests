


# Setup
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
