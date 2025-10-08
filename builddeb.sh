#!/bin/bash

mkdir -p deb/DEBIAN
mkdir -p deb/usr/local/bin

cp ./minio deb/usr/local/bin/

cat <<EOF > deb/DEBIAN/control
Package: minio
Version: 2022-08-08T18-34-09Z-freeipa-nested-groups
Maintainer: nsmirnov
Architecture: amd64
Description: MinIO High Performance Object Storage
EOF

dpkg-deb --build deb
mv ./deb.deb ./minio.deb
