# 脉盒 MoBox · Home Assistant 应用仓库 & 软件版发布页

[![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgit.haos.page%2Fhaospage%2Fmobox-ha-addon)

**脉盒 MoBox** 提供免公网 IP 加密远程访问（HTTPS 内网穿透）、多地异地组网与局域网远程开机 WOL。  
无需购买实体盒子，在 Home Assistant / Docker / OpenWrt / Linux 上 1 分钟即可接入，**绑定邮箱即享永久免费 1 Mbps 网页穿透**。

- 官方网站与完整下载引导：<https://www.mobox.dev/software>
- 公开安装包与校验值：[Releases](https://github.com/haospage/mobox-ha-addon/releases)
- Docker 多架构镜像（国内直连）：`crpi-ew8jxcyrd5b5uc65.cn-hangzhou.personal.cr.aliyuncs.com/mobox-dev/mobox-agent:latest`（海外备用：`ghcr.io/haospage/mobox-agent:latest`）

---

## 1. 在 Home Assistant 中安装（HAOS / Supervised）

### 方式一：一键添加仓库
点击上方蓝色 **「Add Repository」** 徽章，自动跳转并添加本仓库。

### 方式二：手动添加仓库
1. 打开 Home Assistant：**设置 → 应用 → 安装应用（应用商店）**（旧版为 `加载项 → 加载项商店`）
2. 点击右上角 **⋮ → 仓库**，粘贴下方地址并添加：
   ```text
   https://git.haos.page/haospage/mobox-ha-addon
   ```
3. 找到 **「脉盒 MoBox（公网穿透 · 异地组网 · WOL）」** → 点击 **安装** → **启动**。
4. 点击左侧边栏 **「脉盒 MoBox」**（支持 Ingress 免登打开）→ 绑定邮箱 → 在「公网穿透」点击 **「一键填入 HA」** 发布。

### 开启 Home Assistant 反向代理信任（HA 2026.8+ 界面配置）
进入 **设置 → 系统 → 网络 → HTTP 服务器**：
1. 开启 **信任 X-Forwarded-For**
2. 在 **受信任的代理（Trusted proxies）** 中添加：
   ```text
   127.0.0.1
   ::1
   172.30.32.0/23
   ```
3. 保存并按提示重启 Home Assistant 即可通过分配的 HTTPS 域名外网直连。

---

## 2. 其他免盒子部署方式

### Docker（群晖 / 飞牛 fnOS / 极空间 / 绿联 / PVE）
```bash
docker run -d \
  --name mobox-agent \
  --restart unless-stopped \
  --network host \
  --cap-add NET_ADMIN \
  --device /dev/net/tun:/dev/net/tun \
  -e MOBOX_PASSWORD=mobox1234 \
  -v $(pwd)/mobox-data:/data \
  crpi-ew8jxcyrd5b5uc65.cn-hangzhou.personal.cr.aliyuncs.com/mobox-dev/mobox-agent:latest
```

### 自备 OpenWrt 软路由 / 硬路由（不占用 80 端口）
```sh
curl -fsSL https://www.mobox.dev/install-openwrt.sh | sh
```
或在 [Releases](https://github.com/haospage/mobox-ha-addon/releases/latest) 直接下载含 `frpc` 的自包含 `.ipk` 安装包（支持 `x86_64` 与 `aarch64_generic`）。

### Linux 小主机 / 树莓派（systemd）
```sh
curl -fsSL https://www.mobox.dev/install-linux.sh | sudo sh
```

---

## 3. 内网穿透三档方案（软件版与实体盒通用）

| 档位 | 带宽 | 应用配额 | 支持协议 | 说明 |
| :--- | :--- | :--- | :--- | :--- |
| **免费体验版** | **1 Mbps** | 2 个 | HTTP / HTTPS 网页 | 绑定邮箱永久免费 |
| **标准版** | **10 Mbps** | 5 个 | 全协议（含 SSH / RDP / SMB / TCP） | 流畅办公与日常下载 |
| **高速版 Pro** | **30 Mbps** | 15 个 | 全协议（含 SSH / RDP / SMB / TCP） | 影音与团队高频访问，标准版升级自动折算时长 |

## 技术支持
- 官网：<https://www.mobox.dev>
- QQ 技术交流群：`1140374805`
- 邮箱：<support@mobox.dev>
