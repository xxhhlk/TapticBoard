# TapticBoard

<p align="center">
  <img src="Preferences/icon@2x.png" alt="TapticBoard Icon" width="128">
</p>

<p align="center">
  <strong>为 iOS 键盘添加流畅的触觉反馈</strong>
</p>

<p align="center">
  <a href="#功能特性">功能特性</a> •
  <a href="#兼容性">兼容性</a> •
  <a href="#安装">安装</a> •
  <a href="#编译">编译</a> •
  <a href="#致谢">致谢</a>
</p>

---

## 功能特性

- 🎯 **零延迟触觉反馈** - 每次按键都能获得即时响应的触觉反馈
- ⚙️ **多种反馈样式** - 支持 5 种触觉反馈强度：
  - Light（轻柔）
  - Medium（中等）
  - Heavy（强烈）
  - Soft（柔和）
  - Rigid（坚硬）
- 🔧 **系统偏好设置集成** - 在设置应用中轻松配置
- 🚀 **轻量高效** - 使用系统原生 `UIImpactFeedbackGenerator` 实现

## 兼容性

> ⚠️ **重要说明**

本复刻版本主要针对 **iOS 13 系统的 arm64e 设备** 进行了特殊兼容性处理。

- ✅ iOS 13 arm64e 设备（已测试）
- ❓ 其他 iOS 版本和架构、Rootless（未经测试，可能无法正常工作）
本项目不保证持续维护，如有需要欢迎自行 Fork 修改。

## 安装

### 从 DEB 包安装

1. 下载最新的 `.deb` 文件
2. 使用 Filza 或其他文件管理器安装
3. 注销设备 (Respring)

### 依赖

- MobileSubstrate
- PreferenceLoader

## 编译

### 前置要求

- [Theos](https://theos.dev/) 开发环境
- iOS SDK

### 编译步骤

```bash
# 克隆仓库
git clone https://github.com/xxhhlk/TapticBoard.git
cd TapticBoard/TapticBoard

# 编译
make package

# 安装到设备（需要配置 THEOS_DEVICE_IP）
make package install
```

## 致谢

### 特别感谢 p2kdev

本项目是对原作者 **p2kdev** 的 TapticBoard 插件的复刻版本。

p2kdev 创建了原版 TapticBoard，为 iOS 用户带来了出色的键盘触觉反馈体验。虽然原作者已经退出了越狱开发社区并删除了相关项目，但他的贡献不会被遗忘。

本复刻版本旨在：
- 解决 iOS 13 系统 arm64e 设备的兼容性问题
- 保留原作者的核心设计理念
- 继续为越狱社区提供服务

> 感谢 p2kdev 的开源精神和贡献！

---

## 开发说明

本项目由 AI 通过分析原作者 p2kdev 的 TapticBoard v1.1.1 dylib 文件，提取关键字符串猜测出逻辑后开发完成。

由于原作者已删除项目，无法直接访问源代码，因此本复刻版本可能存在一些兼容性问题或功能差异。

## 许可证

本项目采用 [MIT License](LICENSE) 许可证发布。

你可以自由地使用、修改和分发本软件，但需保留原作者和本复刻版本的版权声明。

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/xxhhlk">xxhhlk</a>
</p>

<p align="center">
  <sub>致敬原作者 p2kdev 的杰出贡献</sub>
</p>
