#!/bin/bash

# Brings the MD results from a remote machine to $BACKUPFOLDER/<machine>.
# Set REMOTE (an ssh host alias, e.g. csuc, lavandula, lapalma) and
# REMOTE_SCRATCH (the $SCRATCHDIR used on that machine), e.g.:
#     REMOTE=csuc REMOTE_SCRATCH=/home/<user>/scratch bash rsync_output.sh

if [ -z "${BACKUPFOLDER}" ]
then
    echo "You should define the \$BACKUPFOLDER variable before runnning the script"
    exit
fi

REMOTE=${REMOTE:-csuc}
REMOTE_SCRATCH=${REMOTE_SCRATCH:-/home/<user>/scratch}

# examples of other machines used in this work:
#    rsync -Pchav --stats lavandula:/home/<user>/scratch/ $BACKUPFOLDER/lavandula
#    rsync -Pchav --stats lapalma:/storage/scratch/<project>/<user>/ $BACKUPFOLDER/lapalma

echo "############### rsyncing $REMOTE ####################"
rsync -Pchav --stats $REMOTE:$REMOTE_SCRATCH/ $BACKUPFOLDER/$REMOTE
