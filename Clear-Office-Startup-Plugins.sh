#!/bin/bash

####################################################################################################
#
# Clear Office Startup Plugins
#
# Purpose: Removes all files from Microsoft Office/365 Startup folders to fix Runtime Error 53
#
####################################################################################################

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=====================================${NC}"
echo -e "${GREEN}清理 Office 启动插件${NC}"
echo -e "${GREEN}=====================================${NC}"
echo ""

# 获取当前登录用户
loggedInUser=$(echo "show State:/Users/ConsoleUser" | scutil | awk '/Name :/ { print $3 }')
loggedInUserHome=$(dscl . read /Users/"${loggedInUser}" NFSHomeDirectory | awk -F ": " '{print $2}')

echo -e "${YELLOW}当前用户: ${loggedInUser}${NC}"
echo ""

# 定义路径
PATH1="/Library/Application Support/Microsoft/Office365/User Content.localized/Startup"
PATH2="${loggedInUserHome}/Library/Group Containers/UBF8T346G9.Office/User Content.localized/Startup.localized"

# Office 应用列表
APPS=("Word" "Excel" "PowerPoint")

# 计数器
totalFilesFound=0
totalFilesDeleted=0

echo -e "${YELLOW}========== 步骤 1: 扫描文件 ==========${NC}"
echo ""

# 扫描路径1
if [ -d "${PATH1}" ]; then
    echo -e "${GREEN}[✓] 找到路径: ${PATH1}${NC}"
    for app in "${APPS[@]}"; do
        appPath="${PATH1}/${app}"
        if [ -d "${appPath}" ]; then
            fileCount=$(find "${appPath}" -type f 2>/dev/null | wc -l | tr -d ' ')
            if [ "$fileCount" -gt 0 ]; then
                echo -e "  ${YELLOW}[!] ${app}: 发现 ${fileCount} 个文件${NC}"
                find "${appPath}" -type f 2>/dev/null | while read -r file; do
                    echo "      - $(basename "$file")"
                done
                totalFilesFound=$((totalFilesFound + fileCount))
            else
                echo -e "  ${GREEN}[✓] ${app}: 文件夹为空${NC}"
            fi
        else
            echo -e "  ${RED}[✗] ${app}: 文件夹不存在${NC}"
        fi
    done
else
    echo -e "${RED}[✗] 路径不存在: ${PATH1}${NC}"
fi

echo ""

# 扫描路径2
if [ -d "${PATH2}" ]; then
    echo -e "${GREEN}[✓] 找到路径: ${PATH2}${NC}"
    for app in "${APPS[@]}"; do
        appPath="${PATH2}/${app}"
        if [ -d "${appPath}" ]; then
            fileCount=$(find "${appPath}" -type f 2>/dev/null | wc -l | tr -d ' ')
            if [ "$fileCount" -gt 0 ]; then
                echo -e "  ${YELLOW}[!] ${app}: 发现 ${fileCount} 个文件${NC}"
                find "${appPath}" -type f 2>/dev/null | while read -r file; do
                    echo "      - $(basename "$file")"
                done
                totalFilesFound=$((totalFilesFound + fileCount))
            else
                echo -e "  ${GREEN}[✓] ${app}: 文件夹为空${NC}"
            fi
        else
            echo -e "  ${RED}[✗] ${app}: 文件夹不存在${NC}"
        fi
    done
else
    echo -e "${RED}[✗] 路径不存在: ${PATH2}${NC}"
fi

echo ""
echo -e "${YELLOW}总计发现: ${totalFilesFound} 个文件${NC}"
echo ""

# 如果没有文件，退出
if [ "$totalFilesFound" -eq 0 ]; then
    echo -e "${GREEN}[✓] 没有需要删除的文件，启动文件夹已经是干净的！${NC}"
    exit 0
fi

# 确认删除
echo -e "${RED}========== 步骤 2: 确认删除 ==========${NC}"
echo ""
read -p "是否删除这些文件? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}[!] 操作已取消${NC}"
    exit 0
fi

echo ""
echo -e "${YELLOW}========== 步骤 3: 删除文件 ==========${NC}"
echo ""

# 删除路径1的文件
if [ -d "${PATH1}" ]; then
    for app in "${APPS[@]}"; do
        appPath="${PATH1}/${app}"
        if [ -d "${appPath}" ]; then
            fileCount=$(find "${appPath}" -type f 2>/dev/null | wc -l | tr -d ' ')
            if [ "$fileCount" -gt 0 ]; then
                echo -e "${YELLOW}正在清理 ${app} (系统级)...${NC}"
                find "${appPath}" -type f 2>/dev/null | while read -r file; do
                    if rm -f "$file" 2>/dev/null; then
                        echo -e "  ${GREEN}[✓] 已删除: $(basename "$file")${NC}"
                        totalFilesDeleted=$((totalFilesDeleted + 1))
                    else
                        echo -e "  ${RED}[✗] 删除失败: $(basename "$file")${NC}"
                    fi
                done
            fi
        fi
    done
fi

# 删除路径2的文件
if [ -d "${PATH2}" ]; then
    for app in "${APPS[@]}"; do
        appPath="${PATH2}/${app}"
        if [ -d "${appPath}" ]; then
            fileCount=$(find "${appPath}" -type f 2>/dev/null | wc -l | tr -d ' ')
            if [ "$fileCount" -gt 0 ]; then
                echo -e "${YELLOW}正在清理 ${app} (用户级)...${NC}"
                find "${appPath}" -type f 2>/dev/null | while read -r file; do
                    if rm -f "$file" 2>/dev/null; then
                        echo -e "  ${GREEN}[✓] 已删除: $(basename "$file")${NC}"
                        totalFilesDeleted=$((totalFilesDeleted + 1))
                    else
                        echo -e "  ${RED}[✗] 删除失败: $(basename "$file")${NC}"
                    fi
                done
            fi
        fi
    done
fi

echo ""
echo -e "${GREEN}=====================================${NC}"
echo -e "${GREEN}清理完成！${NC}"
echo -e "${GREEN}=====================================${NC}"
echo ""
echo -e "总计删除: ${GREEN}${totalFilesDeleted}${NC} 个文件"
echo ""
echo -e "${YELLOW}请重新启动 Microsoft Office 并检查问题是否已解决。${NC}"
echo ""

