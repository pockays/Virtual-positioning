# Reloc 构建与安装说明

## 结论

不需要 Mac。编译放到 GitHub 的 macOS runner 上做，产物是一个未签名 `.ipa`，再用 Sideloadly 装到手机。

## 本地已完成的部分

- 基于 `https://github.com/Reukix/Reloc`（main，`0c96a84`），保留完整上游历史
- 凭证在 `Reloc/Resources/MFi/{certificate.p7b, identity.pk8}`，且被 `.gitignore` 忽略，**不会进仓库**
- 打包链路已核对：工程把该目录按 folder 型资源整体拷进 bundle 根，`CredentialStore.swift:618-620` 用 `subdirectory: "MFi"` 读取，与你原包 `Reloc.app/MFi/` 布局一致
- 新增并已提交：`build-ipa.sh`、`.github/workflows/build-ipa.yml`、`BUILD.md`

## 路线 B：GitHub Actions 出 ipa（当前走这条）

### 1. 建一个空仓库

GitHub → New repository → 名字随意（如 `Reloc`）→ **不要**勾选 README / .gitignore / license，保持完全空白。

> 选 Public 的话 Actions 时长完全免费；Private 也能用，但 macOS runner 按 **10 倍**计分钟（免费额度 2000 分钟/月 ≈ 200 分钟 macOS），一次构建一般 5–10 分钟。

### 2. 推代码

在本机打开 PowerShell：

```powershell
cd C:\Users\IT\Documents\deepseek-harness\default-workspace\Reloc-src
git remote rename origin upstream
git remote add origin https://github.com/<你的用户名>/Reloc.git
git push -u origin main
```

推送时会弹浏览器让你登录 GitHub（Git Credential Manager），授权一次即可。

### 3. 配两个 Secret

仓库 → **Settings → Secrets and variables → Actions → New repository secret**，逐条新建（名字必须完全一致，值只粘那段 base64、单行）：

| Name | Value |
| --- | --- |
| `MFI_CERT_B64` | `Reloc-MFi\MFi-credentials-base64.txt` 里 `MFI_CERT_B64` 下面那行 |
| `MFI_KEY_B64` | 同一文件里 `MFI_KEY_B64` 下面那行 |

那个 base64 文件放在**仓库外面**（`..\Reloc-MFi\`），就是为了不会被误提交。私钥别贴进任何 issue、聊天或代码里。

### 4. 跑构建

仓库 → **Actions** → 左侧 `Build Unsigned IPA` → **Run workflow** → Run。

流程：还原凭证 → `xcodegen generate` → `xcodebuild -target Reloc -configuration Release -sdk iphoneos CODE_SIGNING_ALLOWED=NO` → 打包 → 上传 artifact。大约 5–10 分钟。

### 5. 下载并装到手机

1. 进这次 run 的页面底部，下载 artifact `Reloc-unsigned-ipa`（是个 zip，解压得到 `Reloc-unsigned.ipa`）。
2. 按上一条消息的 Sideloadly 流程装：连 USB → 拖 ipa 进去 → 填 Apple ID → Start → 手机上信任证书 → 开开发者模式。

免费 Apple ID 依旧是 7 天有效期，到期重签一次即可。

## 路线 A：有 Mac 时本地构建

```bash
cd Reloc-src
bash build-ipa.sh
# 产物：build/Reloc-unsigned.ipa
```

脚本行为：检查凭证 → 有 xcodegen 就 `xcodegen generate` → xcodebuild（不签名）→ ditto + zip 打包。

## 注意

- **不要**把 `Reloc/Resources/MFi/` 里的两个文件提交上去；`.gitignore` 已经在挡，别删那几行。
- 工作流注入凭证时只打印文件大小，不会回显内容；凭证只存在于当次 runner 上。
- 我这台机器是 Windows，没有 Xcode，**没法预演编译**。第一次跑若报错，把失败步骤的日志贴给我，我按报错改。
- 仓库 README 写明项目已停止维护；Releases 里有作者自己签的现成 ipa，但那套凭证不是你的。
