# 三维单平面波反散射唯一性 · 接管页

2026-12-16，main 基线 f25306b2（第 88 轮）。先读 [AGENTS.md](AGENTS.md)、[原题](experiments/danus/single-wave-uniqueness/PROBLEM.md)，按需查 [旧研究索引](notes/audit-20261212/README.md) 和 [第 148 轮及以前交接原件](STATE_THROUGH_148.md)。无需旧会话。

**原题未决。** 任意给定 \(k>0,d\in S^2\) 实，同一束 \(e^{ikd\cdot x}\)，三维有界连通光滑声软体且外域连通，全方向复远场相同是否推出同域，或有精确反例。一般严格嵌套缺排除物理外法导落入完整夹层迹空间，互不包含缺排除两侧同时弱拼接。等场直接只在无界公共外域。不得假定反例可变形或逼近临界几何。

## 第 174 轮 · 当前交接

[固定全角数据，改变两相时延](notes/reassessment-149/tune-174.md) · [真空的逐层质量约束](notes/reassessment-149/tube-174.md)

允许负半定秩至多四的实非局部势时，整个单频算子不变，仍可调节两相时延至任意大的正矩阵。真空逐层质量不等式在固定管内与这些列有严格正距离，适用于管内有其他零壁的情形，并把指数代价定位到第二个四分之一波长带。两稿经独立 AI 反查。这不是原题反例，未排除实际层质量够大的固定对。

**第 175 轮**　按期重审八域、十三方向及 167–174 轮，检验能否由公开数据和负能量真空方程算出差室质量上限，停止只优化高频必要常数。

## 第 173 轮 · 阶段记录

[三域相减、酉分解及方向检验](notes/reassessment-149/delay-173.md)

给出任意单频的两实相时延差恒等式，适用严格嵌套、公开横交及口袋。对任意近极点聚簇，局部酉分解在角截止后只留多项式误差。公共响应须被两件在同一输入上支配，单行时有指数方向限制。各节有独立 AI 反查。尚允许完全对齐和足够正差。

**第 174 轮**　对抗检验时延能否独立排除匹配，寻找保留完整复零迹及时延的弱化模型，精确定位不可替代的局部真空条件。随后按期重审全部路线。

## 第 172 轮 · 阶段记录

[扣除指定极点后的体积界](notes/reassessment-149/mass-172.md) · [三域调谐与多极点](notes/reassessment-149/width-172.md) · [孤立秩一辐射](notes/reassessment-149/unitary-172.md)

任意固定对高频同测要求至少一件有极点进入与实轴相切的指定圆盘，若弱实相指数大则有二维要求。小实相分支另要求三外域各自按自身半宽调谐，允许任意多重聚簇。孤立秩一时还强迫角留数在投影外形成指定相位与强度。各主文有局部独立 AI 反查。未排除调谐成功或孤立的低频同测。

**第 173 轮**　利用差室的两列质量与三域实际散射算子的频率导数，检验多件极点能否同时满足跨域关系，避免分别估计后丢掉相消。

## 第 171 轮 · 阶段记录

[三相采样与非线性局部唯一性](notes/reassessment-149/phase-171.md) · [半带与插值](notes/reassessment-149/ray-171.md) · [固定内件全阶控制](notes/reassessment-149/control-171.md)

固定真空内件、正净空和非零余差。可在任意预定有限阶实范数下微调一次投影而不改当前余差。若小形变的新余差能延拓穿过指定复极点，则形变为零。任意指定有限维修正另有全阶代价。各主步骤有独立 AI 反查。极点由投影制造，零余差时不能照搬，无原题反例。[三相代数与归纳](InverseScattering/PhaseSampling.lean)已过远端全量构建及公理查询，解析步骤未形式化。

**第 172 轮**　回到任意固定对。用实轴通量和真实极点宽度检验第 170 轮双峰及两相放大。调谐能否跨两件成立仍需研究。

## 第 170 轮 · 阶段记录

[实平面上的压力权重](notes/reassessment-149/polarized-170.md) · [最弱实相与双向圆盘读数](notes/reassessment-149/quadrature-170.md) · [波长剖面和近极点](notes/reassessment-149/escape-170.md)

任一固定 N 或 X，辐射满秩时可由室模恢复两实列相对权重，叠加分片指数代价。秩一须两件内共振。若有一实相隐藏法导不够大，正反远幅在几何投影外同一开圆盘上须逼近指定常相，且两件及公共外域均须指数近出射极点。光学式容许双峰，真实陷获分支仍未排除。两份双峰推导相互核对，权重及圆盘有独立 AI 反查，旧预解界为条件依赖。

**第 171 轮**　转到固定真空内件的反例路线，检验当前余差的全阶可达性和非线性局部像，追查人为选投影造成的障碍。

## 第 169 轮 · 阶段记录

[单曲线的极点与椭圆截面](notes/reassessment-149/curve-169.md)

在公开壁一点有指定亚纯曲线全阶数据时，隐藏壁的复距离零集必须隔开实芽和非退化极点。非圆椭圆给同一实截面的双曲线区域，严格嵌套时一端数据强迫两支都命中，适用于所有波数和实方向。没有从任意光滑壁得到这类曲线。主证明 §§1–3 有局部独立 AI 反查。

**第 170 轮**　回到任意固定对。用第 168 轮的法向和背向压力约束检查实际两室模，寻找必须在两个独立实方向上同时出现的代价。若只得到同一二范数，切到非球反例线，检验固定内壁控制的衰减率和全尾。保留第 169 轮的非各向同性极点作为几何分支。

## 第 168 轮 · 阶段记录

[隐藏支撑与分片指数代价](notes/reassessment-149/support-168.md) · [背向片定位](notes/reassessment-149/patch-168.md)

任一固定不同对若同测，隐藏壁与公开支撑在每个方向均有严格间距。原方向共同复根给隐藏法导的分片指数下界，允许非星形、口袋及多簇。动量和差室应力还要求背向区承担足够压力。主文有独立 AI 反查。一般陷获可能允许指数增长，单频未决。

**第 169 轮**　从暴露点的一条解析曲线检查复奇异圆是否必须撞到隐藏层在同一实平面的切片，比较共轴稿与第 113 轮。

[第 168 轮及以前的逐轮交接原件](STATE_THROUGH_168.md)。[164 正定性](notes/reassessment-149/coercivity-164.md)允许任意非星形填充体，[两件合并](notes/reassessment-149/hidden-164.md)与[二重环体](notes/reassessment-149/tori-164.md)有实际排除。尚不知如何在一般几何中约束指数放大的模。

[165 全球实零图](notes/reassessment-149/seed-165.md)可在有限点真精确化，内件面积趋零。[166 二重室外迹](notes/reassessment-149/modal-166.md)及[167 光学切行](notes/reassessment-149/tangent-167.md)说明预设有限检验可被不同内件逐级通过。严格区分模态辐射与实际物理远幅，停止堆叠固定有限清单。

## 主线与证据

[第 157 轮](notes/reassessment-149/strategy-157.md)及[第 166 轮全面重审](notes/reassessment-149/strategy-166.md)复核[八域地图](notes/reassessment-149/literature/README.md)、[十三候选](notes/reassessment-149/candidates.md)、[最短依赖图](notes/reassessment-149/graph.md)及[反模型](notes/reassessment-149/models.md)。两轮只得等价式就换方向，五轮无推进则独立复审前提，第 176 轮前再作全面重审。

* [153 单侧切割](notes/reassessment-149/public-153.md)给有限清单，不能从单侧得到同测。[155 实势](notes/reassessment-149/nested-155.md)区分局部与闭面。[156 见证](notes/reassessment-149/witness-156.md)未排除孤立原子。
* [154 反例](notes/reassessment-149/counter-154.md)与[158 换元](notes/reassessment-149/moving-158.md)排除保留指定读数的同尺度右逆，仍允许变尺度及纯轴对称。没有全球实零图或完整解析尾。
* [159 出射余量](notes/reassessment-149/dominant-159.md)与[160 体积版](notes/reassessment-149/chords-160.md)覆盖原子占一半的端点。在纯束上优先用旧容量界。
* [161 共同压力](notes/reassessment-149/hull-161.md)用填充体支撑函数和下游柱得到严格容量余量。[162 双侧二重与球壳](notes/reassessment-149/resonance-162.md)给成功和失效的真几何。第 163 轮的内点检验不需共同群，但仍需逐室消去。

[第 163 轮逐轮交接原件](STATE_THROUGH_163.md) · [第 156 轮交接原件](STATE_THROUGH_156.md) · [详细记录](notes/reassessment-149/README.md)。这些 PDE 论证属纸笔研究，152–156、159–162、164–166、168 主文及 169 §§1–3 有局部独立 AI 反查，未复核全部旧依赖。

## 论文与核验

[共轴审稿版](output/pdf/coaxial-drift.pdf#page=41)、[149 上确界](papers/coaxial/review-149.md)、[163 局部带与有限群](papers/coaxial/review-163.md)和[169 单子午弧与整圈区别](papers/coaxial/review-169.md)，未改 TeX、未投稿。以[第 148 轮前核验明细](STATE_THROUGH_148.md#论文与核验)和[远端回执](experiments/devcloud/README.md)界定 Lean 范围。[DominantAtoms](InverseScattering/DominantAtoms.lean) 核对第 156 轮行占优与维数界，[FinitePressure](InverseScattering/FinitePressure.lean) 仅核对紧性取有限参数及光学切行平方差。[全量构建](experiments/devcloud/20261216T075400Z-dfcf1bf0/run.log) 4244 项通过，旧 TwistingRimPeriod 弃用警告仍在。新重算仅走 orbenchtest。无完整 PDE 形式化或同行评审。原 Goal 已恢复 active，未更换目标或标记完成。

## 工作区保护

保留全部旧修改及未跟踪文件，包括 PROBLEM.md。归档 STATE_THROUGH_148.md 与旧交接逐字节相同。[恢复规则](STATE_THROUGH_148.md#工作区保护)适用于 .git/research-checkpoints/，只能在另一个空副本恢复。保留 r149 起逐轮检查点，r174 为本阶段交接，请按 r 编号选最新已核验目录。未暂存、提交、推送或对外发布。
