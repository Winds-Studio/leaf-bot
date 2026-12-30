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

`external/spark` 是独立部署的私有子模块，不参与 Koishi 的依赖安装、编译及公开发布。仅运行 Koishi 无需子模块权限。

有权限的维护者可执行：

```sh
git submodule update --init external/spark
(cd external/spark && bun install --frozen-lockfile && bun run build)
bun run spark
```

环境变量和单独运行方式见 `external/spark/README.md`。不要把密钥或运行数据放进 Git。
