# 三维单平面波反散射唯一性 · 接管页

2026-12-16，main 基线 f25306b2（第 88 轮）。先读 [AGENTS.md](AGENTS.md)、[原题](experiments/danus/single-wave-uniqueness/PROBLEM.md)，按需查 [旧研究索引](notes/audit-20261212/README.md) 和 [第 148 轮及以前交接原件](STATE_THROUGH_148.md)。无需旧会话。

**原题未决。** 任意给定 \(k>0,d\in S^2\) 实，同一束 \(e^{ikd\cdot x}\)，三维有界连通光滑声软体且外域连通，全方向复远场相同是否推出同域，或有精确反例。一般严格嵌套缺排除物理外法导落入完整夹层迹空间，互不包含缺排除两侧同时弱拼接。等场直接只在无界公共外域。不得假定反例可变形或逼近临界几何。

## 第 197 轮 · 当前交接

[单个真实场的零面面积](notes/reassessment-149/area-197.md) · [有限上界与上半连续](notes/reassessment-149/upper-197.md) · [多件的定向计数](notes/reassessment-149/count-197.md)

任意给定真实场的外域复零面面积有限，可从相位无关的模长薄层积分恢复，给有限上界并在光滑形状空间上半连续。任何同测伸出件都需付出由两实相体积与相对等周给定的面积，允许公共口袋，不预设形状。按局部有向侧计数还能限制同测体数。尚无全场通用的严格面积上界。

**第 198 轮**　将面积代价局部化到任意非零有界分支的形状与全部谱信息，尤其检验能否在真空零面存在时仍严格拒绝。反查上界及侧数。保留第 196 轮从外件向内的临界球路线和独立反例路线。

## 第 196 轮 · 阶段记录

[对数模的实零面积分判别](notes/reassessment-149/log-196.md) · [正系数延拓半径与临界球](notes/reassessment-149/radius-196.md)

任一真实场芽的实球延拓半径由强度导数正系数给出。对固定外件查严格内件，每个中心要么在外件内部检出对数模梯度局部不可积，要么到内件距离即临界半径、每个实投影同半径且边界系数快速衰减。在开中心集上均无内部证据时，强制恢复内壁的处处非解析开片。经独立 AI 反查。未排除局部零片与临界光滑接触。

**第 197 轮**　换到真实内件一侧。把局部零片存在改成全场零片面积公式，检验带口袋的任意伸出比较件必须付出的相对周长。

## 第 195 轮 · 阶段记录

[实图最高非零子判别式](notes/reassessment-149/disk-195.md) · [流体侧切球与有限阶界](notes/reassessment-149/tangent-195.md)

对固定真空延拓场，用无实解析零片代替子午复零点孤立性，给任意 Lipschitz 小图正面积比例的幂下界。以流体侧切球得到 C^s 及 Gevrey 图代价。场有界时，尺度归一后各阶一致光滑的最远点图必须缩至 Oε(N^{-1+ε})，不再要求解析。需外场能延拓到相应紧环。主步骤经独立 AI 复核。

**第 196 轮**　在任意给定的真实壁点上，把切球横模的衰减阶与物理壁的单侧光滑性精确联系，保留分析半径临界时的检验。

## 第 194 轮 · 阶段记录

[复直线与任意薄的平面缝](notes/reassessment-149/reach-194.md) · [实轴两侧受阻后的绕行](notes/reassessment-149/detour-194.md)

对固定解析外壁，从公开零芽在正则复面上转入一条直线，得到所有正波数、所有实方向的几何排除。允许三维净空趋零，并给出两条实射线都被挡住、复参数仍可绕行的真实横交例。不能把特征圆触壁当作场奇性，也未知一般壁是否提供入口。

**第 195 轮**　回到独立真空反例。用外侧切球及实球谐展开测试有限阶光滑和 Gevrey 尺度，检查强角权球邻域以外还需要什么。

## 第 193 轮 · 阶段记录

[第 193 轮全面战略重审](notes/reassessment-149/strategy-193.md)

逐条重审八领域、十三项，区分给定固定对、设计参考体和每级更换反例候选。复核共轴稿首极小值与角平移。两刀交比的代数和极限已用 Lean 核对，全量 4246 项通过。原题仍未解决。

**第 194 轮**　检验复化壁中直线能否绕过窄口和深室，区分特征圆与三维净空。随后检验有限阶真空匹配是否需要解析壁。下一次全面重审不迟于第 202 轮。

## 第 192 轮 · 阶段记录

[法导四阶与小值面积](notes/reassessment-149/jet-192.md) · [真管入口的精确指数](notes/reassessment-149/entrance-192.md) · [有限角阶与真空退化](notes/reassessment-149/vacuum-192.md)

给定光滑壁可由真实法导小值面积 o(ε) 排除公开横交。四阶检验给 O(ε^{5/4}) 和统一有限零点，在任一有界频带、全部方向上为开稠密性质。真管起点的横模上极限指数为零，和有限横模的重合可直接拒绝匹配。固定强角权外件仍有各有限阶真空精确匹配，最远点解析图需退化或局部场放大，未得到一个全阶内件。法导方案与真空稿有独立 AI 反查。

**第 193 轮**　全面重审八领域与十三项。精查局部延拓障碍能否传给一般固定件，分开解析族、一般位置与原量词。检查共轴论文依赖。

## 第 191 轮 · 阶段记录

[复余弦路径与口袋](notes/reassessment-149/public-191.md) · [变角度的单点检验](notes/reassessment-149/local-191.md) · [多截面插值](notes/reassessment-149/many-191.md) · [直管两个入口](notes/reassessment-149/twocuts-191.md)

为任意参考体在任意有限阶邻域内选同一张实解析壁，每个指定开片内可放有限点，覆盖全部 k≤K 和实方向。由两条复特征边回到一条实法线，排除所有严格内件及外侧可达半径至少 ρ 的横交件。第 7 轮已有稠密性，本轮新增局部逐点判据。另有复余弦构造的三维路径。固定直管取两个入口可同时摆脱所有有限横模的精确重合例外，尚缺随阶分离常数。单片、多片和路径经独立 AI 反查。

**第 192 轮**　审查有限角阶真空逼近与强角权邻域之间的差别。研究给定真空直管入口的横模尾能否有严格指数衰减，重审前核查横交的物理壁喷射。

## 第 190 轮 · 阶段记录

[平行曲线四块积分](notes/reassessment-149/parallel-190.md) · [单个公开点及实法线](notes/reassessment-149/germ-190.md) · [非旋转环管](notes/reassessment-149/oval-190.md) · [次横模与窄颈封口](notes/reassessment-149/neck-190.md)

从整圈旋转对称推进到一个公开点的解析平行弧。虚高零壁首次特征相切足够早，外法导非零且角带受控时，沿唯一实法线抵达端点即矛盾。给出固定的非旋转环管，在指定紧实验集有基准法导下界时排除所有严格内件，不设内件净空或谱条件。另由窄颈次横模约束固定深室的双侧封口谱。经独立 AI 反查，尚无一般壁相切机制。

**第 191 轮**　测试复路径能否绕过任意口袋及几何遮挡，检查直管首通道角度例外能否消除。

## 第 189 轮 · 阶段记录

[无亚纯极点的解析外壁与真实截面网](notes/reassessment-149/entire-189.md)

先定 K、ρ 正数，可显式选择一件固定的严格凸解析外件，在任意预设有限阶接近球且没有连续旋转群。对所有 k≤K、任意入射，排除全部凸严格内件及外侧可达半径至少 ρ 的任意光滑严格内件。用本性增长路径直接强迫真实内壁截面网，所需路径不来自带极点的亚纯向量。经独立 AI 反查。外件依赖 K、ρ，未覆盖一般对。

**第 190 轮**　检查选择外球最近点失败时的真空传播，优先从实际公共外法导排除经细缝连到大内室的非凸候选。并评估复距离路径能否用一般壁可核实的有限延拓条件替代。下一次全面重审在第 194 轮前。

## 第 188 轮 · 阶段记录

[法导零线与四阶退化点](notes/reassessment-149/singular-188.md)

在假想严格匹配的固定内件高阶扰动列上，能量方向限制可越过法导零线，仅至多有限个例外点。四阶零点有局部真空反模型，相位平方虽严格在开半圆内，半阶两相仍可等量正交。它没有入射与无穷远条件。局部主步骤经 AI 反查。

**第 189 轮**　转回不需假想反例扰动的几何排除。尝试既无亚纯极点曲线也无圆弧的整函数定义壁，直接检验复距离路径及真实截面。

## 第 187 轮 · 阶段记录

[固定内件的局部相位与后向差](notes/reassessment-149/phase-energy-187.md)

在假想严格嵌套反例上，内件不动，外图的高阶完整迹能量在法导非零处逐点限于一条实方向。保整个共振窗且后向差精确为零时，相位平方的能量均值必须为零。基点恰二重、零在相位凸包内部时可实现允许的分布。法导零点非空且全横截时得到充要分类。§§1–4 经独立 AI 反查。整条路径从假想匹配出发，非零步仍不同测。

**第 188 轮**　检验退化法导零点处哪些能量矩阵仍可能，优先审查能否由真实行波或真空双壁本身强制零点结构。若只能继续分类扰动，迅速转回无需起始反例的全局零面限制。下一次全面重审在第 194 轮前。

## 主线与证据

[第 186 轮及以前交接原件](STATE_THROUGH_186.md) · [逐轮索引](notes/reassessment-149/README.md) · [八领域](notes/reassessment-149/literature/README.md) · [十三项](notes/reassessment-149/candidates.md) · [依赖图](notes/reassessment-149/graph.md) · [反模型](notes/reassessment-149/models.md)。全面重审已在[157](notes/reassessment-149/strategy-157.md)、[166](notes/reassessment-149/strategy-166.md)、[175](notes/reassessment-149/strategy-175.md)、[184](notes/reassessment-149/strategy-184.md)、[193](notes/reassessment-149/strategy-193.md) 轮完成。连续两轮仅等价改写立即转向，五轮无一般推进则独立重查前提。

* **固定对。** [180 多开口首值](notes/reassessment-149/aperture-180.md)与[182 隐藏层](notes/reassessment-149/fixed-182.md)给几何排除。[180 单束方向](notes/reassessment-149/single-180.md)、[182 两模](notes/reassessment-149/nested-182.md)、[183 热核有限谱](notes/reassessment-149/heat-183.md)比较真实方向差并给拒绝证书。相交时只在无界公共外域等场，参见[分件源](notes/reassessment-149/glue-183.md)和[跨极点修正](notes/reassessment-149/flow-183.md)。没有排尽孤立方向。
* **几何。** [169 亚纯延拓](notes/reassessment-149/curve-169.md)、[184 单圆弧](papers/coaxial/review-184.md)、[185 极点阶及非圆截面](notes/reassessment-149/orders-185.md)得到单弧的全波数几何限制，含两件均无刚体对称的例子。未知一般解析壁是否提供任何一条所需路径。不从固定候选臆推其可变形。
* **独立反例。** [178 辐射](notes/reassessment-149/complex-178.md)的二阶负号在[179 真实高频路径](notes/reassessment-149/vacuum-179.md)翻转。[179 正势](notes/reassessment-149/range-179.md)可[精确匹配无对称外件](notes/reassessment-149/analytic-179.md)，内区有介质。[181 能量极限](notes/reassessment-149/energy-181.md)与[随动谱差](notes/reassessment-149/asym-181.md)包含真空退化列，尚无真空光滑极限。[186 有限解析族与平坦路径](notes/reassessment-149/compact-186.md)区分解析参数和空间解析。第 187 轮只论固定假想反例的邻域。

第 179–196 轮多项主步骤有局部独立 AI 反查，未独立复证全部旧依赖。第 197 轮面积与相对等周主稿已反查，有限上界及计数另需反查。

## 论文与核验

[共轴审稿版](output/pdf/coaxial-drift.pdf#page=41)、[149 上确界](papers/coaxial/review-149.md)、[163 局部带与有限群](papers/coaxial/review-163.md)、[169 单子午弧与整圈区别](papers/coaxial/review-169.md)及[184 单圆弧复核](papers/coaxial/review-184.md)，未改 TeX、未投稿。以[第 148 轮前核验明细](STATE_THROUGH_148.md#论文与核验)和[远端回执](experiments/devcloud/README.md)界定 Lean 范围。[DominantAtoms](InverseScattering/DominantAtoms.lean) 核对第 156 轮行占优与维数界，[FinitePressure](InverseScattering/FinitePressure.lean) 仅核对紧性取有限参数及光学切行平方差。[PhaseSampling](InverseScattering/PhaseSampling.lean) 仅核对第 171 轮的三相代数与系数归纳。[全量构建](experiments/devcloud/20261216T075400Z-dfcf1bf0/run.log) 4244 项通过，旧 TwistingRimPeriod 弃用警告仍在。[TraceEnergy](InverseScattering/TraceEnergy.lean) 核对第 181 轮二阶矩阵判据和零弱极限时的平衡，[新构建](experiments/devcloud/20261216T085428Z-733a2838/run.log) 4245 项通过，保留同一旧警告。新重算仅走 orbenchtest。[第 193 轮论文反查](papers/coaxial/review-193.md)与[TubeRatio](InverseScattering/TubeRatio.lean) 分开。后者仅核对四截面模态方程后的代数及极限，[全量构建](experiments/devcloud/20261216T095935Z-e45ec2a7/run.log) 4246 项通过，原警告保留。无完整 PDE 形式化或同行评审。原 Goal 已恢复 active，未更换目标或标记完成。

## 工作区保护

保留全部旧修改及未跟踪文件，包括 PROBLEM.md。归档 STATE_THROUGH_148.md 与旧交接逐字节相同。[恢复规则](STATE_THROUGH_148.md#工作区保护)适用于 .git/research-checkpoints/，只能在另一个空副本恢复。STATE_THROUGH_186.md 与 r186 检查点中的交接原件逐字节相同。保留 r149 起逐轮检查点，r197 为本阶段交接，请按 r 编号选最新已核验目录。未暂存、提交、推送或对外发布。
