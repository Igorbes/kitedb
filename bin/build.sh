#!/usr/bin/env bash
set -e
export M2_HOME=/mnt/data/java/apache-maven-3.9.16_sonatype
export PATH=$PATH:/mnt/data/java/apache-maven-3.9.16_sonatype/bin
export JAVA_HOME=/mnt/data/java/jdk-11.0.0.2/

echo 'Build latest KiteDB'
cd ..
TAG="$(git describe --abbrev=0 --tags)"
echo $TAG
git checkout tags/$TAG
mvn package
git checkout master

cd target
JAR="$(find *.jar)"
echo $JAR
##scp -i F:/keys/selectel-production.pem -vvv  $JAR centos@46.148.230.34:/opt/cherokeesoft/save-service/

echo "Complete build KiteDB $JAR"
exit 0