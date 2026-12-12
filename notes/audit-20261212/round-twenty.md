# 第二十轮　真实双壁的法导失配与出射约束

[研究总目录](README.md) · [上轮报告](round-nineteen.md) · [可检索证明依赖图](index.html) · [用量及回执](round-twenty-usage.json)

**一般唯一性未解决。** 固定任意 \(k>0\) 与实单位方向 \(d\)，只用同一束 \(e^{ikd\cdot x}\)。保持两非空有界连通光滑三维声软域、各自外域连通、零总场 Dirichlet 迹、Sommerfeld 出射和全部观测方向复远场相等。没有得到满足这些条件的反例。

## 一　主线现在缺哪一步

设 \(\bar I\subset O\) 严格嵌套且真实匹配。在外域的同一场 \(U\) 在两张实壁上都为零。实部和虚部在夹层独立。双模 \(m=2,r=1\) 时，它们张成全部实 Dirichlet 模态，场在外壁的导数不能再单独配系数。沿用[第七轮的物理校准](round-seven-gap.md)，目标为四维半正定型 \(\mathfrak g\not\equiv0\)，即 \(G_*=\max_{\|B\|=1}\mathfrak g(B)>0\)。本轮没有证明这一全称命题。

**新的严格约束可以同时用于任意重数。** 第十四轮给出了三维普通接触片。从同一物理场的提升 \(F,G\) 取高端法导比值 \(R\)，实壁低端法导记 \(q\)。在该片的开稠密子集，\(R\) 实秩二且 \(|R|\ne1\)。只要 \(q\ne0\)，就有
\[
                  R\ne \bar q/q.
\]
[证明](round-twenty-phase.md)同时处理单触和同侧双触，使用限制在共同零面上的复切向量场及其括号。这是真实场的必要失配，不是 \(\mathfrak g\) 的数值下界。要把它变成矛盾，需要用第二张壁和出射性在同一批点推出相反约束。二维端点片可能全部落在三维片的例外曲面内，不能混用开稠密性。

[反例攻击及物理排除](round-twenty-obstruction.md)给出两个不同层次的检验。

* 光滑局部场及其共轭可有两片实零壁，复共同零面沿二维片不可去。这个模型没有原题的全局单波出射性。仅凭两张局部零迹壁加上端点横截，不能断言共同零面自动可去。
* 对真实物理场，在局部平移柱面片、截弧没有任何解析开弧、低端法导非零、普通横向接触、指定提升及正则共同零图回连凸包外实种子等条件下，逐阶比较同一对场的导数，四阶给出 \(q_{ss}+k^2q=0\)。于是 \((\partial_s^2+k^2)U\) 的实壁 Cauchy 数据为零。延拓至远场，对非平行入射直接矛盾，平行入射则迫使散射修正沿远处整条直线为零，也矛盾。这排除了该配置。一般双壁不保证有这样的平移方向或回连路径。

## 二　其余几何和任意频率

| 起点 | 本轮结论 | 具体限制 |
|---|---|---|
| [普通单触三维边缘](round-twenty-phase.md) | 若两场满足任一非平凡环境全纯关系 \(P(Z,F,G)=0\)，则开稠密子片两场都可去 | 须在安全侧开集成立。在零面上代入两个零不够 |
| [第十九轮的任意匹配对二维片](round-nineteen-exit.md) | [商的有限分支](round-twenty-phase.md)足以推出除低维集以外的延拓，容许平坦、多触、横交 | 尚未从匹配证明有限分支 |
| [实支撑线](round-twenty-ray.md) | 唯一严格椭圆支撑点每个切向上的场比值对半径超越。非零入射投影时两场代数独立。全角相位判据已覆盖精确掠射 | 孤立共同零点仍可能存在，局部解析系数也比有理系数宽得多 |
| [复半径整圈](round-twenty-wind.md) | 非掠射等给定条件下，指定支撑点上每个非空根分支要么覆盖全部切向，要么遇到反向多触或退化 | 缺陷点和无法回到小正半径的分支仍未排除 |
| [任意重数、任意 \(k\)](round-twenty-double.md) | 利用实物理场的截面回流面积上界 \(B\) 定义一维算子。存在 \(N\) 个互不相交的有界零边界腔必有 \(k^2>T_{2N}(B)\) | 阈值依赖真实场，不保证对每个体都能排除。\(T_2\) 用于外伸或横交，无奇交假设 |
| 同一实法导、指定切向 | 在约化实交数为奇的分量上，遗漏一个切向会强迫一个横跨两侧的支撑面零盘族，可用真实两相共同检验 | 未由双模推出奇数交点或盘上符号条件 |

截面谱界的关键是正负试验函数不能各自使用整份截面面积。它对任意比较体给出有条件排除，不依赖高频极限。该分篇第九节的相位扇区与内含体上界为书面推论，未单独送审。尚无经验证的真实算例能量化这项阈值相对既有检验的增益。

## 三　复核边界与消耗

[依赖图](index.html)从初审 1,583 条扩展到 1,807 条接受事实、7,229 条直接依赖。本轮三条并行研究线分别检查局部模型及四阶消元、支撑线绕数和截面谱排除。另做了非线性依赖中绕圈单值性及逆流论证的独立反驳检查。

Danus 原图接受 17 份书面证明。[初次退回](../../experiments/danus/signed-runs/round20-lock/original/verification.json)发现空方向符号错误。固定 \(A=Z_3-iZ_1\) 后应取 \(L=(i,0,1)\) 才有 \(\partial_L=2\partial_A\)，[修订后重审](../../experiments/danus/signed-runs/round20-lock/verification.json)通过。另保留 [local](../../experiments/danus/signed-runs/round20-local/gateway-error)、[algebraic](../../experiments/danus/signed-runs/round20-algebraic/gateway-error) 和 [leafphase](../../experiments/danus/signed-runs/round20-leafphase/gateway-error) 的未入图网关错误，单独重跑入图。以上为 AI 文本审稿，仍可能有误。

[PhaseCubic](../../InverseScattering/PhaseCubic.lean) 的[四项检查](../../experiments/devcloud/20261212T150659Z-2bf28132/lean-target-axioms.log)验证复缩放判别式及横向三阶导数的唯一性。[PhaseLockJet](../../InverseScattering/PhaseLockJet.lean) 的[三项检查](../../experiments/devcloud/20261212T151445Z-b8d03aab/lean-target-axioms.log)从矩阵奇异且相容推出匹配，再验证四阶系数消元和纵向方程的代数步骤。只用 propext、Classical.choice、Quot.sound。[全库构建](../../experiments/devcloud/20261212T151532Z-e8b58d53/run.log)通过 4,097 项，保留既有 TwistingRimPeriod 导入警告。Lean 没有验证矩阵必须奇异、系数分离、几何、解析延拓、谱估计及出射排除的整条推理。

[用量快照](round-twenty-usage.json)记录目标累计 11,444,122 token，较上轮快照增加 713,636。本轮 21 次原生审阅进程的 CLI 合计 1,248,889，第四至二十轮累计 15,229,516。两者统计口径可能重叠，不相加，也不能视为非缓存计费数。实际收益是找出双壁在三维端点必须失配的部位，推翻局部自动延拓猜想，排除一种真实接触配置，并给出不需奇交假设的截面谱检验。本轮不属于仅有等价改写。

## 四　检索和下一轮

检索日期为 2026 年 12 月 12 日。[Shoal 的同题条目](https://shoal.club/JYuhao88/single-wave-inverse-obstacle-scattering)和 [Clopen OP-00559](https://clopen.solutions/OP-00559/) 用于核对问题。[Wang 与 Liu 的 12 月预印本](https://arxiv.org/abs/2612.07683)研究二维等效介质支撑与数值定位，[平面 Schrödinger 单测量](https://arxiv.org/abs/2610.12206)另有不同方程和维数。在本次查阅的 [OpenAI math 公开目录](https://github.com/openai/math/blob/main/overview.tex)及上述条目中，未发现可核验的原题全量词解答。检索不能排除另有新稿。

下一轮优先检验普通单触的真实两端数据。具体目标是在 \(R\ne\bar q/q\) 的开片上，由两个实壁同零及出射表示推出两场可去，或构造依然失配且不可去的物理模型。第二十一轮核对发现，[第十四轮第 5.1 节](round-fourteen-contact.md)已证明在非零空方向导数下，普通三维片的低端投影确实含真壁开集。原稿对此过于保守。该结论不能直接用于二维片，也不提供柱面平移。另需独立处理真实壁已解析、反向多触、一般横交和高重数的剩余分支。最终目标保持进行中。
