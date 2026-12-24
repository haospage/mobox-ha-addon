# 脉盒 MoBox · Home Assistant 应用（App）使用说明

安装并启动后，点击 Home Assistant 左侧边栏的 **「脉盒 MoBox」**（支持 Ingress 原生内嵌，免输端口、免二次登录），或直接访问 `http://homeassistant.local:17890`。

## 30 秒实现外网 HTTPS 访问 Home Assistant

1. 打开左侧边栏 **「脉盒 MoBox」** → 在「总览」输入常用邮箱完成验证码绑定（绑定即送永久免费 1 Mbps 网页穿透）。
2. 切到 **「公网穿透」**，点击顶部的 **「一键填入 HA」**（自动填入 `http://127.0.0.1:8123`），填一个喜欢的域名前缀（如 `myhome`），点击 **「保存并发布应用」**。
3. 在 Home Assistant 界面开启反向代理信任（**HA 2026.8+ 无需编辑 YAML**）：
   - 进入 **设置 → 系统 → 网络 → HTTP 服务器**（Settings → System → Network → HTTP server）
   - 开启 **信任 X-Forwarded-For**（Trust X-Forwarded-For）
   - 在 **受信任的代理**（Trusted proxies）中添加以下地址，保存并按提示重启即可外网直连：

```text
127.0.0.1
::1
172.30.32.0/23
```

> 兼容提示：若仍在使用 Home Assistant 2026.7 或更早版本，则需在 `configuration.yaml` 的 `http:` 下添加 `use_x_forwarded_for: true` 与上述 `trusted_proxies` 并重启。

## 进阶能力

- **带宽升级**：免费版默认 1 Mbps（适合日常控制与查看仪表盘）；如需流畅查看摄像头监控流、或穿透 SSH / RDP / SMB 端口，可在右侧状态栏一键升级 10M 标准版或 30M 高速版 Pro。
- **异地组网**：把家里的 Home Assistant 与办公室的实体脉盒或 Docker 节点绑定到同一个邮箱，即可组成加密私有局域网，手机出门也能高速访问局域网全部设备。
- **远程开机 WOL**：在「远程开机」扫描局域网电脑并保存 MAC，随时远程唤醒家中台式机或 NAS。
