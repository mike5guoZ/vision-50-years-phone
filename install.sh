#!/data/data/com.termux/files/usr/bin/bash
# Vision 50 Years Phone - One-Command Installer
# Usage in Termux:  curl -fsSL https://raw.githubusercontent.com/
50YearsPhone/vision-50-years-phone/main/install.sh | bash

echo "=============================================="
echo "  Vision 50 Years Phone - Installer"
echo "=============================================="

# 1. Install dependencies
echo "[1/4] Installing tools..."
pkg update -y && pkg install -y termux-api android-tools python cronie

# 2. Download the health-check skill
echo "[2/4] Downloading health skill..."
curl -fsSL https://raw.githubusercontent.com/
50YearsPhone/vision-50-years-phone/main/v50y_cleanup.sh -o ~/v50y_cleanup.sh
chmod +x ~/v50y_cleanup.sh

# 3. Schedule it nightly at 2am
echo "[3/4] Scheduling nightly run..."
(crontab -l 2>/dev/null; echo "0 2 * * * ~/v50y_cleanup.sh") | crontab -
crond
grep -q crond ~/.bashrc || echo crond >> ~/.bashrc

# 4. Run once now
echo "[4/4] Running first health check..."
~/v50y_cleanup.sh

echo ""
echo "Installed! Vision 50 Years Phone runs nightly at 2am."
echo "See your log anytime with:  cat ~/v50y_log.txt"
