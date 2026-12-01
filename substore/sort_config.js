// 1. 解析传入的完整配置文件 ($content)
const config = ProxyUtils.yaml.safeLoad($content);

// 2. 重组对象顺序：确保 proxies 位于 dns 后面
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

// 3. 生成 YAML 字符串
let yamlString = ProxyUtils.yaml.dump(newConfig);

// 4. Emoji 反转义（解决 \U0001F1ED\U0001F1F0 显示问题）
yamlString = yamlString.replace(/\\U([0-9a-fA-F]{8})/g, (_, grp) =>
  String.fromCodePoint(parseInt(grp, 16))
);
yamlString = yamlString.replace(/\\u([0-9a-fA-F]{4})/g, (_, grp) =>
  String.fromCharCode(parseInt(grp, 16))
);

// 5. 输出最终结果
$content = yamlString;
