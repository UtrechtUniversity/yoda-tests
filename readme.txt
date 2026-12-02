RUN FOR LOCAL UPDATED ARCHIVING AND PUBLISHING


in gitbash:
while true ; do sleep 15 ;  ./docker/run-cronjob.sh copytovault >> ../copytovault.log 2>&1 ; ./docker/run-cronjob.sh publication >> ../publication.log 2>&1 ; done