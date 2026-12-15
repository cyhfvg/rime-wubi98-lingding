# 元书输入法皮肤

灵定是元书输入法的自定义键盘皮肤。布局、颜色和划动都写在 `jsonnet/`，再生成 `light/`、`dark/` 里的 YAML。

[元书输入法皮肤 v2 文档](https://ihsiao.com/apps/hamster/v3/docs/guides/skins/v2/overview/)

## 如何修改

划动：编辑 `jsonnet/lib/swipeData.libsonnet`。英文键盘的覆盖在 `swipeData-en.libsonnet`，符号页在 `swipeData-symbol.libsonnet`。

长按：编辑 `jsonnet/lib/hintSymbolsData.libsonnet`。

改完后在 `yuan_shu_skin` 目录生成配置：

```bash
jsonnet -S -m . jsonnet/main.jsonnet
```

手机上也可以在皮肤选择界面长按当前皮肤，选择「运行 `main.jsonnet`」。

## 目录

- `jsonnet/keyboard/`：中英文 26 键共用 `letter_26.jsonnet`，另外有数字页和符号页
- `jsonnet/lib/`：颜色、字号、划动、长按、工具栏和高度
- `light/`、`dark/`：生成出的亮色和暗色键盘
- `config.yaml`：皮肤名称，以及手机、平板各方向使用哪一份键盘

高度在 `jsonnet/lib/others.libsonnet`。手机竖屏、手机横屏、平板竖屏各有一档。平板横屏和浮动键盘沿用手机横屏、手机竖屏的高度。

## 打包

在任意目录执行：

```bash
yuan_shu_skin/create_cskin.sh
```

脚本会在仓库根目录生成 `lingding.cskin`，包内只有 `config.yaml` 和亮暗色键盘 YAML。
