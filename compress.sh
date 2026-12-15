#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# TODO: COMPUTE THE MD5SUM HASH OF $FILE and store the output in $HASH
md5sum "$FILE" > $HASH

if [[ "$COMPRESSION" == GZIP ]]; then
    echo "compressing with gzip"
    gzip "$FILE"
elif [[ "$COMPRESSION" == XZ ]]; then
    echo "compressing with xz"
    xz "$FILE"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
     echo "compressing with bzip2"
     bzip2 "$FILE"

elif [[ "$COMPRESSION" == ZIP ]]; then
    echo "compressing with zip"
    zip -rq "$ZIP" "$FILE"

elif [[ "$COMPRESSION" == TAR ]]; then
    echo "compressing with tar"
    tar -czvf "$ARCHIVE" "$FILE"

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi