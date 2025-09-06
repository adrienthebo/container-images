set dotenv-load
set dotenv-required

arch := "arm64"
buildcmd := "docker"

build image:
  cd {{image}} \
    && {{buildcmd}} build -t $REGISTRY/{{image}}:$TAG \
      --build-arg=FEDORA_VERSION=$FEDORA_VERSION .
