#!/usr/bin/env bash
# Ambil koordinat window aktif via mmsg
geometry=$(mmsg get focusing-client | jq -r '"\(.x),\(.y) \(.width)x\(.height)"')

# Jalankan grim dan oper ke swappy jika koordinat ditemukan
[ -z "$geometry" ] && exit 1
grim -g "$geometry" - | swappy -f -
