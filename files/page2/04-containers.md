# Verifying docker containers

```bash-console
$ docker ps #identify container
$ export CONTAINER_ID=001122aabbcc
```

### Export full container:

```bash-console
$ TODAY=$(date +'%Y-%m-%d')
$ docker commit "$CONTAINER_ID" evidences-$TODAY
$ docker save image evidences-$TODAY -o evidences-$TODAY.tar
```

### Use trivy to scan the container:

```bash-console
$ trivy image evidences-$TODAY
```

### Go to last layer of modifications:

```bash-console
root# cd $(docker inspect --format='{{.GraphDriver.Data.UpperDir}}' "$CONTAINER_ID")
```

### Run a debug sidecar (eg using cern/alma9-base)

```bash-console
$ docker run -it --rm --pid=container:$CONTAINER_ID --net=container:$CONTAINER_ID   -v $(docker inspect --format='{{.GraphDriver.Data.MergedDir}}' $CONTAINER_ID):/container  --privileged cern/alma9-base
```

### Check container attributes from filesystem (example)

```bash-console
$ jq '{"file":input_filename, "name":.Name, "running":.State.Running, "log":.LogPath , "Image":.Config.Image, "Net": .NetworkSettings.Ports}'  /var/lib/docker/containers/*/config.v2.json | jq -s
````
