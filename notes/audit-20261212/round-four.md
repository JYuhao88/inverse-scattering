# 第四轮研究报告　同一对夹层模态在两张壁上的完整微分迹

2026 年 12 月 12 日　基线 33309b5 · [接管审计](README.md) · [第三轮](round-three.md) · [离线证明依赖图](index.html#7448d74a6d0b2930) · [验证记录](../../experiments/devcloud/README.md)

**原题未判定。** 本轮得到可排除候选的双壁微分关系、一个不限入射角的方位谱定理，以及正交横交线的新几何障碍。最能改变主攻方向的结果是一个严格对照。真实解析双壁有完整的二重共振，可以通过每一阶常系数微分秩检验，却在所有真实方向上都不匹配。因而继续增加这类秩检验的阶数不能独自完成证明。

## 1　没有改动的量词和核心缺口

对每个 \(k>0\)、每个固定实单位向量 \(d\)，任意两个非空、有界、连通、光滑三维域，各自外域连通，入射都是 \(p=e^{ikd\cdot x}\)，壁上总场为零，散射部分满足 Sommerfeld 出射条件。比较的是全观测方向的复远场。目标是由远场相同推出两域相同，或给出满足上述条件的一组不同域。文中的变形、辅助入射和正问题均为证明工具。

严格嵌套 \(I\Subset O\) 时，记 \(m\) 为夹层 \(Q=O\setminus\bar I\) 在 \(k^2\) 处完整实 Dirichlet 重数，\(r\) 为用全部模态的外壁 Neumann 迹生成的出射单层势在 \(O\) 内的最大共同微分不变子空间的复维数。[前两轮归约](round-two-first-step.md)在 \(m=2\) 时给出 \(r=0\) 或 1。若 \(r=1\)，稳定指数为 \(p_z=e^{ikz\cdot x},\ z\cdot z=1\)。存在某一真实方向匹配当且仅当 \(z\) 为实；指定的 \(d\) 还要等于它。[第三轮四维半正定型](round-three-gap.md)满足
\[
 \mathfrak g\not\equiv0
 \iff \Im z\ne0
 \iff \mathcal J\not\equiv0 .
\]
**尚缺的命题**是每一对这样的真实双壁都不可能有实 \(z\)。尤其当共同等距群只有一维固定方向时，稳定指数一旦存在就必为实。此支必须证明稳定空间为零。高重数与一般横交仍有独立缺口。

## 2　研究结果与实际排除范围

|问题|得到的结果|不能推出什么|
|---|---|---|
|微分以后保留两端的全部点值，能否迫使新模态出现？|[常系数微分秩](round-four-jets.md)证明，任一活跃室、任意重数、每阶 \(N\)，匹配相位对的联合迹秩至少 \(2(N+1)^2-m_L\)。二重时核只剩常数对，任一实基均可测试。|复指数也通过。已假设 \(r=1\) 时这一检验本身不区分真假。|
|秩条件的逆命题在真实几何上如何？|[非球二重对照](round-four-control.md)用完整谱调谐得到严格凸解析双壁。删掉可数个参数后，同一几何同时通过所有阶联合迹和单壁秩检验。对所有实方向，真实物理迹与模态空间仍有严格正距离。|对照的 \(r=0\)，没有推翻 \(m=2,r=1\) 的猜想。去除共同对称性的补充为书面推导。|
|如何在未积分的迹中使用 \(\lvert p\rvert=1\)？|[有限方位谱刚性](round-four-cylindrical.md)去掉原有的轴向入射前提。对任意直线，若远场的方位角 Fourier 阶有限，必为轴向入射且实体绕它旋转不变。由此得到轴向平移、旋转生成元混合的双壁秩排除。|无限方位谱只是必要条件之一。共同旋转轴上必须保留轴向例外。|
|物理出射约束是否能只保留切向部分？|[切向检验](round-four-cauchy.md)给出外部 DtN 的精确核和两个复标量函数的稳定估计，对所有重数成立。只固定一个投影，在单壁全密度空间有无限维伪解。|拉回同一夹层后两壁检验的核相同，简单相加不产生新正性。单壁任意密度的伪解未在双壁实现。|
|共轭模态也满足额外线性闭合会怎样？|[体势推论](round-four-volume.md)证明，若两端都满足文中式 (1) 且压力有横向分量，系数由一个共同向量确定，\(V_Qp\) 在 \(I\) 中必须是 \(p\) 的常倍。|附加闭合尚无普遍依据。体势内部分支不能直接当作外域出射解。|
|横交是否有与重数、消失阶无关的排除？|[正交交线](round-four-crossing.md)消去两个不同的首项阶，得到两条第五阶条件。对可达闭正交交线且适配法框旋转率处处非零的分支，其中一个加权积分非零便排除一切 \(k,d\)。给出了通过旧周期检验却被新式排除的真实几何。|没有覆盖其他交角和全部扭率退化。有限阶扭率零点的留数版单列为书面推论。|

**新的条件性严格正性。** 在 \(m=2,r=1\) 上，选一条不是两体共同旋转轴的直线。在以该轴为第三坐标的坐标系中，设 \(T=\partial_3,\ X=x_1\partial_2-x_2\partial_1\)。若对夹层任意实基 \(w_1,w_2\)，查到某对不全为常数的二元多项式使
\[
 \left.[P(T,X)w_1+Q(T,X)w_2]\right|_{\partial I\sqcup\partial O}=0,
\]
则 \(\mathfrak g\not\equiv0\)。因为零型会给出真实入射，从而迫使两域都绕此线旋转不变。没有证明任何候选都必有这类多项式关系，也没有展示满足 \(m=2,r=1\) 的非空几何族。该推论不能算作已排除整个最小分支。

## 3　从原题倒推

~~~mermaid
flowchart TD
 A["不同域同束实入射，完整远场相同"] --> B["公共外域中总场相同"]
 B --> C["严格嵌套"]
 B --> D["非包含与横交"]
 C --> E["每室一对独立真实相位及两端零迹"]
 D --> E
 E --> F["全部常系数微分迹的秩下界"]
 H["非匹配的完整二重双壁也能通过全部阶"] -. "阻断逆推" .-> F
 E --> G["平移和旋转生成元的双壁秩下界或共同轴向例外"]
 D --> I["可达闭正交交线且旋转率非零"]
 I --> K["两条独立第五阶条件"]
 C --> L["二重且稳定核一维"]
 C --> M["高重数，需寻找指定入射对应的相位平面"]
 L --> N["同一系数向量落在两端切向检验核中"]
 N --> O["待排除实稳定指数，等价于排除四维零型"]
 N -. "仅当共轭相位还额外闭合" .-> P["有条件的壳体体势限制"]
 classDef open fill:#ffe5d8,stroke:#ac4c2c
 class M,O,P open
~~~

图中列的是证明义务。每条原生审稿的前驱和原文另见[可检索依赖图](index.html)。高重数情形若只挑一对模式做测试，没有消除其余可能的物理相位平面。一般横交还需要处理全部活跃室的贴合。

## 4　验证边界和开销

本轮沿用原 Danus 项目，冻结的 1,583 节点审计快照未改。新增资料截止验证 7a09af47eac933bf，图合计 1,608 个接受节点、6,625 条直接前驱边。数量只用于核账。下表的接受均指独立 AI 审稿及网关写入。

|主题|原生事实|回执|
|---|---|---|
|联合迹秩|[7448d74a6d0b2930](../../experiments/danus/signed-runs/round4-jets/7448d74a6d0b2930.md)|[修正后接受](../../experiments/danus/signed-runs/round4-jets/receipt.json)，[首审指出复共轭增长率错误](../../experiments/danus/signed-runs/round4-jets/original/verification.json)|
|真实二重对照|[0cef0d56ca383c57](../../experiments/danus/signed-runs/round4-jet-control/0cef0d56ca383c57.md)|[回执](../../experiments/danus/signed-runs/round4-jet-control/receipt.json)|
|方位谱与柱坐标微分|[63bb1c478263b96b](../../experiments/danus/signed-runs/round4-cylindrical/63bb1c478263b96b.md)|[回执](../../experiments/danus/signed-runs/round4-cylindrical/receipt.json)|
|切向主定理|[7800b581e06fa66b](../../experiments/danus/signed-runs/round4-cauchy/7800b581e06fa66b.md)|[回执](../../experiments/danus/signed-runs/round4-cauchy/receipt.json)|
|横交第五阶排除|[47d447076321bc4c](../../experiments/danus/signed-runs/round4-crossing/47d447076321bc4c.md)|[回执](../../experiments/danus/signed-runs/round4-crossing/receipt.json)|

[自适应选轴提案](round-four-cauchy.md)两次有独立报告写下 correct，随后 Codex 进程均提示输入可能违反使用政策，网关返回 HTTP 500。两次均无事实 ID、无验证账本 ID，依赖图单列网关错误。未追加重试。未送审推论在各页标明。

[Lean 4](../../InverseScattering/TwoWallDifferentialRank.lean)验证从合成单射到核、秩、二重刚性的线性代数。[全库构建](../../experiments/devcloud/20261212T043022Z-0ee27722/run.log)完成 4,065 项任务，[七项公理检查](../../experiments/devcloud/20261212T043022Z-0f681c0f/lean-target-axioms.log)只用标准公理。保留一项既有弃用警告。解析延拓、边界微分、谱调谐和几何排除仍为书面证明。

**资源口径。** [本轮用量快照](round-four-usage.json)在本目标开始后 1,239 秒记录到目标累计 748,301 tokens。另从 8 个原生审稿 CLI 日志的 tokens used 行合计 473,341，含一次退回及两次未入图。快照列出运行编号和日志摘要哈希。两种计数没有可证实的去重关系，不相加，不折算为非缓存 token 或费用。历史三轮未并入。这笔工作的主要收益是划清常系数微分的能力边界、给出可实现的反面检验、补上斜入射和一类横交排除。它没有消除严格嵌套的最后一步。

## 5　同期外部复查与下一轮取舍

[AIM 054](https://github.com/MColbrook/AIM/blob/main/problems/054-single-wave-obstacle.md) 和 [Clopen OP-00559](https://clopen.solutions/OP-00559/) 仍列作开放问题。[Left to Solve 提案](https://github.com/lefttosolve2/open-math-agents/pull/139165)页面显示 Open。查到的[单入射弹性波结果](https://arxiv.org/abs/2610.11535)针对二维无牵引多边形，[平面 Schrödinger 问题](https://arxiv.org/abs/2610.12206)对每对配置构造边值，[广义阻抗结果](https://arxiv.org/abs/2604.12835)使用多面体几何。这些量词没有覆盖本题。复查了 [OpenAI 数学成果与形式化目录](https://github.com/openai/math) 和 [Danus 工作流](https://github.com/frenzymath/Danus)，本次检索未找到可核验的同量词证明或反例。检索未命中不能证明不存在新解。

**下一轮决策。** 主线停止升高常系数微分阶数。优先处理 \(R_d\) 在同一真实二重迹空间上的系数约束，尤其是共轭残差不满足额外闭合的一般情形。另一条路线研究共同复零迹能否延拓至无穷远，先标出分支会在何处遇到内壁源的奇性，避免把有限方位谱的多项式消元直接移到无限级数。横交继续检查扭率退化。第三轮没有排除一般几何类，本轮已有新的横交排除及严格反向对照，最小嵌套分支仍无普遍排除，故主线立即换方法。最终目标保持进行中。
