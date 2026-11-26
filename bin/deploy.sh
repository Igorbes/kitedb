#!/usr/bin/env bash
set -e
export M2_HOME=/mnt/data/java/apache-maven-3.9.16_sonatype
export PATH=$PATH:/mnt/data/java/apache-maven-3.9.16_sonatype/bin
export JAVA_HOME=/mnt/data/java/jdk-11.0.0.2/

echo 'Deploy latest db-graph'
cd ..
TAG="$(git describe --abbrev=0 --tags)"
echo $TAG
git checkout tags/$TAG
mvn -Pdevelop deploy
git checkout master
echo "Complete deploy db-graph $JAR"
exit 0