# gxtalk_release

最简发布仓库说明。

把下面三个文件放到你的 `gxtalk_release` 仓库根目录：

- `Dockerfile`
- `README.md`
- `.github/workflows/publish.yml`

工作流会：

1. checkout `gxtalk_release`
2. checkout 源码仓库 `dmulxw/gxtalk-gateway`
3. 复制源码到当前构建目录
4. 使用 `GITHUB_TOKEN` 登录 GHCR
5. 构建并推送镜像到 `ghcr.io/dmulxw/gxtalk-gateway:latest`

如果你的源码仓库不是 `dmulxw/gxtalk-gateway`，把 `.github/workflows/publish.yml` 里的 `SOURCE_REPOSITORY` 改成你的实际仓库名即可。

如果你要发布到其他 GitHub 账户或组织，把 `.github/workflows/publish.yml` 里的 `IMAGE_NAME` 改成对应的 GHCR 地址即可。