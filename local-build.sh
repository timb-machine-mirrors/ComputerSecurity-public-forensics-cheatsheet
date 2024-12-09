#!/bin/bash

mkdir out 2>/dev/null

docker run -it --rm -v $(pwd)/files:/data/files  -v $(pwd)/out:/data/out gitlab-registry.cern.ch/computersecurity/public/tools/cheatsheet-builder:v1.0.0
