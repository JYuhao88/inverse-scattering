# 第 1531 轮　覆盖阈值的两侧与真实出射场

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [上轮](decision-1530.md) · [接管](../../CURRENT_STATE.md)

**原题未决。** 沿用 [1530 指定的完整几何](shell-1530.md)，固定 \(\beta=1/4\)，改变高角阶项的系数 \(1<c<e^{\beta}\)。内件严格凸且外件关于每个内点严格星形。令 \(c_*=\beta/(1-e^{-\beta})\)。对每个固定 c 和一切充分大 n，得以下纸笔结论。

* \(c<c_*\) 时有[实际调和势的覆盖、全频出射收缩和同测排除](threshold-1531.md)。关键是[按轨道调转速](orbit-1531.md)，在球面上给出光滑图，整数圈数仍保持每一点严格均匀分布。单一转速的范围较小。
* \(c>c_*\) 时同一覆盖不可能，即使允许有角凸体。这否定了严格星形加凸内芯即可保证 h 覆盖的猜想。[上分位加强](tails-1531.md)适用于一般覆盖分布。对这一例族完整平均已经足够反证。临界等号在覆盖问题中保留。上侧没有任何同测存在性结论。

[Danus 提案](../../experiments/danus/signed-runs/round1531-oscillator/proposal.json)和[签收](../../experiments/danus/signed-runs/round1531-oscillator/gateway-01.json)已查项目事实图，事实 5f6b2e096961ffff，核验 dbc3ff85c961c705，只涉及随机图的均匀性、整圈数、两极过渡和导数估计。原符号识别警告保留。[Lean 两个声明](../../InverseScattering/GaugeTails.lean)经 [orbenchtest](../../experiments/devcloud/README.md#round-1531) 构建和公理审计，初次引理名错误的原稿、日志也保留。形式化范围是同质量事件的积分比较和次可加性。其余几何及出射依赖仍需独立审查。

下一项　允许覆盖势偏离调和函数，精确处理积分余项和边界总质量，争取直接越过表示的临界振幅。
