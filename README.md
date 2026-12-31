# Leaf Bot

使用 Bun 1.5.0 运行 Koishi，无需 Node.js 或 Yarn。

```sh
bun install --frozen-lockfile
bun run dev
```

启动前在项目根目录创建 `.env`，填写 `koishi.yml` 引用的变量：

- GitHub：`GITHUB_TOKEN`、`WEBHOOK_SECRET`
- OneBot：`ONEBOT_ENDPOINT_ID1`、`ONEBOT_SELF_ID1`、`ONEBOT_TOKEN_ID1`
- 通知群：`NOTICE_GROUPS`（多个群号用英文逗号分隔）
- 控制台：`CONSOLE_URL`。默认路径为 `/manager`，未开启鉴权，不要直接暴露到公网。

`bun run dev` 直接加载本地 TypeScript 插件，控制台使用预构建资源。
`bun fmt` 格式化项目，`bun fmt --check` 只检查格式，`bun lint` 执行含类型信息的规则，`bun check` 单独检查类型。
`bun run build` 检查类型并生成 `external/*/lib`，`bun run clean` 清理构建产物。
生产环境用 `bun run start` 启动；发布包已包含编译后的插件和运行依赖。

升级 GitHub 适配器时，需同步检查 `patches/` 中的 `ignoreBotSelf` 补丁及根目录和 `external/notice` 的版本。

## Discord · Spark

`external/spark` 是私有的 Koishi 插件。它与 Leaf bot 一起启停，不再单独启动 Discord 机器人。公开构建不包含此子模块，示例配置默认禁用，普通 Koishi 部署不需要子模块权限。

有权限的维护者可执行：

```sh
git submodule update --init external/spark
(cd external/spark && bun install --frozen-lockfile && bun run build)
```

在 `koishi.yml` 里去掉 `'~./external/spark:spark1'` 的 `~`，按 `external/spark/README.md` 配置 Spark 的环境文件和数据目录，然后在 MCSM 重启 Leaf bot（或执行 `bun run start`）。更新插件后先执行 `bun run spark:build`，不用重启独立服务。不要同时启动旧的 Spark 服务，也不要把密钥或运行数据放进 Git。
