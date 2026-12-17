# PCL 2.99.1.1 下载与整合包安装修复工具

Windows 第三方脚本。用你自己的 PCL 生成一个新的 **PCL-Modpack.exe**，原启动器保持不变。仅支持正式版 2.99.1.1（419）的指定构建，也接受旧版脚本生成的 PCL-Download.exe。

## 怎么用

1. 从 [GitHub Releases](https://github.com/aradia0001/pcl-download-fix/releases/latest) 下载 ZIP，解压后找到 `PCLFix-29911.bat`。
2. 完全退出 PCL，包括右下角托盘。
3. 把原启动器或旧版 PCL-Download.exe 的 **.exe 文件**拖到 `PCLFix-29911.bat` 上。别拖桌面快捷方式。
4. 看到“已生成”后，打开原启动器旁边的 **PCL-Modpack.exe**，进入「下载」页面，或将整合包 ZIP 从资源管理器拖到窗口。

如果原文件名是 `Plain Craft Launcher 2.exe`，也可以把脚本放到同一文件夹，双击脚本运行。只需生成一次。

## 常见问题

- **文件不匹配？** 脚本会核对 SHA-256。其他版本、不同构建或已修改的文件都会停止处理，改名无效。
- **目标文件已存在？** 如果内容相同，直接打开已有副本。若内容不同，先确认文件用途，再移走或改名，脚本不会覆盖它。
- **想恢复原状？** 退出副本，重新打开原启动器即可。确认不再需要后可删除副本。两个启动器可能共用游戏目录，切换启动器不会撤销已下载的内容。

## v1.1.0 更新

- 恢复菜单导入和拖入 ZIP 后的整合包安装，继续提供游戏下载入口。
- 支持从旧脚本生成的 PCL-Download.exe 直接升级。新版输出为 PCL-Modpack.exe。
- 已用旧版副本验证校验值与重复执行，并通过 DeceasedCraft 5.11.22 安装验证。个别模组的下载源仍可能返回 HTTP 403，可改用整合包平台的官方客户端安装。

## 来源与许可

参考 [Azure67/pcl-mc-restore](https://github.com/Azure67/pcl-mc-restore) 的下载入口修复思路。脚本在本机处理文件，校验输入和输出，不联网，也不包含启动器。

本项目与 [PCL 官方](https://github.com/Meloong-Git/PCL) 无关。[MIT 许可](LICENSE) 仅适用于本仓库的工具，不涵盖 PCL 本身。
