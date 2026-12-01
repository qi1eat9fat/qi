# qi

个人自用脚本、代理分流规则与小组件配置集合。

## 目录结构

| 目录 | 说明 |
| --- | --- |
| [`rules/`](./rules) | 自用代理直连分流规则（`.list` / Clash `.yml`） |
| [`scripting/`](./scripting) | iOS Scripting App 小组件归档与 GitHub Pages 一键导入页 |
| [`substore/`](./substore) | Sub-Store 覆写脚本与 Mihomo (Clash.Meta) 配置模板 |
| [`vps/`](./vps) | Linux VPS 初始化与宝塔面板快捷配置脚本 |

---

## 分流规则 (`rules/`)

| 文件 | 用途 | Raw 链接 |
| --- | --- | --- |
| [`rules/qi-direct.list`](./rules/qi-direct.list) | 通用直连规则列表 | [Raw](https://raw.githubusercontent.com/qi1eat9fat/qi/main/rules/qi-direct.list) |
| [`rules/qi-direct.yml`](./rules/qi-direct.yml) | Clash / Mihomo Classical 规则集 | [Raw](https://raw.githubusercontent.com/qi1eat9fat/qi/main/rules/qi-direct.yml) |

---

## Scripting 小组件 (`scripting/`)

详见 [scripting/README.md](./scripting/README.md)（建议在 iOS Safari 中点击导入）：

| 脚本 | 版本 | 一键导入 |
| --- | --- | --- |
| 中国联通 | v1.0.0 | [点我导入](https://qi1eat9fat.github.io/qi/scripting/ChinaUnicom/) |
| CF 服务器监控 | v1.1.1 | [点我导入](https://qi1eat9fat.github.io/qi/scripting/CFServerMonitor/) |

---

## Sub-Store / Mihomo (`substore/`)

| 文件 | 说明 | Raw 链接 |
| --- | --- | --- |
| [`substore/clash.yml`](./substore/clash.yml) | Mihomo (Clash.Meta) 配置模板（含 TUN、Fake-IP DNS、分流规则） | [Raw](https://raw.githubusercontent.com/qi1eat9fat/qi/main/substore/clash.yml) |
| [`substore/sort_config.js`](./substore/sort_config.js) | Sub-Store 脚本：将 `proxies` 移至 `dns` 后并修复 Emoji 转义 | [Raw](https://raw.githubusercontent.com/qi1eat9fat/qi/main/substore/sort_config.js) |

---

## VPS 脚本 (`vps/`)

### 1. Debian / Ubuntu 通用初始化 (`vps/debian_init.sh`)

适用于 Debian 10–13、Ubuntu 20.04–24.04，支持基础软件包安装、主机名、时区与 NTP、`Swap`、DNS、SSH 端口/密码、Fail2ban 与系统更新。

```bash
# 交互模式
bash <(curl -fsSL https://raw.githubusercontent.com/qi1eat9fat/qi/main/vps/debian_init.sh)

# 带参数示例（查看全部参数可加 --help）
bash <(curl -fsSL https://raw.githubusercontent.com/qi1eat9fat/qi/main/vps/debian_init.sh) --hostname my-vps --ssh-port 2222
```

### 2. CentOS 7 初始化 (`vps/centos7_init.sh`)

设置主机名、部署 SSH 公钥并加固 `sshd_config`（禁用密码登录）。

```bash
curl -fsSL -o centos7_init.sh https://raw.githubusercontent.com/qi1eat9fat/qi/main/vps/centos7_init.sh
bash centos7_init.sh -h qi -f ~/.ssh/id_rsa.pub
```

### 3. 宝塔面板快捷配置 (`vps/bt_config.sh`)

自动修改宝塔面板用户名、密码、端口与安全入口（自动兼容 `apt-get` / `dnf` / `yum` 安装 `expect`）。

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/qi1eat9fat/qi/main/vps/bt_config.sh) <新用户名> <新密码> <新端口> <新安全入口>
```
