# gpui-lamina-fonts

[![CI](https://github.com/elementarystream/gpui-lamina-fonts/actions/workflows/ci.yml/badge.svg)](https://github.com/elementarystream/gpui-lamina-fonts/actions/workflows/ci.yml)

The fonts that [gpui-lamina](https://github.com/elementarystream/gpui-lamina) can bring to an app on Windows and Linux. Each is a crate of its own, so that an app only downloads what it uses.

| Crate | Font | Scripts | Size |
| --- | --- | --- | --- |
| `gpui-lamina-pretendard` | Pretendard 1.3.9 | Latin, Greek, Cyrillic, Korean | 6.7 MB |
| `gpui-lamina-pretendard-std` | Pretendard Std 1.3.9 | Latin, Greek, Cyrillic | 0.9 MB |

A crate has the name of the family in `FAMILY`, the variable TrueType file in `FILE`, and the license of the font in `LICENSE`. They depend on nothing, so other programs can use them, too:

```rust
use gpui_lamina_pretendard::{FAMILY, FILE};

cx.text_system().add_fonts(vec![FILE.into()])?;
```

## License

The code is under the MIT license, see `LICENSE`.

The fonts are the unchanged files of [Pretendard](https://github.com/orioncactus/pretendard) by Kil Hyung-jin, under the SIL Open Font License 1.1. An app that has one of them in it must ship the `LICENSE-PRETENDARD` of its crate.
