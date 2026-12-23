// ============================================================
// qq-group.typ: QQ 交流群二维码卡片（Typst 排版）
//
// 生成 README 用图片：
//   typst compile assets/qq-group.typ assets/qq-group.png --format png --ppi 240
//
// 换群只改 qq-link，重新编译即可。
// ============================================================

#import "@preview/qrypst:0.1.1": matrix

// ---- Typst 品牌色 ----
#let teal = rgb("#239DAD")
#let ink = rgb("#1F2328")
#let muted = rgb("#5B6B70")
#let hairline = rgb("#DCEAED")

// ---- 内容 ----
#let qq-link = "https://qm.qq.com/q/JwOwXfILCy"

// ---- 尺寸 ----
#let module = 1.45mm   // 二维码模块边长
#let quiet = 3.2mm     // 二维码留白（≈2 模块）
#let card-pad = 4mm    // 卡片内边距

// 二维码：由 qrypst 编码，圆角方块绘制（纯 Typst，无位图）
#let qr(payload) = {
  let m = matrix(payload, ecc: "M")
  let n = m.len()
  pad(left: quiet, right: quiet, top: quiet, bottom: quiet, grid(
    columns: (module,) * n,
    rows: (module,) * n,
    row-gutter: 0pt,
    column-gutter: 0pt,
    ..m.flatten().map(dark => rect(
      width: module,
      height: module,
      radius: module * 0.18,
      fill: if dark { ink },
      stroke: none,
    )),
  ))
}

// 底部徽标：Typst 主色胶囊
#let badge(body) = box(
  fill: teal,
  radius: 2pt,
  inset: (x: 3.2pt, y: 1.4pt),
  text(size: 6pt, fill: white, weight: "bold", tracking: 0.3pt, body),
)

#set page(
  width: module * 29 + 2 * quiet + 2 * card-pad + 2.6mm,
  height: auto,
  margin: 1.3mm,
  fill: white,
)

#block(
  width: 100%,
  stroke: 0.6pt + hairline,
  radius: 6pt,
  inset: card-pad,
  align(center, stack(
    dir: ttb,
    spacing: 0pt,
    qr(qq-link),
    v(7pt),
    text(size: 11pt, weight: "bold", fill: ink, font: ("DejaVu Sans", "SimHei"))[QQ 交流群],
    v(4pt),
    text(size: 6.5pt, fill: muted, font: ("DejaVu Sans", "SimHei"))[modern-upc-thesis · 扫码加入],
    v(7pt),
    badge[Typst],
  )),
)
