# Ordo

自托管 [Sukka Ruleset](https://github.com/SukkaW/Surge)，个人规则只改 [Addon](Addon/)。不依赖 Officina。

## 订阅

站点首页列出上游规则，路径保持原样。个人规则放在基础规则之前，客户端指定策略。

| 路径 | 策略 |
| --- | --- |
| /Addon/direct.list | 直连 |
| /Addon/proxy.list | 代理 |
| /Addon/reject.list | 拦截 |

每行一条 classical 文本规则，例如 `DOMAIN-SUFFIX,example.org`。初始文件仅含注释，添加实际规则后再启用。公开仓库不要提交私有地址或凭据。其他客户端格式可直接放入 Addon，按原路径发布。

Mihomo 示例（替换域名并合入已有配置）

```yaml
rule-providers:
  ordo-direct:
    type: http
    behavior: classical
    format: text
    url: https://your-site.example/Addon/direct.list
    path: ./ruleset/ordo-direct.list
    interval: 86400
rules:
  - RULE-SET,ordo-direct,DIRECT
```

## Cloudflare Pages

生产分支 `dev`，构建命令 `bash build.sh`，输出目录 `public`。每次部署从 [Sukka 官方产物](https://github.com/SukkaLab/ruleset.skk.moe) 拉取 master，检查关键文件，再加入 Addon。部署后访问 `/upstream.txt` 查看版本。上游更新需要重新构建。旧版 rulesets 和 manifest 仅供历史订阅，不参与构建。

上游规则按 [Sukka 的许可说明](https://github.com/SukkaW/Surge#条款和协议) 分发，主体 AGPL-3.0，List/ip/china_ip.conf 为 CC BY-SA 2.0。保留原署名。[Ordo 构建源码](https://github.com/Noctordo/Ordo/tree/dev)。
