#!/usr/bin/env bash
set -euo pipefail

echo "===== DevOps Demo Container ====="
echo "User: $(whoami)"
echo "Home: $HOME"
echo "Hostname: $(hostname)"
echo

echo "---- Basic filesystem ops ----"
pwd
ls -lah
echo "Creating sample file 'hello.txt'"
echo "Hello from inside the container" > hello.txt
ls -l hello.txt
echo "Displaying file contents:"
cat hello.txt
echo

echo "---- Process & system info ----"
echo "Uptime:"
uptime
echo "Top 5 processes (ps):"
ps aux --sort=-%mem | head -n 6
echo

echo "---- Network tools ----"
echo "IP addresses:"
ip -brief addr
echo "Netstat (if present):"
if command -v netstat > /dev/null 2>&1; then
  netstat -tunlp | head -n 20 || true
else
  echo "netstat not available"
fi
echo

echo "---- Git demo ----"
mkdir -p demo-repo
cd demo-repo
git init -q
echo "README from inside container" > README-container.md
git add README-container.md
git commit -m "Add README from container" -q
git --no-pager log --oneline --decorate -n 3
cd ..

echo "---- Done ----"
echo "If you want an interactive shell, run the image with: docker run -it --rm <image> bash"
