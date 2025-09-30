#!/bin/bash


data='{
"pid": "123",
"soc": "x86_64",
}'


curl -i \
    -H 'content-type:application/json' \
    -X POST 'http://127.0.0.1:50081/rpc/channel_sub_viz/GetNodeInfo' \
    -d "$data"
