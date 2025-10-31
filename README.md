# Clear Office Startup Plugins

修复 Microsoft Office/365 运行时错误 53 的清理工具

## 📝 问题描述

当打开 Microsoft Word、Excel 或 PowerPoint 时，可能会遇到以下错误：

```
运行时错误 '53'：文件未找到
Runtime Error '53': File not found
```

这通常是由启动文件夹中损坏或缺失的插件文件引起的。

## ✨ 功能特性

- ✅ 自动扫描系统级和用户级 Office 启动文件夹
- ✅ 彩色终端输出，清晰显示操作进度
- ✅ 分步骤显示：扫描 → 确认 → 删除
- ✅ 需要用户确认后才执行删除操作
- ✅ 支持 Word、Excel、PowerPoint 三个应用
- ✅ 详细的操作日志和结果统计

## 🎯 适用场景

- Microsoft Word 启动时出现运行时错误 53
- Microsoft Excel 启动时出现运行时错误 53  
- Microsoft PowerPoint 启动时出现运行时错误 53
- 清理损坏的 Office 加载项和插件
- Office 启动性能优化

## 📋 系统要求

- macOS 10.15 或更高版本
- Microsoft Office for Mac 或 Microsoft 365
- 管理员权限（sudo）

## 🚀 使用方法

### 1. 下载脚本

```bash
curl -O https://raw.githubusercontent.com/MrXJG/Clear-Office-Startup-Plugins/main/Clear-Office-Startup-Plugins.sh
```

### 2. 赋予执行权限

```bash
chmod +x Clear-Office-Startup-Plugins.sh
```

### 3. 运行脚本

```bash
sudo ./Clear-Office-Startup-Plugins.sh
```

### 4. 按照提示操作

脚本会分三个步骤执行：

**步骤 1：扫描文件**
- 显示在启动文件夹中找到的所有插件文件

**步骤 2：确认删除**
- 提示 `是否删除这些文件? (y/n):` 
- 输入 `y` 继续，输入 `n` 取消

**步骤 3：删除文件**
- 逐个删除插件文件并显示结果

### 5. 重启 Office

清理完成后，重新启动 Microsoft Office 应用即可。

## 📂 清理的文件夹路径

脚本会清理以下两个位置的启动文件夹：

### 系统级路径
```
/Library/Application Support/Microsoft/Office365/User Content.localized/Startup/
├── Word/
├── Excel/
└── PowerPoint/
```

### 用户级路径
```
~/Library/Group Containers/UBF8T346G9.Office/User Content.localized/Startup.localized/
├── Word/
├── Excel/
└── PowerPoint/
```

## 🖥️ 运行示例

```bash
$ sudo ./Clear-Office-Startup-Plugins.sh

=====================================
清理 Office 启动插件
=====================================

当前用户: yourname

========== 步骤 1: 扫描文件 ==========

[✓] 找到路径: /Library/Application Support/Microsoft/Office365/User Content.localized/Startup
  [!] Word: 发现 2 个文件
      - linkCreation.dotm
      - SaveAsAdobePDF.dotm
  [✓] Excel: 文件夹为空
  [✓] PowerPoint: 文件夹为空

总计发现: 2 个文件

========== 步骤 2: 确认删除 ==========

是否删除这些文件? (y/n): y

========== 步骤 3: 删除文件 ==========

正在清理 Word (系统级)...
  [✓] 已删除: linkCreation.dotm
  [✓] 已删除: SaveAsAdobePDF.dotm

=====================================
清理完成！
=====================================

总计删除: 2 个文件

请重新启动 Microsoft Office 并检查问题是否已解决。
```

## ⚠️ 注意事项

1. **备份重要插件**：如果您有自定义的重要插件，请先备份
2. **需要管理员权限**：必须使用 `sudo` 运行脚本
3. **关闭 Office 应用**：运行前建议先关闭所有 Office 应用
4. **可撤销性**：删除的文件无法恢复，请谨慎确认

## 🔧 故障排除

### 问题：脚本提示 "Permission denied"
**解决方案**：使用 `sudo` 运行脚本
```bash
sudo ./Clear-Office-Startup-Plugins.sh
```

### 问题：运行后问题仍未解决
**解决方案**：
1. 重启 Mac
2. 检查 Office 应用是否需要更新
3. 重新安装 Microsoft Office

### 问题：找不到启动文件夹
**解决方案**：
- 确认已安装 Microsoft Office for Mac 或 Microsoft 365
- 检查 Office 版本是否为最新版本

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📧 联系方式

如有问题或建议，请通过 [GitHub Issues](https://github.com/MrXJG/Clear-Office-Startup-Plugins/issues) 联系。

## 🔗 相关资源

- [GitHub 仓库](https://github.com/MrXJG/Clear-Office-Startup-Plugins)
- [Microsoft Office for Mac 官方支持](https://support.microsoft.com/office)
- [Office 运行时错误故障排除](https://support.microsoft.com/zh-cn/office)

## 📊 版本历史

### v1.0.0 (2025-10-31)
- 初始版本发布
- 支持清理 Word、Excel、PowerPoint 启动插件
- 彩色终端输出和交互式确认

---

**⭐ 如果这个脚本帮到了您，请给个 Star！**

