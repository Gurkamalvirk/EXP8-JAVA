#!/bin/bash
# Simple build helper: compiles servlets into WEB-INF/classes
set -e
SRC_DIR=WEB-INF/classes
CLASS_DIR=WEB-INF/classes
# find .java files and compile (requires servlet-api on classpath)
# You need servlet-api.jar and mysql-connector in CLASSPATH or in WEB-INF/lib
JAVAC=$(which javac || echo "")
if [ -z "$JAVAC" ]; then
    echo "javac not found in PATH"
    exit 1
fi
find $SRC_DIR -name "*.java" > sources.txt
if [ ! -s sources.txt ]; then
    echo "No Java sources found."
    exit 0
fi
javac -d $CLASS_DIR @sources.txt
echo "Compilation finished."
rm sources.txt
