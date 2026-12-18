# 三维单平面波反散射唯一性 · 接管页

2026-12-16，main 基线 f25306b2（第 88 轮）。先读 [AGENTS.md](AGENTS.md)、[原题](experiments/danus/single-wave-uniqueness/PROBLEM.md)，按需查 [旧研究索引](notes/audit-20261212/README.md) 和 [第 148 轮及以前交接原件](STATE_THROUGH_148.md)。无需旧会话。

**原题未决。** 任意给定 \(k>0,d\in S^2\) 实，同一束 \(e^{ikd\cdot x}\)，三维有界连通光滑声软体且外域连通，全方向复远场相同是否推出同域，或有精确反例。一般严格嵌套缺排除物理外法导落入完整夹层迹空间，互不包含缺排除两侧同时弱拼接。等场直接只在无界公共外域。不得假定反例可变形或逼近临界几何。

## 第 211 轮 · 当前交接

[十三方向与八领域重审](notes/reassessment-149/strategy-211.md)

逐项评估 203–210 轮的实际覆盖。局部回归无法判定真壁，单球压力还需候选空间。新增核查平坦环面的非齐性例与平移核定理。暂停优化局部守恒，先回到真实出射和原壁。

**第 212 轮**　检验真实源空间的共轭交能否使低阶矩不再出现一般 Helmholtz 反模型。随后转向双侧口袋延拓和真空反例。最迟第 220 轮重审。

## 第 210 轮 · 阶段记录

[单点矩刚性](notes/reassessment-149/moment-210.md) · [频差圆与阶数下界](notes/reassessment-149/spectrum-210.md) · [移动辅助球的法向压力](notes/reassessment-149/probe-210.md)

任意有限重数的完整场行上，单点方向矩至 m 阶即可认出全部正交纯行波组合。一般 m 分量向量在 m≥12 时只需 ⌊m/2⌋ 阶且最优，含分布频谱。单个移动小球压力的有限阶系数即可恢复上述判据。旧原壁上的法向标量未证明充分。新 Lean 仅四步代数，修正导入后全量 4248 项通过。仍缺任意固定对必有一个不满足的矩。

**第 211 轮**　重审十三方向和八领域，核查有限矩结论与既有两点检验的关系，评估如何回到固定原壁和实际反例。

## 第 209 轮 · 阶段记录

[有限时间内的首次回盘和反相流管](notes/reassessment-149/return-209.md)

由保体积流的首返单射同时控制时间、相位圈数、低层通量和沿程最小速度。隐藏盘须经同一组有预算的真实轨道扫过每个反相子弧并返回，可删去无关循环。第 149 轮仅保证几乎处处回归。尚未排除实际回归的循环区。

**第 210 轮**　改查纯行波在任意重谱下的完整法导条件，复核方向消去后的检验是否真正强于既有两点核。第 211 轮全面重审。

## 第 208 轮 · 阶段记录

[高模长反相片的有向通量](notes/reassessment-149/cut-208.md)

第 117 轮给低泄漏切口，第 207 轮有限盘可用同一切口。现在每一个候选有界高分支内每个提升相位值都有统一正净通量及面积下界，可计相消。独立 AI 反查了主估计。低处仍可能通向无穷，单靠守恒不足以判定完整零壁。

**第 209 轮**　把守恒改成有运行时间和振幅下界的真实轨道首返，检验新条件是否识别零壁。随后回到固定夹层和纯行波，最迟第 211 轮全面重审。

## 第 207 轮 · 阶段记录

[单行波反相区的受限峰](notes/reassessment-149/slices-207.md)

从有限个等相盘取得每一有界非零室通用的正绕圈高度。在散射波强烈反相的紧带，每一正则相位和每个有界斜率必须有受限峰，个数还受高子室的绕数控制。给出二维切平面行列式积分及有限候选检验。依赖旧第 117 轮，尚不能排除丰富的反相片。

**第 208 轮**　从条件斜率转入整张相位片的带符号流量，检验能否识别哪一块必定通往无穷远，或仅靠局部有界循环即可满足峰条件。最迟第 211 轮重审。

## 第 206 轮 · 阶段记录

[按振幅截断的有限峰与路径](notes/reassessment-149/contact-206.md)

第 147 轮横交稿已有斜率面积式。本轮加上逐符号与排序的峰值阈值，远离退化壁和零集，正则倾斜只留下有限个候选峰。给出无有界复室的有限覆盖证据，可允许正测受困。原梯度流校正的正部优化已归入旧流公式。

**第 207 轮**　用 117、204、205 的高模长绕数强迫相对平面波相位的每张等值面都有受约束峰，集中检验真正的散射反相区。

## 第 205 轮 · 阶段记录

[相位能量与有向跨面流量](notes/reassessment-149/flux-205.md) · [光滑壁前的无限涡线反模型](notes/reassessment-149/boundary-205.md)

R204 的单圈几何条件加上有向跨面流量，推开真壁小领后可严格计算，覆盖任意光滑壁。局部真空光滑零壁确能有无限总旋度，甚至两相同一二维方程。已核局部核的对数项和缩放余项，仍需复查全构造。模型使用辅助边界，不能作为全局反例。

**第 206 轮**　检验有向流量的最小代价是否只归结到旧受困公式。利用全复零迹添加受困轨道没有的约束，尤其在正测受困时仍能拒绝的固定场机制。

## 第 204 轮 · 阶段记录

[相位旋度的有向奇线](notes/reassessment-149/curl-204.md) · [闭链的尺度和低模长充填](notes/reassessment-149/link-204.md)

任意真壁到壁都有相位梯度小球 L¹ 上界。去共同面因子后的整数旋度流在内侧紧集仅有限弧，删去了相位平方不连续但绕数零的整线。按第 117 轮高度 h，截去 δ 薄领后只需有限闭链和把手。至少一圈无法在低模长集充填，直径和长度分别严格超过 2 和 2π 乘 (h/G−δ)。已作部分独立 AI 反查。该判据允许一般横交，仍未排除真实长涡环。

**第 205 轮**　检验能否去掉薄领截断，优先反查光滑非解析壁附近的局部无限长度构造。随后把高度与真正有向线流的通量相接，避免单纯继续拓扑计数。

## 第 203 轮 · 阶段记录

[双阶乘尾阈值与两端峰值](notes/reassessment-149/real-203.md) · [角线离散正交](notes/reassessment-149/residue-203.md)

两相皆受延拓阻碍时，单一非首近谱根逼近必须有双阶乘以上的远幅增长、对径峰值与指数小的非首谱距离。内缩面直接取极限会丢失边层，局部模型可满足一相零迹和光学定理。异阶角接合借离散正交去掉一类余商整除要求，非各向同性同重实根中 h 为素数或 4 已够。仍未排除选定孤立对。

**第 204 轮**　返回固定单场，查有界室相位能量能否由实际涡量给出更强约束。区别第 117 轮连续相位奇集，保留一般光滑壁和任意拓扑。

## 第 202 轮 · 阶段记录

[全面重审与论文新定理](notes/reassessment-149/strategy-202.md)

八领域和十三项逐条复核。共轴稿新增定理 7.6，斜入射时同高上侧接触必须恰沿反射图。若有首个偏差，两个角模对二次复合的首项符号互斥。独立 AI 复算与 Lean 代数核验分开。仍需整圈参考带，不能用它验收全称命题。

**第 203 轮**　反查非首根尾阈值、共同角因子只占部分重数的接合。随后优先用相位与全局零壁处理任意固定对。

## 第 201 轮 · 阶段记录

[从外向内越过零面](notes/reassessment-149/pass-201.md) · [单实相临界点恢复](notes/reassessment-149/critical-201.md) · [复角根与角传输](notes/reassessment-149/cone-201.md) · [首模以外的谱代价](notes/reassessment-149/public-201.md)

从外件沿解析路径可跳过所有不能继续成光滑内壁的零图。不可延拓端约束全部严格内件。一个切球接点的单实相全阶数据在二阶 Gevrey 界下恢复全复远幅，任意光滑时有局部失败模型。R200 接合又消去一批复角根和重根。有限角阶逼近无延拓的外场必须放大非首模。均为纸笔结果，R200 和路径稿另经 AI 反查，未排除一般孤立匹配。

**第 202 轮**　全面重审八领域、十三项及共轴论文。复核同高上侧接触的两次复合系数，检验纯横向模的符号。审查非首模计数能否撤去远幅上界。

## 第 200 轮 · 阶段记录

[首项公因子与实鞍点](notes/reassessment-149/saddle-200.md) · [奇异接合的有限点化](notes/reassessment-149/strata-200.md)

固定真实内件，给定准确分支及扇区归属，把第 9 轮连续的混合奇点检验化为有限位置。等阶奇异弧只验连续半圈。孤立同阶点处，两相首项的三元公因子去掉切面后，若限制到切面只有互异实线因子，标记就迫使解析接合。依赖第 8–9 轮及半解析集局部有限性。尚缺纯行波排除所有容许标记的约束。

**第 201 轮**　核查临界半径在一般已知外件的一致性与公开边界的残余例外，独立寻找两相局部失败模型。第 202 轮做全面重审。

## 第 199 轮 · 阶段记录

[完全校正的压力与零面层数](notes/reassessment-149/distance-199.md)

第 198 轮平移压力在全部散度零校正上的下确界，严格等于入射通量乘非零分支图到接壁顶点的距离。用 BV 梯度和有限图对偶证明，多项式校正也如此。经独立 AI 反查。它遗漏面零测接触和内部奇异棱，不能继续靠增加校正排除最后一个外包者。

**第 200 轮**　停止此版压力优化。按第 9 轮闭壁标记定理查有向分区相容但混合奇点没有共同解析图的情形，检验真实两相能否强制共同形式图。继续第 196 轮单件临界球和第 195 轮真空全尾路线。第 202 轮前后按计划全面重审，最迟第 202 轮。

## 第 198 轮 · 阶段记录

[单平面波压力与未知壁面积](notes/reassessment-149/pressure-198.md)

对固定内件，散射场的入射方向动量变化严格非零。各严格外包匹配者都要从实际零面领取同一通量。任意伸出还使有界非零室满足体积、实场小值分布和经校正压力的联合不等式。独立反查通过。需追究完全优化后是否仅为连通性的改写。

**第 199 轮**　对全空间散度零校正作 L¹ 对偶，核查入射压力能否穿透有界零室的拓扑阻挡，若不能就停止该版优化。

## 第 197 轮 · 阶段记录

[单个真实场的零面面积](notes/reassessment-149/area-197.md) · [有限上界与上半连续](notes/reassessment-149/upper-197.md) · [多件的定向计数](notes/reassessment-149/count-197.md)

任意给定真实场的外域复零面面积有限，可从相位无关的模长薄层积分恢复，给有限上界并在光滑形状空间上半连续。任何同测伸出件都需付出由两实相体积与相对等周给定的面积，允许公共口袋，不预设形状。按局部有向侧计数还能限制同测体数。尚无全场通用的严格面积上界。

**第 198 轮**　将面积代价局部化到任意非零有界分支的形状与全部谱信息，尤其检验能否在真空零面存在时仍严格拒绝。反查上界及侧数。保留第 196 轮从外件向内的临界球路线和独立反例路线。

## 第 196 轮 · 阶段记录

[对数模的实零面积分判别](notes/reassessment-149/log-196.md) · [正系数延拓半径与临界球](notes/reassessment-149/radius-196.md)

任一真实场芽的实球延拓半径由强度导数正系数给出。对固定外件查严格内件，每个中心要么在外件内部检出对数模梯度局部不可积，要么到内件距离即临界半径、每个实投影同半径且边界系数快速衰减。在开中心集上均无内部证据时，强制恢复内壁的处处非解析开片。经独立 AI 反查。未排除局部零片与临界光滑接触。

**第 197 轮**　换到真实内件一侧。把局部零片存在改成全场零片面积公式，检验带口袋的任意伸出比较件必须付出的相对周长。

## 主线与证据

[第 197 轮及以前交接原件](STATE_THROUGH_197.md) · [逐轮索引](notes/reassessment-149/README.md) · [八领域](notes/reassessment-149/literature/README.md) · [十三项](notes/reassessment-149/candidates.md) · [依赖图](notes/reassessment-149/graph.md) · [反模型](notes/reassessment-149/models.md)。全面重审已在[157](notes/reassessment-149/strategy-157.md)、[166](notes/reassessment-149/strategy-166.md)、[175](notes/reassessment-149/strategy-175.md)、[184](notes/reassessment-149/strategy-184.md)、[193](notes/reassessment-149/strategy-193.md)、[202](notes/reassessment-149/strategy-202.md) 轮及[211](notes/reassessment-149/strategy-211.md) 轮完成，下次不迟于第 220 轮。连续两轮仅等价改写立即转向，五轮无一般推进则独立重查前提。

* **第 190–195 轮。** [单实法线](notes/reassessment-149/germ-190.md)、[双边与多片](notes/reassessment-149/many-191.md)、[直管入口](notes/reassessment-149/entrance-192.md)、[法导四阶与面积](notes/reassessment-149/jet-192.md)、[复直线绕行](notes/reassessment-149/detour-194.md)给固定对的条件检验。反例方面，[有限阶真空实解](notes/reassessment-149/vacuum-192.md)可逐级换内件，[切球与有限阶界](notes/reassessment-149/tangent-195.md)说明哪些最远点图必须退化。
* **固定对。** [180 多开口首值](notes/reassessment-149/aperture-180.md)与[182 隐藏层](notes/reassessment-149/fixed-182.md)给几何排除。[180 单束方向](notes/reassessment-149/single-180.md)、[182 两模](notes/reassessment-149/nested-182.md)、[183 热核有限谱](notes/reassessment-149/heat-183.md)比较真实方向差并给拒绝证书。相交时只在无界公共外域等场，参见[分件源](notes/reassessment-149/glue-183.md)和[跨极点修正](notes/reassessment-149/flow-183.md)。没有排尽孤立方向。
* **几何。** [169 亚纯延拓](notes/reassessment-149/curve-169.md)、[184 单圆弧](papers/coaxial/review-184.md)、[185 极点阶及非圆截面](notes/reassessment-149/orders-185.md)得到单弧的全波数几何限制，含两件均无刚体对称的例子。未知一般解析壁是否提供任何一条所需路径。不从固定候选臆推其可变形。
* **独立反例。** [178 辐射](notes/reassessment-149/complex-178.md)的二阶负号在[179 真实高频路径](notes/reassessment-149/vacuum-179.md)翻转。[179 正势](notes/reassessment-149/range-179.md)可[精确匹配无对称外件](notes/reassessment-149/analytic-179.md)，内区有介质。[181 能量极限](notes/reassessment-149/energy-181.md)与[随动谱差](notes/reassessment-149/asym-181.md)包含真空退化列，尚无真空光滑极限。[186 有限解析族与平坦路径](notes/reassessment-149/compact-186.md)区分解析参数和空间解析。第 187 轮只论固定假想反例的邻域。

第 179–196 轮多项主步骤有局部独立 AI 反查，未独立复证全部旧依赖。第 197 轮面积、有限上界及计数均已有独立 AI 反查。

## 论文与核验

[共轴审稿版](output/pdf/coaxial-drift.pdf#page=41)、[149 上确界](papers/coaxial/review-149.md)、[163 局部带与有限群](papers/coaxial/review-163.md)、[169 单子午弧与整圈区别](papers/coaxial/review-169.md)及[184 单圆弧复核](papers/coaxial/review-184.md)，此前保留。第 210 轮 [ProbeMoment](InverseScattering/ProbeMoment.lean) 仅核验压力和秩一行的四步代数，[全量构建](experiments/devcloud/20261216T113142Z-319d578c/run.log) 4248 项通过。第 202 轮加入[上侧同高接触](papers/coaxial/review-202.md)，用独立入口编译[70 页审阅版](output/pdf/coaxial-contact.pdf#page=63)。旧入口 68 页图像在比对分辨率下无差异。[FoldReturn](InverseScattering/FoldReturn.lean) 只核对首项系数的代数和符号，[全量构建](experiments/devcloud/20261216T105000Z-2359c528/run.log) 4247 项通过，原警告保留。未投稿。以[第 148 轮前核验明细](STATE_THROUGH_148.md#论文与核验)和[远端回执](experiments/devcloud/README.md)界定 Lean 范围。[DominantAtoms](InverseScattering/DominantAtoms.lean) 核对第 156 轮行占优与维数界，[FinitePressure](InverseScattering/FinitePressure.lean) 仅核对紧性取有限参数及光学切行平方差。[PhaseSampling](InverseScattering/PhaseSampling.lean) 仅核对第 171 轮的三相代数与系数归纳。[全量构建](experiments/devcloud/20261216T075400Z-dfcf1bf0/run.log) 4244 项通过，旧 TwistingRimPeriod 弃用警告仍在。[TraceEnergy](InverseScattering/TraceEnergy.lean) 核对第 181 轮二阶矩阵判据和零弱极限时的平衡，[新构建](experiments/devcloud/20261216T085428Z-733a2838/run.log) 4245 项通过，保留同一旧警告。新重算仅走 orbenchtest。[第 193 轮论文反查](papers/coaxial/review-193.md)与[TubeRatio](InverseScattering/TubeRatio.lean) 分开。后者仅核对四截面模态方程后的代数及极限，[全量构建](experiments/devcloud/20261216T095935Z-e45ec2a7/run.log) 4246 项通过，原警告保留。无完整 PDE 形式化或同行评审。原 Goal 已恢复 active，未更换目标或标记完成。

## 工作区保护

保留全部旧修改及未跟踪文件，包括 PROBLEM.md。归档 STATE_THROUGH_148.md 与旧交接逐字节相同。[恢复规则](STATE_THROUGH_148.md#工作区保护)适用于 .git/research-checkpoints/，只能在另一个空副本恢复。STATE_THROUGH_186.md 与 r186 检查点中的交接原件逐字节相同。[STATE_THROUGH_197.md](STATE_THROUGH_197.md) 与 r197 交接按字节核对。保留 r149 起逐轮检查点，r211 为本阶段交接，请按 r 编号选最新已核验目录。未暂存、提交、推送或对外发布。
