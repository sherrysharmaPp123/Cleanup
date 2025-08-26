#!/bin/bash
# ========================================
# ____ _ _ ____ ____ __ __
# / ___|| | | | _ \| _ \ \ \ / /
# \___ \| | | | |_) | |_) | \ \_/ /
# ___) | |_| | _ <| _ < \ /
# |____/ \___/|_| \_\_| \_\ |_|
#
# CLEANUP SCRIPT for Kali
# ========================================

# Print SHERRY in bright magenta
echo -e "\n\033[1;35m███████╗██╗ ██╗███████╗██████╗ ██████╗ ██╗ ██╗\033[0m"
echo -e "\033[1;35m██╔════╝██║ ██║██╔════╝██╔══██╗██╔══██╗╚██╗ ██╔╝\033[0m"
echo -e "\033[1;35m███████╗███████║█████╗ ██████╔╝██████╔╝ ╚████╔╝ \033[0m"
echo -e "\033[1;35m╚════██║██╔══██║██╔══╝ ██╔═══╝ ██╔═══╝ ╚██╔╝ \033[0m"
echo -e "\033[1;35m███████║██║ ██║███████╗██║ ██║ ██║ \033[0m"
echo -e "\033[1;35m╚══════╝╚═╝ ╚═╝╚══════╝╚═╝ ╚═╝ ╚═╝ \033[0m\n"

echo "🚀 Starting system cleanup..."

# 1. Clean APT cache
echo "🧹 Cleaning APT cache..."
sudo apt clean
sudo apt autoclean

# 2. Remove unused packages
echo "🗑️ Removing unused packages..."
sudo apt autoremove --purge -y

# 3. Clear systemd logs (keep last 7 days)
echo "📝 Clearing old system logs..."
sudo journalctl --vacuum-time=7d

# 4. Clear /tmp
echo "📂 Clearing /tmp directory..."
sudo rm -rf /tmp/*

# 5. Clear thumbnail cache
echo "🖼️ Clearing thumbnail cache..."
rm -rf ~/.cache/thumbnails/*

echo "✅ Cleanup complete!"
