#!/bin/bash

set -e

test -n "$MAGENTO_BASE_DIR"
cd "$MAGENTO_BASE_DIR"

grunt exec:default
grunt watch
