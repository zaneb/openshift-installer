#!/bin/bash

assisted_headers() {
    cat <<EOF
Authorization: ${USER_AUTH_TOKEN}
Accept: application/json
EOF
}

curl_assisted_service() {
    local endpoint=$1
    local method=${2:-GET}
    local additional_options=("${@:3}")  # Capture all arguments starting from the third one
    local baseURL="${SERVICE_BASE_URL}api/assisted-install/v2"

    [[ "$method" == "POST" || "$method" == "PATCH" ]] && headers+=(-H "Content-Type: application/json")

    assisted_headers | curl -s -S -H @- -X "${method}" "${additional_options[@]}" "${baseURL}${endpoint}"
}
