#!/bin/sh

sleep 20;

echo "Event handler started. Monitoring "$MONITORED_SERVICE"..."

docker events --filter type=container --filter "event=start" --format '{{.Actor.Attributes.name}}'| while read -r container_name;
do
    if [ "$container_name" = "$MONITORED_SERVICE" ]; then
        echo "Restarting $TARGET_SERVICE"
        docker restart "$TARGET_SERVICE"
        echo "DONE"
    fi
done