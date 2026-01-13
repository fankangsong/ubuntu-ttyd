#!/bin/sh

docker stop ubuntu-ttyd > /dev/null 2>&1
docker rm ubuntu-ttyd  > /dev/null 2>&1

docker run -d \
  --name ubuntu-ttyd \
  -p 2288:2288 \
  -e TTYD_PORT=2288 \
  -e TTYD_USER=root \
  -e TTYD_PASS={YOUR_PASSWD} \
  -v /mnt/sata1-4/ubuntu-ttyd/root:/root \
  ubuntu-ttyd:{VERSION}

# 验证启动结果
if [ $? -eq 0 ]; then
  echo "✅ ttyd launched successfully on port 2288."
  docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
else
  echo "❌ ttyd launch failed."
fi