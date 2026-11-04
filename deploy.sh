#!/bin/bash
# 部署到线上 /var/www/html/tools/airpods
cd /var/www/html/tools/ &&
if compgen -G "./airpods-*.zip" > /dev/null; then
    rm -Rf airpods/* &&
    mv airpods-*.zip airpods &&
    cd airpods &&
    unzip airpods-* &&
    rm -f airpods-*.zip
    echo 'AirPods deploy finished.'
else
    echo "airpods-*.zip 不存在"
fi
