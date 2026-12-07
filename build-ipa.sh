#!/usr/bin/env bash
# 在 macOS + Xcode 环境下构建未签名 Reloc.ipa
# 用法:  bash build-ipa.sh
set -euo pipefail
cd "$(dirname "$0")"

CRED_DIR="Reloc/Resources/MFi"
for f in certificate.p7b identity.pk8; do
  if [ ! -s "$CRED_DIR/$f" ]; then
    echo "缺少 MFi 凭证: $CRED_DIR/$f" >&2
    exit 1
  fi
done

if command -v xcodegen >/dev/null 2>&1; then
  echo "==> xcodegen generate"
  xcodegen generate
else
  echo "==> 未安装 xcodegen，直接使用仓库内已提交的 Reloc.xcodeproj"
fi

echo "==> xcodebuild (Release / iphoneos / 不签名)"
rm -rf build/DerivedData build/Payload build/Reloc-unsigned.ipa
xcodebuild build \
  -project Reloc.xcodeproj \
  -target Reloc \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO

APP="build/DerivedData/Build/Products/Release-iphoneos/Reloc.app"
if [ ! -d "$APP" ]; then
  echo "构建产物不存在: $APP" >&2
  exit 1
fi

echo "==> 打包 Payload"
mkdir -p build/Payload
ditto "$APP" build/Payload/Reloc.app
(cd build && rm -f Reloc-unsigned.ipa && zip -qry Reloc-unsigned.ipa Payload)

echo "==> 完成: $(pwd)/build/Reloc-unsigned.ipa"
ls -lh build/Reloc-unsigned.ipa
