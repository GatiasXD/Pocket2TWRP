#!/bin/bash
# Corre DENTRO de un contenedor ubuntu:18.04 con el repo montado en /work
set -ex
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y git curl ca-certificates python python3 openjdk-8-jdk bc bison build-essential flex \
  g++-multilib gcc-multilib gperf lib32ncurses5-dev lib32z1-dev libc6-dev-i386 libncurses5-dev libssl-dev \
  libxml2-utils lzop pngcrush rsync schedtool squashfs-tools unzip xsltproc zip zlib1g-dev ccache \
  x11proto-core-dev libx11-dev libgl1-mesa-dev
curl -sSL https://storage.googleapis.com/git-repo-downloads/repo -o /usr/local/bin/repo
chmod +x /usr/local/bin/repo
git config --global user.email "ci@example.com"; git config --global user.name "ci"
git config --global color.ui false
mkdir -p /twrp && cd /twrp
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-5.1 < /dev/null
repo sync -c -j4 --force-sync --no-clone-bundle --no-tags
mkdir -p device/samsung/pocket23g
cp -r /work/device/samsung/pocket23g/. device/samsung/pocket23g/
export ALLOW_MISSING_DEPENDENCIES=true LC_ALL=C
set +x; source build/envsetup.sh; set -x
lunch omni_pocket23g-eng
mka recoveryimage -j$(nproc)
OUT=out/target/product/pocket23g
ls -l $OUT/recovery.img
mkdir -p /work/out
cp $OUT/recovery.img /work/out/recovery.img
cd /work/out
tar -H ustar -c recovery.img > twrp-pocket23g.tar
md5sum -t twrp-pocket23g.tar >> twrp-pocket23g.tar
mv twrp-pocket23g.tar twrp-pocket23g.tar.md5
