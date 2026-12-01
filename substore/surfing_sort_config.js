// 1. 解析传入的完整配置文件 ($content)
const config = ProxyUtils.yaml.safeLoad($content);

// 2. 注入 Surfing IPv6 TPROXY DNS 劫持所需的内置 DNS 出站节点
if (!Array.isArray(config.proxies)) {
  config.proxies = [];
}
const hasDnsHijack = config.proxies.some(
  (p) => p && (p.name === 'DNS_Hijack' || p.type === 'dns')
);
if (!hasDnsHijack) {
  config.proxies.unshift({ name: 'DNS_Hijack', type: 'dns' });
}

// 3. 重组对象顺序：确保 proxies 位于 dns 后面
const newConfig = {};
const keys = Object.keys(config);

if (config.dns && config.proxies) {
  for (const key of keys) {
    if (key === 'proxies') continue;
    newConfig[key] = config[key];
    if (key === 'dns') {
      newConfig.proxies = config.proxies;
    }
  }
} else {
  Object.assign(newConfig, config);
}

// 4. 生成 YAML 字符串
let yamlString = ProxyUtils.yaml.dump(newConfig);

// 5. Emoji 反转义（解决 \U0001F1ED\U0001F1F0 显示问题）
yamlString = yamlString.replace(/\\U([0-9a-fA-F]{8})/g, (_, grp) =>
  String.fromCodePoint(parseInt(grp, 16))
);
yamlString = yamlString.replace(/\\u([0-9a-fA-F]{4})/g, (_, grp) =>
  String.fromCharCode(parseInt(grp, 16))
);

// 6. 输出最终结果
$content = yamlString;
