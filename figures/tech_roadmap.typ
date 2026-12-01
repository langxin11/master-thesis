// 学术级极简总体技术路线图（Typst 原生 CeTZ 矢量绘制）
#import "@preview/cetz:0.5.3"
#import "/templates/common.typ": fonts

#let tech-roadmap() = {
  // 局部重置正文段落首行缩进与固定行距，避免侵入图内标注
  set par(first-line-indent: 0pt, justify: false, leading: 0.42em, spacing: 0.36em)
  set text(
    font: fonts.songti,
    size: 7.5pt,
    fill: rgb("#1E293B"),
    top-edge: 0.8em,
    bottom-edge: -0.2em,
  )

  // 低饱和冷灰蓝学术配色（黑白打印同样清晰）
  let stage-bg = rgb("#F8FAFC")
  let spine-bg = rgb("#EEF2F6")
  let stage-border = rgb("#94A3B8")
  let divider-col = rgb("#CBD5E1")
  let card-border = rgb("#64748B")
  let arrow-main = rgb("#334155")
  let arrow-sub = rgb("#64748B")
  let title-col = rgb("#0F172A")
  let sub-col = rgb("#475569")

  let stage-x1 = 13.25
  let spine-x = 2.40
  let card-h = 1.22
  let stage-h = 1.65
  let card-xs = ((2.62, 5.82), (6.22, 9.42), (9.82, 13.02))

  let card-box(x0, x1, y-mid, title, sub) = {
    import cetz.draw: *
    let y0 = y-mid - card-h / 2
    let y1 = y-mid + card-h / 2
    rect(
      (x0, y0),
      (x1, y1),
      radius: 1.5pt,
      fill: white,
      stroke: 0.55pt + card-border,
    )
    content(
      ((x0 + x1) / 2, y-mid),
      align(center + horizon)[
        #text(font: fonts.heiti, size: 8pt, fill: title-col, title)
        #v(2.5pt, weak: true)
        #text(size: 7.2pt, fill: sub-col, sub)
      ],
    )
  }

  let draw-stage(y0, label-top, label-bot, cards) = {
    import cetz.draw: *
    let y1 = y0 + stage-h
    let y-mid = (y0 + y1) / 2

    // 外层容器底色与左侧阶段栏
    rect((0, y0), (stage-x1, y1), radius: 2pt, fill: stage-bg, stroke: none)
    rect(
      (0, y0),
      (spine-x, y1),
      radius: (north-west: 2pt, south-west: 2pt, north-east: 0pt, south-east: 0pt),
      fill: spine-bg,
      stroke: none,
    )
    line((spine-x, y0), (spine-x, y1), stroke: 0.5pt + divider-col)
    rect((0, y0), (stage-x1, y1), radius: 2pt, fill: none, stroke: 0.55pt + stage-border)

    content(
      (spine-x / 2, y-mid),
      align(center + horizon)[
        #text(font: fonts.heiti, size: 8pt, fill: title-col, label-top)
        #v(2.5pt, weak: true)
        #text(font: fonts.heiti, size: 7.6pt, fill: arrow-main, label-bot)
      ],
    )

    // 三个串联子模块卡片与内部流程箭头
    for i in range(3) {
      let (cx0, cx1) = card-xs.at(i)
      let (t, s) = cards.at(i)
      card-box(cx0, cx1, y-mid, t, s)
      if i < 2 {
        let next-x0 = card-xs.at(i + 1).at(0)
        line(
          (cx1 + 0.03, y-mid),
          (next-x0 - 0.03, y-mid),
          stroke: 0.55pt + arrow-sub,
          mark: (end: "stealth", fill: arrow-sub, scale: 0.48),
        )
      }
    }
  }

  let inter-arrow(y-top, y-bot, label) = {
    import cetz.draw: *
    let x = 4.22
    let y-mid = (y-top + y-bot) / 2
    line(
      (x, y-top),
      (x, y-bot),
      stroke: 0.65pt + arrow-main,
      mark: (end: "stealth", fill: arrow-main, scale: 0.55),
    )
    content(
      (x + 0.22, y-mid),
      anchor: "west",
      text(size: 7.4pt, fill: arrow-main, label),
    )
  }

  cetz.canvas(length: 1cm, {
    import cetz.draw: *

    // 四层递进研究内容
    draw-stage(7.50, [研究内容一], [Real2Sim 辨识], (
      ([统一多体接触建模], [MJCF/URDF，$J_g (q)$]),
      ([传动摩擦与软垫辨识], [$tau_f (dot(q))$，$b_t, b_theta$]),
      ([带载机械臂参数标定], [$Y(q, dot(q), dot.double(q)) theta = tau$]),
    ))

    inter-arrow(
      7.50,
      6.65,
      [多体接触模型、摩擦死区 $tau_f (dot(q))$ 与软垫阻尼 $b_t, b_theta$],
    )

    draw-stage(5.00, [研究内容二], [采样与防滑力控], (
      ([6-DoF 采样与重排序], [$R_"tail" < D_"throat"$，$phi_"ecc"$]),
      ([摩擦前馈复合力控], [$tau_"ff" (dot(q)_"ref")$，$dot(F)_"ref" gt.eq -r_"dec"$]),
      ([质心辨识与防滑调控], [$hat(L)_"cm"$，$delta d = hat(L)_"cm" - L^*$]),
    ))

    inter-arrow(
      5.00,
      4.15,
      [可行偏心握姿 $L^* = L_"pivot"$、静态扭矩初值 $b_tau (0)$],
    )

    draw-stage(2.50, [研究内容三], [视触融合重定位], (
      ([多速率异步 KF/EKF], [$b_tau (0)$，$tau_n (t) plus.o alpha_k$]),
      ([可行域判定与调速], [$L_min lt.eq hat(L)_"cm" |cos alpha_0| lt.eq L_max$]),
      ([前瞻预测制动锁紧], [$|alpha_"target" - hat(alpha)| lt.eq |hat(omega)| t_"brake"$]),
    ))

    inter-arrow(
      2.50,
      1.65,
      [对齐装配轴向的目标握姿 $hat(alpha) approx alpha_"target"$ 与稳态锁紧态],
    )

    draw-stage(0.00, [研究内容四], [分层顺应插装], (
      ([双速率分层阻抗控制], [臂端阻抗 $plus.o$ 指尖力控]),
      ([防顶歪触觉保位顺应], [$(F_t, tau_n)$ 增力保位导引]),
      ([虚实闭环消融验证], [抓—运—调—装统计评测]),
    ))

    // 右侧嵌套无交叉跨层通道（C2 -> C4 内环，C1 -> C4 外环）
    let x-inner = 13.95
    let x-outer = 15.05

    // 内通道：研究内容二 -> 研究内容四
    line(
      (stage-x1, 5.825),
      (x-inner, 5.825),
      (x-inner, 1.08),
      (stage-x1, 1.08),
      stroke: (paint: arrow-sub, thickness: 0.58pt, dash: "dashed"),
      mark: (end: "stealth", fill: arrow-sub, scale: 0.52),
    )
    content(
      (x-inner, 3.325),
      box(fill: white, inset: (x: 2pt, y: 2pt))[
        #align(center)[
          #text(size: 7pt, fill: arrow-main)[高频防滑\ 力控内环]
        ]
      ],
    )

    // 外通道：研究内容一 -> 研究内容四
    line(
      (stage-x1, 8.325),
      (x-outer, 8.325),
      (x-outer, 0.57),
      (stage-x1, 0.57),
      stroke: (paint: arrow-sub, thickness: 0.58pt, dash: "dashed"),
      mark: (end: "stealth", fill: arrow-sub, scale: 0.52),
    )
    content(
      (x-outer, 7.075),
      box(fill: white, inset: (x: 2pt, y: 2pt))[
        #align(center)[
          #text(size: 7pt, fill: arrow-main)[负载与臂端\ 动力学参数\ $hat(theta)_"arm"$]
        ]
      ],
    )
  })
}
