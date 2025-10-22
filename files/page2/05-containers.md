# Verifying docker containers

```bash-console
host1$ docker ps #identify container
host1$ export CONTAINER_ID=001122aabbcc
```

### Export full container:

```bash-console
host1$ TODAY=$(date +'%Y-%m-%d')
host1$ docker commit "$CONTAINER_ID" evidence-$TODAY
host1$ docker save image evidence-$TODAY -o evidence-$TODAY.tar
```

### Use trivy to scan the container:

```bash-console
for1$ trivy image evidence-$TODAY
```

### Go to last layer of modifications:

```bash-console
host1# cd $(docker inspect --format='{{.GraphDriver.Data.UpperDir}}' "$CONTAINER_ID")
```

### Run a debug sidecar (eg using cern/alma9-base)

```bash-console
host1$ docker run -it --rm --pid=container:$CONTAINER_ID --net=container:$CONTAINER_ID   -v $(docker inspect --format='{{.GraphDriver.Data.MergedDir}}' $CONTAINER_ID):/container  --privileged cern/alma9-base
```

### Check container attributes from filesystem (example)

```bash-console
host1$ jq '{"file":input_filename, "name":.Name, "running":.State.Running, "log":.LogPath , "Image":.Config.Image, "Net": .NetworkSettings.Ports}'  /var/lib/docker/containers/*/config.v2.json | jq -s
````
