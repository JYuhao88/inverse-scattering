# 三维单平面波反散射唯一性 · 接管页

2026-12-16，main 基线 f25306b2（第 88 轮）。先读 [AGENTS.md](AGENTS.md)、[原题](experiments/danus/single-wave-uniqueness/PROBLEM.md)，按需查 [旧研究索引](notes/audit-20261212/README.md) 和 [第 148 轮及以前交接原件](STATE_THROUGH_148.md)。无需旧会话。

**原题未决。** 任意给定 \(k>0,d\in S^2\) 实，同一束 \(e^{ikd\cdot x}\)，三维有界连通光滑声软体且外域连通，全方向复远场相同是否推出同域，或有精确反例。一般严格嵌套缺排除物理外法导落入完整夹层迹空间，互不包含缺排除两侧同时弱拼接。等场直接只在无界公共外域。不得假定反例可变形或逼近临界几何。

## 第 246 轮 · 当前交接

[口袋连通、赤道单迹与法导下界](notes/reassessment-149/marked-246.md)

双点排除时，将截面条件降至两实体闭交集避开指定赤道区域。全横交同测则必有袋内同高分量触到两壁。每个此类分量任选一盘，全部盘的回差值迹平方和有方向一致正下界，法导平方和下界为 c|d_z|²，横向入射时后者退化。不能由联合界断言逐袋不等。

**第 247 轮**　全面重审八领域、十三路线，分别估计严格嵌套和横交的剩余缺口。优先把非局部反模型与实际壁局部守恒条件分开。

## 第 245 轮 · 阶段记录

[双角核逼近、幺正互易与实面律反模型](notes/reassessment-149/unitary-245.md)

在固定真隐藏小片构造实对称非局部面律。可全双角 Cᵐ 逼近真实非共振体，精确保持有限混合角射流、有限束的空间射流、全角幺正互易、无核和稠密像。面律可全正频率适定，插值只在指定频率。模型不能是任何声软体的全角核，原题反例仍缺真实整壁。

**第 246 轮**　回到真实两件的公共口袋。用偶化和完整拼接有限维性定位必须发生回差的截面，并检验单迹及法导下界。

## 第 244 轮 · 阶段记录

[双点有限阶分离与固定真隐藏片反模型](notes/reassessment-149/dual-244.md)

有源总变差上界时，两模板同时改为小的有限阶误差仍可排除，给出复线性测试和任意固定对完整拼接空间的单件压力上界。去掉大小限制，同一解析横交对的任意小隐藏片上有自由源，可精确伪造任意有限阶双点迹、指定角射流和光学式，任意逼近非零真远幅。这些源的总变差必发散。

**第 245 轮**　反向检验能否同时保留整个散射算子幺正、互易、无核和真远幅矩阵逼近。第 246 轮转入口袋回差。

## 第 243 轮 · 阶段记录

[两公开点、解析横交环体及口袋](notes/reassessment-149/example-243.md)

共轴稿新增第 7.10 定理，以 W=U₁+U₂−U_G 获得隐藏测度。在隐藏壁赤道截面均位于较小半径内时，两公开点的偶回转全阶芽可代替参考整带与最外圈，允许同属一件。覆盖任意方向首极小值与有限接触测试，含下降中核碰零的横交例。一般对未得到两芽。

**第 244 轮**　用同一隐藏源的大小建立双点有限阶定量证书，检查撤去源约束后的精确反模型。继续寻找与实际内壁迹相连的限制，最迟第 247 轮重审。

## 第 242 轮 · 阶段记录

[双符号不可约性和单一实相](notes/reassessment-149/two-signs-242.md) · [两族直线的 Lean 补充](notes/reassessment-149/rulings-240.md)

有限常系数原子加有限复中心角谱修正，在远幅也是有限复中心且修正或远幅非零时，须反向配对且全总场为同一实相。有两种成分的同测入射若保持此类远幅，整个对应子空间至多一维。等模例外确实可行。未涉及任意连续校正。Lean 四项核验范围及全量回执见下。

**第 243 轮**　复核 W 的隐藏支撑和两公开点条件，区分同一件与不同件取点。完成共轴独立审稿版。

## 第 241 轮 · 阶段记录

[多束、多项式入射与有限复中心的排除](notes/reassessment-149/finite-input-241.md)

固定任意真壁，有限实方向及其方向射流如产生有限复中心远幅，则必零散射。证明在局部弧上用完整复迹的两条 Laurent 关系、Ax 及抛物线尾。无公开重合片的固定对，辐射秩 b、有限中心交维 f，匹配方向数至多 b−f 加核上界，有非解析点则至多 ⌊(b−f)/2⌋。解析壁的孤立方向仍未排除。

**第 242 轮**　检验同时有正负根号的 Herglotz 校正和可能的实相障碍。保存两族复直线的 Lean 回执。准备共轴论文公开点推广。

## 第 240 轮 · 阶段记录

[两族复球直线消元与有限角积分](notes/reassessment-149/rulings-240.md)

刻画复球两族微分方程的联合核，构造单族失效的整反模型。任意非空观测开片存在有限光滑角积分，以正间隔排除总重数有界的全部复中心和，允许中心逃逸。固定真壁、紧正频段和全部方向可共用。依赖旧 Ax 物理排除，未排除一般二维源。

**第 241 轮**　撤去第 59 轮非解析壁假设时，检查有限方向及其方向导数、无散射例外与完整拼接商秩。并核验第 240 轮关键代数。

## 第 239 轮 · 阶段记录

[有限复中心开片分离和法导反集中](notes/reassessment-149/clusters-239.md)

任意非空观测开片上，固定项数和最高阶的复多极和与真实远幅有正距离。允许系数无界、中心合并及逃向无穷远。由此给固定真实源及隐藏源的有限簇反集中。使用旧 Ax 精确排除及实解析曲线选择，不限制一般二维分布源。

**第 240 轮**　用复球两族切线证明双向核定理，寻找有限个稳定积分检验并将其用于完整拼接候选空间。检查单方向消元反例。

## 第 238 轮 · 阶段记录

[八领域及十三项全面重审](notes/reassessment-149/strategy-238.md)

整壁残差和漏片模型分界已清楚。有限阶局部相合可由非物理源精确伪造，下一步比较真实远幅与有界项数、阶数的全部多极源，允许中心碰撞及系数无界。原题未决。

**第 239 轮**　先审查有限簇闭包的正距离，再独立建立双方向微分消元。随后处理真实隐藏载体和共轴稿双点假设。最迟第 247 轮全面重审。

## 第 237 轮 · 阶段记录

[整壁负阶残差和精确球例](notes/reassessment-149/residual-237.md) · [任意小漏片与内共振异常](notes/reassessment-149/patch-237.md)

整壁误差无需密度先验就控制固定严格安全区的复射流。远幅趋真而指定复点误差不消失，任意固定负阶壁范数有对数增长下界，在球上对指定一对复共轭点任意有限阶射流、保留光学定理仍可达。相反任意小的合适漏片可承载有限阶伪命中，第一内共振已有不能删去的例外点。均未排除真实零迹下的匹配。

**第 238 轮**　全面战略重审，复核八领域和十三项，核对一般性进展、最新文献及共轴稿。下一步转向同一固定物理源的全尺度约束。

## 第 236 轮 · 阶段记录

[纯入射下自由源的精确反模型](notes/reassessment-149/mimic-236.md)

固定球面任一源片可同时插值任意有限组同侧安全复点的 Helmholtz 射流、有限远幅值及精确光学定理。高阶相合可在下一阶破裂。另一模型用真实外件的解析领域保留整张外零壁及完整远幅。两者均缺内壁零迹，不是原题反例。

**第 237 轮**　转到固定严格嵌套对的同一内壁方程 S_I^+q=P。若尝试把自由源逼近真实法导，先核查何种残差范数与校正方向能给出排除，尤其是内共振时的非辐射核。再查第 235 轮的一阶导比是否可与这一条件同时使用。最迟第 238 轮全表重审。

## 第 235 轮 · 阶段记录

[每一支撑方向的正规公共零图](notes/reassessment-149/hidden-235.md)

用第 164、168 轮隐藏壁的同一真实源，任意两个不同同测体在每个支撑方向都必须出现一阶非退化的公共复零图。固定参数后依次排除可数个切片及截距，可同时要求两横导比一致、严格有向斜率、非特征法向和二阶相位检验。方向阈值与例外集见正文。仍未证明真实源不可能实现这样的零图。

**第 236 轮**　用两列的一阶导比和有向约束检验隐藏层积分。优先寻找纯入射迫使斜率上界的机制。必须先用同一主支构造反模型检验仅靠核模与有限阶导数是否足够。另保留无介质精确反例路线，最迟第 238 轮全面重审。

## 第 234 轮 · 阶段记录

[支撑差与真实法导定量下界](notes/reassessment-149/aperture-234.md)

常高度公共根给任意辐射秩和任意正支撑差的投影加权法导限制。横向标量界的大参数最优系数渐近于 √(exp(1)kΔ)，与第 6 轮指数界互补。横向还得到固定紧区内斜率大于 1+γ 的可选正裕量。两项不能直接构成普遍矛盾。

**第 235 轮**　接第 164、168 轮隐藏层，将有向穿越和实际角度法导限制移到任意固定不同对的每个支撑方向。区分已有隐藏间隔和新有向结果。

## 第 233 轮 · 阶段记录

[任意辐射秩的公共复根有向穿越](notes/reassessment-149/slope-233.md)

去掉实秩一和整延拓。一般严格嵌套以及凸包不同的互不包含对，任一有正支撑差的方向都给出安全区内公共零图的有向穿越数。切片轴与入射不正交时，几乎每个允许截距都必须出现严格大于一的虚部斜率。仍未排除这些零图。

**第 234 轮**　利用穿越图的自由截距，推导固定物理源强与支撑差之间的定量不等式，检查与第 6 轮界互补还是冗余。尝试在紧区内获得严格斜率余量。

## 第 232 轮 · 阶段记录

[实根亏损与逐平面加权计数](notes/reassessment-149/count-232.md)

整实相上 m 张严格嵌套壁强迫每个穿体轴面具至少 4m 的轴向碰撞权重。二重情形两件至少八个不同重零点，不声称八个不同横坐标。纸笔证明有独立 AI 复核。缺少秩二时的整性。

**第 233 轮**　回到一般固定 I⊂⊂O，去掉实秩一和整性。比较避开内件的外域实轴切片与自由实根数，在不接触虚高边时找出可测的必要替代条件。

## 第 231 轮 · 阶段记录

[实相整延拓的壁外轴向重零](notes/reassessment-149/caustic-231.md)

秩一共同远幅恢复的整实相若承载 m 张严格嵌套壁，则每个穿过最内体的轴向平面至少有 2m+2 个不同的轴向重零点投影，其中两处在最外壁外。已核对实相符号、整根紧性及局部除式。单实相依然允许多张壁。

**第 232 轮**　用一维整函数的完整根数检查能否由同一实相给出更强的额外碰撞数。必须处理真实高阶接触和重根重合。秩二下不得套用整性。

## 第 230 轮 · 阶段记录

[零模与镜合共轭](notes/reassessment-149/mean-230.md)

共轴论文同高首极小从上到达时，精确反射必要性已覆盖任意方向与两体皆全局回转。仍需要局部几何，反射后的两个条件排除保留原假设。未提交。

**第 231 轮**　单独检验可整延拓实相的轴向重根与外部投影。查明对任意固定对有效的限制及物理秩二障碍。

## 第 229 轮 · 阶段记录

[全面重审](notes/reassessment-149/strategy-229.md) · [复零方向与共轭叶](notes/reassessment-149/null-leaves-229.md)

不预置平面波时，两个独立实源列的商也不可能在开片上有复零梯度，m≥3 的一阶秩至少三。共轴论文新增非全局对称时的轴向接触推论。停止只降射流阶数，两种结果均未排除一般同测。

**第 230 轮**　用同一零模及其复共轭比较两条实零图，检验能否撤去全部方向和对称性限制。随后转入固定壁外临界零和精确反例。最迟第 238 轮重审。

## 主线与证据

[第 234 轮为止交接原件](STATE_THROUGH_234.md) · [第 211 轮为止交接原件](STATE_THROUGH_211.md)。第 157 轮已完成用户指定的第 158 轮前重审。当前重审见[第 238 轮八领域与十三项](notes/reassessment-149/strategy-238.md)。

* **第 221–228 轮。** [221 可达端点](notes/reassessment-149/ends-221.md)、[222 同束实相](notes/reassessment-149/quadrature-222.md)与[223 真空反模型](notes/reassessment-149/mimic-223.md)、[224 外壁首项](notes/reassessment-149/divide-224.md)、[225 投影代价](notes/reassessment-149/gap-225.md)、[226 速度像](notes/reassessment-149/motion-226.md)、[227 统一单点](notes/reassessment-149/onepoint-227.md)及[228 实源降阶](notes/reassessment-149/physical-228.md)。未证明任意真实候选空间都排斥预给平面波。
* **第 212–220 轮。** 见[第 220 轮重审](notes/reassessment-149/strategy-220.md)。[口袋回差](notes/reassessment-149/pocket-213.md)与[带内控制](notes/reassessment-149/oblique-215.md)区分真实延拓和近似拼接。[有界两端](notes/reassessment-149/bounded-219.md)只在确有指定延拓时给结论。

[第 211 轮交接存档](STATE_THROUGH_211.md)与 r211 检查点已按字节比对。第 198–211 轮的完整逐轮记录在该文件。

* **第 200–203 轮。** [真实零图标记](notes/reassessment-149/strata-200.md)、[可延拓路径](notes/reassessment-149/pass-201.md)、[临界球单相](notes/reassessment-149/critical-201.md)、[高阶谱尾](notes/reassessment-149/residue-203.md)限制候选真壁及退化序列。[第 202 轮重审](notes/reassessment-149/strategy-202.md)同时核查论文的接触定理。
* **第 204–209 轮。** [相位旋度](notes/reassessment-149/curl-204.md)、[有向跨面](notes/reassessment-149/flux-205.md)、[近壁局部模型](notes/reassessment-149/boundary-205.md)、[斜率峰](notes/reassessment-149/contact-206.md)、[反相片](notes/reassessment-149/slices-207.md)、[切口通量](notes/reassessment-149/cut-208.md)和[首返](notes/reassessment-149/return-209.md)用于固定参考件。回归区未必由零壁封闭，近壁模型未实现真实入射。
* **第 210 轮。** [局部矩](notes/reassessment-149/moment-210.md)、[频率圆](notes/reassessment-149/spectrum-210.md)、[单辅助球](notes/reassessment-149/probe-210.md)给完整候选空间的有限阶检验。对一般 m 分量场 m≥12 的充分阶数 ⌊m/2⌋ 已有反模型证明不可再降。物理行另有出射与真壁信息。

[第 197 轮及以前交接原件](STATE_THROUGH_197.md) · [逐轮索引](notes/reassessment-149/README.md) · [八领域](notes/reassessment-149/literature/README.md) · [十三项](notes/reassessment-149/candidates.md) · [依赖图](notes/reassessment-149/graph.md) · [反模型](notes/reassessment-149/models.md)。全面重审已在[157](notes/reassessment-149/strategy-157.md)、[166](notes/reassessment-149/strategy-166.md)、[175](notes/reassessment-149/strategy-175.md)、[184](notes/reassessment-149/strategy-184.md)、[193](notes/reassessment-149/strategy-193.md)、[202](notes/reassessment-149/strategy-202.md) 轮、[211](notes/reassessment-149/strategy-211.md)、[220](notes/reassessment-149/strategy-220.md)、[229](notes/reassessment-149/strategy-229.md) 及[238](notes/reassessment-149/strategy-238.md) 轮完成，下次不迟于第 247 轮。连续两轮仅等价改写立即转向，五轮无一般推进则独立重查前提。

* **第 190–195 轮。** [单实法线](notes/reassessment-149/germ-190.md)、[双边与多片](notes/reassessment-149/many-191.md)、[直管入口](notes/reassessment-149/entrance-192.md)、[法导四阶与面积](notes/reassessment-149/jet-192.md)、[复直线绕行](notes/reassessment-149/detour-194.md)给固定对的条件检验。反例方面，[有限阶真空实解](notes/reassessment-149/vacuum-192.md)可逐级换内件，[切球与有限阶界](notes/reassessment-149/tangent-195.md)说明哪些最远点图必须退化。
* **固定对。** [180 多开口首值](notes/reassessment-149/aperture-180.md)与[182 隐藏层](notes/reassessment-149/fixed-182.md)给几何排除。[180 单束方向](notes/reassessment-149/single-180.md)、[182 两模](notes/reassessment-149/nested-182.md)、[183 热核有限谱](notes/reassessment-149/heat-183.md)比较真实方向差并给拒绝证书。相交时只在无界公共外域等场，参见[分件源](notes/reassessment-149/glue-183.md)和[跨极点修正](notes/reassessment-149/flow-183.md)。没有排尽孤立方向。
* **几何。** [169 亚纯延拓](notes/reassessment-149/curve-169.md)、[184 单圆弧](papers/coaxial/review-184.md)、[185 极点阶及非圆截面](notes/reassessment-149/orders-185.md)得到单弧的全波数几何限制，含两件均无刚体对称的例子。未知一般解析壁是否提供任何一条所需路径。不从固定候选臆推其可变形。
* **独立反例。** [178 辐射](notes/reassessment-149/complex-178.md)的二阶负号在[179 真实高频路径](notes/reassessment-149/vacuum-179.md)翻转。[179 正势](notes/reassessment-149/range-179.md)可[精确匹配无对称外件](notes/reassessment-149/analytic-179.md)，内区有介质。[181 能量极限](notes/reassessment-149/energy-181.md)与[随动谱差](notes/reassessment-149/asym-181.md)包含真空退化列，尚无真空光滑极限。[186 有限解析族与平坦路径](notes/reassessment-149/compact-186.md)区分解析参数和空间解析。第 187 轮只论固定假想反例的邻域。

第 179–196 轮多项主步骤有局部独立 AI 反查，未独立复证全部旧依赖。第 197 轮面积、有限上界及计数均已有独立 AI 反查。

## 论文与核验

[共轴审稿版](output/pdf/coaxial-drift.pdf#page=41)、[149 上确界](papers/coaxial/review-149.md)、[163 局部带与有限群](papers/coaxial/review-163.md)、[169 单子午弧与整圈区别](papers/coaxial/review-169.md)及[184 单圆弧复核](papers/coaxial/review-184.md)，此前保留。[74 页稿定理 7.10](output/pdf/coaxial-hidden.pdf#page=67)及[第 243 轮评议](papers/coaxial/review-243.md)为内部 AI 辅助审稿版。[71 页稿定理 7.8](output/pdf/coaxial-one-mode.pdf#page=65)、[第 230 轮复核](papers/coaxial/review-230.md)与[第 229 轮不同版本](papers/coaxial/review-229.md)均保留。第 242 轮 [RulingSeparation](InverseScattering/RulingSeparation.lean) 核验零方向、直线、乘子与有限前缀，[全量构建](experiments/devcloud/20261216T145839Z-3a37dd81/run.log) 4252 项通过，[四项公理查询](experiments/devcloud/20261216T145839Z-3a37dd81/lean-axioms.log)限标准公理。联合核及物理应用为纸笔证明。第 234 轮 [AxialMultiplicity](InverseScattering/AxialMultiplicity.lean) 的[全量构建](experiments/devcloud/20261216T142907Z-d00cbc91/run.log) 4251 项通过，[四项公理](experiments/devcloud/20261216T142907Z-d00cbc91/lean-axioms.log)限标准公理，未核验解析输入。第 229 轮 [PhysicalJet](InverseScattering/PhysicalJet.lean) 的[全量构建](experiments/devcloud/20261216T140945Z-43cfed5c/run.log) 4250 项通过，[三条代数的公理记录](experiments/devcloud/20261216T140945Z-43cfed5c/lean-axioms.log)均为标准三项，未形式化解析步骤。第 220 轮 [BoundedBridge](InverseScattering/BoundedBridge.lean) 只核验双符号实聚点推论与抛物面代数，[全量构建](experiments/devcloud/20261216T132321Z-d1dca8d1/run.log) 4249 项通过，[两项公理](experiments/devcloud/20261216T132321Z-d1dca8d1/lean-axioms.log)均为三项标准公理。第 210 轮 [ProbeMoment](InverseScattering/ProbeMoment.lean) 仅核验压力和秩一行的四步代数，[全量构建](experiments/devcloud/20261216T113142Z-319d578c/run.log) 4248 项通过。第 202 轮加入[上侧同高接触](papers/coaxial/review-202.md)，用独立入口编译[70 页审阅版](output/pdf/coaxial-contact.pdf#page=63)。旧入口 68 页图像在比对分辨率下无差异。[FoldReturn](InverseScattering/FoldReturn.lean) 只核对首项系数的代数和符号，[全量构建](experiments/devcloud/20261216T105000Z-2359c528/run.log) 4247 项通过，原警告保留。未投稿。以[第 148 轮前核验明细](STATE_THROUGH_148.md#论文与核验)和[远端回执](experiments/devcloud/README.md)界定 Lean 范围。[DominantAtoms](InverseScattering/DominantAtoms.lean) 核对第 156 轮行占优与维数界，[FinitePressure](InverseScattering/FinitePressure.lean) 仅核对紧性取有限参数及光学切行平方差。[PhaseSampling](InverseScattering/PhaseSampling.lean) 仅核对第 171 轮的三相代数与系数归纳。[全量构建](experiments/devcloud/20261216T075400Z-dfcf1bf0/run.log) 4244 项通过，旧 TwistingRimPeriod 弃用警告仍在。[TraceEnergy](InverseScattering/TraceEnergy.lean) 核对第 181 轮二阶矩阵判据和零弱极限时的平衡，[新构建](experiments/devcloud/20261216T085428Z-733a2838/run.log) 4245 项通过，保留同一旧警告。新重算仅走 orbenchtest。[第 193 轮论文反查](papers/coaxial/review-193.md)与[TubeRatio](InverseScattering/TubeRatio.lean) 分开。后者仅核对四截面模态方程后的代数及极限，[全量构建](experiments/devcloud/20261216T095935Z-e45ec2a7/run.log) 4246 项通过，原警告保留。无完整 PDE 形式化或同行评审。原 Goal 已恢复 active，未更换目标或标记完成。

## 工作区保护

保留全部旧修改及未跟踪文件，包括 PROBLEM.md。与 r214 核对，该轮 974 个未跟踪文件除本交接和第 149 轮目录索引外逐字节相同，原题与 notes/history.md 的既有补丁不变。归档 STATE_THROUGH_148.md 与旧交接逐字节相同。[恢复规则](STATE_THROUGH_148.md#工作区保护)适用于 .git/research-checkpoints/，只能在另一个空副本恢复。STATE_THROUGH_186.md 与 r186 检查点中的交接原件逐字节相同。[STATE_THROUGH_197.md](STATE_THROUGH_197.md) 与 r197 交接按字节核对。STATE_THROUGH_234.md 与 r234 检查点中的交接原件逐字节相同。保留 r149 起逐轮检查点，r246 为本阶段交接，请按 r 编号选最新已核验目录。未暂存、提交、推送或对外发布。
