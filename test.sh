#!/bin/bash
URL="http://$(minikube ip):30080"
v1=0
v2=0
for i in $(seq 1 100); do
  out=$(curl -s -m 5 "$URL")
  case "$out" in
    *v1*) v1=$((v1+1)) ;;
    *v2*) v2=$((v2+1)) ;;
  esac
done
echo "v1: ${v1}x   v2: ${v2}x"
