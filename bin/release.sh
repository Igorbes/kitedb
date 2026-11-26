#!/usr/bin/env bash
set -e
export M2_HOME=/mnt/data/java/apache-maven-3.9.16_sonatype
export PATH=$PATH:/mnt/data/java/apache-maven-3.9.16_sonatype/bin
export JAVA_HOME=/mnt/data/java/jdk-11.0.0.2/

echo 'Release KiteDB'
cd ..
mvn clean
#mvn versions:update-properties -DallowSnapshots=false
#git diff-index --quiet HEAD || git commit -m "Update dependency of modules" -a
mvn -B release:clean release:prepare -Dgoals=clean -DpreparationGoals=compile -DpushChanges=false -DskipTests=true -DignoreSnapshots=true
echo "Complete release KiteDB"
exit 0