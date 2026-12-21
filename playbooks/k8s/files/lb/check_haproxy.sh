#!/bin/bash
# Healthy if HAProxy accepts connections on the Kubernetes API port
timeout 2 bash -c '</dev/tcp/127.0.0.1/6443'