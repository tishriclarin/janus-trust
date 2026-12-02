#!/bin/bash
set -eu
export PATH="$HOME/.cargo/bin:$PATH"
cd "$SRCROOT/../core"
mkdir -p "$BUILT_PRODUCTS_DIR"
libs=()
for arch in $ARCHS; do
    case "$PLATFORM_NAME/$arch" in
        iphoneos/arm64) target=aarch64-apple-ios ;;
        iphonesimulator/arm64) target=aarch64-apple-ios-sim ;;
        iphonesimulator/x86_64) target=x86_64-apple-ios ;;
        *) echo "Unsupported architecture $PLATFORM_NAME/$arch" >&2; exit 1 ;;
    esac
    cargo build --locked --release --target "$target"
    libs+=("target/$target/release/libsecurity_broker_policy.a")
done
xcrun lipo -create "${libs[@]}" -output "$BUILT_PRODUCTS_DIR/libJanusPolicy.a"
