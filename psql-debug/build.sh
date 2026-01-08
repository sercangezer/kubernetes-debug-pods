#!/bin/bash

docker rmi sercangezer/debug-psql

sleep 2

docker build -t sercangezer/debug-psql .

sleep 2

docker push sercangezer/debug-psql