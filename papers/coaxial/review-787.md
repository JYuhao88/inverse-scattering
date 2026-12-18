# 第 787 轮　逐平面估计英文稿内审

[五页 PDF](../../output/pdf/plane-sections.pdf) · [TeX](plane-sections.tex) · [784](../../notes/reassessment-149/planes-784.md) · [785](../../notes/reassessment-149/sections-785.md) · [窄带替代](../../notes/reassessment-149/collar-786.md)

**范围。** 任意合法同测对，单个球面散射场平方积分控制并体连同所有口袋的远平面面积。使用一个真实实验，\(kR\ge1\)，截面距球心至少 \(8R\)。入射平行于截面时结论退化。稿中给出完整的径向核计算，不要求阅读共轴稿或调和层稿。没有证明一般唯一性。

1. 第 2 节逐源核中的实向量编码和物理复数分开。检查 \(D_v T\) 的两个共轭项、\(1/r_y\) 与曲率系数以及切向级数的第二列。固定 \(N\) 后才求和，极限只用平面上保留下的非负量。
2. 比 784 更紧的配方来自 \(q(q-15)\le(q-1)^2\)，因此相邻权至多 \(1/4\)。球到平面常数为 2，角导总和常数 120，径向修正后 124，法导倒权为 8。球 Hankel 正系数由 [DLMF 10.49.6](https://dlmf.nist.gov/10.49.E6) 和文中三阶常微分方程推导。
3. 第 4 节截断实部正负部分给 \(H^1_0\)，不预设口袋边界光滑。远平面上通量补零连续，允许有正面积的原壁片落在平面中。令 \(h=|m|\)，反射方向的分母是 \(1-n\cdot a\)，角导和径向散度必须共同按两权估计。最后系数约 \(7.3472\)，上取 \(7.5\)，而 \(x^2-7.5xy-4y^2=(x-8y)(x+y/2)\)，故正文常数 64。785 的 121 仍为正确较弱界。
4. 对照 [112](../../notes/audit-20261212/round-112-tilt.md)、[376](../../notes/reassessment-149/slicemode-376.md)、[646](../../notes/reassessment-149/volume-646.md) 和 [648](../../notes/reassessment-149/tail-648.md)。单球二范数直接控制每一个远斜截面，与包围球、谱间隙或总体积界的输入及结论不同。
5. [Colton–Kress](https://doi.org/10.1007/978-3-030-30351-8) 用于基础外问题及 Rellich 引理。另以 single plane wave、Schiffer、volume、plane section、weighted trace、Sommerfeld radiation 和 Helmholtz 检索。复核 [780 文献范围](../../notes/reassessment-149/strategy-780.md)，初查未找到同一整平面正反权估计推同测截面的原文。尚需专门追查限制估计、天线近场变换及几何散射的相关先例。未完成查重，未主张首创。

本稿由 OpenAI Codex 研究、内部反查和写作，文末已披露。一个独立 AI 审过英文全文和常数，另有对 784–785 的分段独查。依赖的 [Lean 4 回执](../../experiments/devcloud/README.md) 只核有限代数，未核改进至 64 的全链。尚无外部同行评审，不是投稿包。未公开。

Tectonic 0.17.0 编译五页 A4，无未定义引用和溢出，逐页渲染检查。PDF SHA-256 为 `4efdfcc4d2aaa39b50bbee673c418ed23af00adf9ac163d04afd8dc594ea8ffe`，TeX 为 `d20c2f8f209d0690dcac170ce3d406555bc925aa4b07dec9181875376f8bcd62`。
