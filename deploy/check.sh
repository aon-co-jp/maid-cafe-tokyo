#!/usr/bin/env bash
# VPS の今の配置を調べるだけ(何も変更しない)。
echo "== service"; systemctl list-units --type=service --no-pager --plain | grep -iE 'maid|english|rrd|caddy|web-server' | cut -c1-90
for s in $(systemctl list-units --type=service --no-pager --plain | grep -iE 'maid|english' | cut -d' ' -f1); do
  echo "== $s"; systemctl show "$s" -p FragmentPath -p ExecStart -p WorkingDirectory | cut -c1-220
done
echo "== port"; ss -ltnp | grep -E ':46[0-9][0-9] ' | awk '{print $4, $6}'
echo "== disk"; df -h / | tail -1
