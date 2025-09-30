#!/bin/bash

data='{
"pid": "123",
"soc": "x86_64",
}'

curl -i \
    -H 'content-type:application/json' \
    -X POST 'http://127.0.0.1:50082/rpc/rpc_client_viz/GetNodeInfo' \
    -d "$data"
