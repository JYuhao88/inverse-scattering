# 三维单平面波反散射唯一性 · 接管页

2026-12-17，main 基线 f25306b2（第 88 轮）。先读 [AGENTS.md](AGENTS.md)、[原题](experiments/danus/single-wave-uniqueness/PROBLEM.md)，按需查 [旧研究索引](notes/audit-20261212/README.md) 和 [第 148 轮及以前交接原件](STATE_THROUGH_148.md)。无需旧会话。

**原题未决。** 任意给定 \(k>0,d\in S^2\) 实，同一束 \(e^{ikd\cdot x}\)，三维有界连通光滑声软体且外域连通，全方向复远场相同是否推出同域，或有精确反例。一般严格嵌套缺排除物理外法导落入完整夹层迹空间，互不包含缺排除两侧同时弱拼接。等场直接只在无界公共外域。不得假定反例可变形或逼近临界几何。

## 第 282 轮 · 当前交接

[任意普通开壁片上的全部回归芽与形式核验](notes/reassessment-149/germ-282.md)

撤掉整壁处处正则的要求，在满足条件的普通壁片内，每一保向横向回归芽必须恒等，含一次部分为一的情形。Lean 只核验第 281 轮的固定向量降阶。

**第 283 轮**　八领域与十三项全面重审。归档 r282 交接及远端回执，区分需方向场的定理与无此假设的横交判据。

## 第 281 轮 · 阶段记录

[两固定解与整壁线性回归排除所有有限秩](notes/reassessment-149/flag-281.md)

非代数完整紧零壁不可能带领圈正则、整壁实虚方向独立的代数零化线。真实状态和常解均固定，叶参数的射影曲线却迫特征值一单重。结合第 277 轮，所有空间秩均已覆盖这一分支。仍缺一般对上的零化关系、退化线与代数壁。

**第 282 轮**　反查新论证的依赖，尝试删去 279 的远锥分类，或给回归代数步骤独立 Lean 核验。第 283 轮全面重审，归档交接。

## 第 280 轮 · 阶段记录

[整壁回归和纯行波三频排除空间正阶秩二](notes/reassessment-149/return-280.md)

在非代数完整紧壁、正则代数方向实虚部处处独立条件下，空间正阶秩二不可能。以辅助势延拓及回路对角化得到实叶坐标，再由纯行波三频强迫第二条零化线。非方位分支仅余三，未排角微分秩二。

**第 281 轮**　检验秩三时切向导数能否闭合一维传输，或利用回归的不同特征值与二次符号消元。独立检查 278 还可否放宽入口条件。第 283 轮前后按期重审。

## 第 279 轮 · 阶段记录

[非代数整壁的法向流复核](notes/reassessment-149/flow-279.md) · [远端首方向各分支](notes/reassessment-149/flow-draft-279.md)

在第 275 轮的非代数紧壁及方向处处满实秩条件下，法向流不能处处保持复方向，法导全纯微分在稠密开片上等于代数形式的限制。尚未排非平凡周期。

**第 280 轮**　用空间正阶秩二的平坦两梯度系统，检验叶上的线性关系及回归能否强迫真实相对相位，避免预设单值。

## 第 278 轮 · 阶段记录

[仅一侧近临界，另一侧只数目标谱窗](notes/reassessment-149/one-side-278.md)

角谱积分阻断只需一侧固定净空缺口体积不超过首模球的 1+δ 倍，另一侧在固定目标谱窗内至多一根，允许任意多个低根。单侧 Harnack 保外环和可达集完整两相，绕开可能落在公共区的临界球。未假设共同场在全域有界。

**第 279 轮**　复核第 275 轮的法向流分支草稿，重点检查代数共轭线送至远锥、实退秩与角向无穷点。独立考虑第 277 轮回路作用。

## 第 277 轮 · 阶段记录

[全阶秩复核与非解析点的代数曲线限制](notes/reassessment-149/continuation-277.md) · [各主符号分支推导原件](notes/reassessment-149/finite-draft-277.md)

非轴真件若有一般代数一阶关系，则全空间微分秩有限。由循环微分模和 Helmholtz 特征，实路径延拓只需避开至多一维实代数集。同测两张壁的非解析点都在该集内，口袋等场只剩相应回路的单值性检验。没有证明一般真件必有一阶关系。

**第 278 轮**　放宽 270。只从一侧滚入区的单符号传播得到共同图上的两相紧性，并排查对另一侧残余体积的依赖。

## 第 276 轮 · 阶段记录

[严格局部的实微分边界律与两中心出射场](notes/reassessment-149/local-276.md)

第 274 轮低秩逼近可在固定有限阶实自伴切向微分条件下实现，同时把单列对点态标量 Robin 的残差压至任意预给高阶。仍未给出精确 Dirichlet 零壁。下一轮的全阶秩草稿已保存，待逐项复算。

**第 277 轮**　审查 273 推向空间全阶有限秩的两张主符号及兼容条件。随后用单侧可滚入区的强传播检验能否去掉 270 的一侧临界球要求。

## 第 275 轮 · 阶段记录

[整壁切性、法导相位与横向回归](notes/reassessment-149/wall-275.md)

复方向在整壁正则且实虚部独立时，真壁实解析且调相法导无零。非代数壁自动满足可积性，迫使相位有非零绕数及横向非平凡回归。有全局代表时只余无临界相位的环面。未覆盖退化方向。

**第 276 轮**　检验第 274 轮的非局部算子能否换成严格局部实微分边界条件，明确其与零迹及标量 Robin 的差别。并行复查 270 和 273 的未决分支。

## 第 274 轮 · 阶段记录

[八领域十三项战略重审](notes/reassessment-149/strategy-274.md) · [两中心低秩模型与任意高精度壁扰动](notes/reassessment-149/model-274.md)

两中心出射场可对任意真件逼近全角及近场，匹配有限点值迹和法导任意有限射流，保持代数一阶关系、角秩二与无损互易。边界律非局部，逐件均无真实零壁，不是原题反例。

**第 275 轮**　重启整壁相位与切性。处理无退化实方向满秩的分支，反查光滑非代数环面，并独立考察第 270 轮去体积限制。

## 第 273 轮 · 阶段记录

[代数一阶关系、复零方向与测地线退化排除](notes/reassessment-149/rank-273.md)

任意真件的九列在全部代数空间系数上只能秩七或九。若秩七且无平行入射的真轴，则复远幅的全阶角微分秩恰二。未排除秩二，也未由一般同测推出一阶关系。

**第 274 轮**　全面重审八领域及十三项。用两复中心出射场检验秩二和代数一阶关系能否逼近任意真件，区分精确壁条件和全角逼近。

## 第 272 轮 · 阶段记录

[两个模态值加入系数域后的全阶秩公式](notes/reassessment-149/fiber-272.md)

非轴情形允许一阶关系的系数任意有理依赖两模态值。任一几何下，两个实相和任意非零常系数实一阶组合在空间代数函数上代数独立。给出所有有限阶导数的秩公式。Lean 只验四条代数。

**第 273 轮**　对一般不可分代数系数，核对远幅角导数秩至多二的必要性，反查退化复零方向、测地线留数和极端 Puiseux 阶。然后第 274 轮全面重审。

## 第 271 轮 · 阶段记录

[单中心径向和方向代数函数下九列刚性](notes/reassessment-149/radial-271.md)

允许两相函数值同时出现，系数可取任意同一复中心的径向代数与方向代数的合成域。高球谐上的 Hankel 奇偶迫使平方根关系降至普通有理关系，真实非轴体不可能。一般不可分代数系数仍缺。

**第 272 轮**　用两个无穷远频率的二次消元，检查全部阶导数的线性秩在加入两个模态值及其代数函数作系数后是否变化。补核实方向导数的全次数关系。

## 第 270 轮 · 阶段记录

[两侧各一临界球的交错有号通量排除](notes/reassessment-149/interlaced-270.md)

在固定净空和支撑体积下，允许两件各自的隐蔽流体体积同时略超过一个首模球，仍有统一截面约束。由单符号公共场界、混合正测度及 Tolsa 边界唯一延拓阻止不同弱相在细碎公开面上轮流承载通量。

**第 271 轮**　回到固定点的混合一阶关系，检验任意单中心径向代数扩张。用高球谐 Hankel 相邻阶分离检查平方根反足项。

## 第 269 轮 · 阶段记录

[单符号传播与两侧第二首值控制公共全场](notes/reassessment-149/signs-269.md)

只要两件可滚入区域以外各自的第二 Dirichlet 值在目标能量之上并留有间隔，公共全场一致有界。排除两侧各一临界球时所有公共场放大分配。两侧可能各自放大不同实相。

**第 270 轮**　检查有界公共场时的混合 Kato 测度、极限有净空壁片和四维边界唯一延拓，争取消去两侧各一球的全部临界截面例外。

## 第 268 轮 · 阶段记录

[无轴例外的二次微分检验和立体投影](notes/reassessment-149/wedge-268.md)

任意真实体、任一固定横向，入射与横向两导数的实相行列式、三个模态二次型的横向导数及常数在代数函数上独立。用完整强度排除校正楔代数性。即使轴向入射到旋转体，双重室也必须通过。

**第 269 轮**　用两弱相位的混合正测度检验临界放大，重点排除公共场有界时两件各一球在公开片交错承载通量的可能。

## 第 267 轮 · 阶段记录

[两相六偏导对多值代数函数的独立性](notes/reassessment-149/algebraic-267.md)

允许两个实相同时出现，任一开球上六个偏导及常数的代数系数线性相关均强迫真实入射轴。用远区极端方位系数的径向对数导数及柱方程消去分歧。任意混合零阶项尚未处理。

**第 268 轮**　检验二次量，尤其行波校正后的径向与旋转微分构成的楔，能否用有限强度谱排除代数性。并行检验临界双球交错公开面的共同边界极限。

## 第 266 轮 · 阶段记录

[临界放大相位和单实模的代数系数](notes/reassessment-149/phases-266.md)

在两侧各一个临界首模球时，若公共场发散，两件最弱实相的夹角正弦趋零。若一球属公共区、一球属差室，两主模相位只能相同或反号。任一实相在开球上满足代数系数一阶方程也强迫真实轴向对称。

**第 267 轮**　混合两实列的一般代数系数仍缺奇偶分离，先检验根式径向特征的反模型。临界路线独立检查两侧最弱相位贴近后，能否用同一束平面波排除公共区到差室的传递。保留任意固定对、双重共振和横交检验。

## 第 265 轮 · 阶段记录

[八领域十三方向重审，临界两球的主质量分配](notes/reassessment-149/strategy-265.md)

一般唯一性和精确反例均未决。固定对进展见[一阶射流](notes/reassessment-149/jets-259.md)、[逐球面谱](notes/reassessment-149/sections-260.md)、[无对称双重样本](notes/reassessment-149/slots-262.md)、[横交](notes/reassessment-149/joint-263.md)和[净空谱窗](notes/reassessment-149/rolling-264.md)。临界两侧各一球不能都把主质量放在无界公共区。

**第 266 轮**　先检验两侧各一球剩余分配的共同相位与次大奇异值，独立攻击第 259 轮向代数系数推广时的奇偶障碍。不得把任意固定对假定为极限族。

## 第 264 轮 · 阶段记录

[可滚入区域外的谱窗、临界球形和内穿容量](notes/reassessment-149/rolling-264.md)

固定净空下，扣去全部可滚入球后，无近谱根保证全场有界。有全复外环界时，至多一根保证有界实相。体积达到临界时放大需要一或两球、强一阶模态收敛及球内实体容量趋零。双球落在差室时还须避开观测核心。

**第 265 轮**　全面重审第 257–264 轮，区分固定点判据、条件排除和逼近必要条件，整理证据和工作区检查点。

[第 264 轮为止完整交接原件](STATE_THROUGH_264.md)与 r264 检查点已按字节核对。第 247–255 轮见[第 256 轮重审](notes/reassessment-149/strategy-256.md)，第 257–264 轮见[第 265 轮重审](notes/reassessment-149/strategy-265.md)。第 246 轮之前保留[原档](STATE_THROUGH_246.md)。详证按[逐轮索引](notes/reassessment-149/README.md)选读。

## 主线与证据

[第 234 轮为止交接原件](STATE_THROUGH_234.md) · [第 211 轮为止交接原件](STATE_THROUGH_211.md)。第 157 轮已完成用户指定的第 158 轮前重审。当前重审见[第 274 轮八领域与十三项](notes/reassessment-149/strategy-274.md)。

* **第 221–228 轮。** [221 可达端点](notes/reassessment-149/ends-221.md)、[222 同束实相](notes/reassessment-149/quadrature-222.md)与[223 真空反模型](notes/reassessment-149/mimic-223.md)、[224 外壁首项](notes/reassessment-149/divide-224.md)、[225 投影代价](notes/reassessment-149/gap-225.md)、[226 速度像](notes/reassessment-149/motion-226.md)、[227 统一单点](notes/reassessment-149/onepoint-227.md)及[228 实源降阶](notes/reassessment-149/physical-228.md)。未证明任意真实候选空间都排斥预给平面波。
* **第 212–220 轮。** 见[第 220 轮重审](notes/reassessment-149/strategy-220.md)。[口袋回差](notes/reassessment-149/pocket-213.md)与[带内控制](notes/reassessment-149/oblique-215.md)区分真实延拓和近似拼接。[有界两端](notes/reassessment-149/bounded-219.md)只在确有指定延拓时给结论。

[第 211 轮交接存档](STATE_THROUGH_211.md)与 r211 检查点已按字节比对。第 198–211 轮的完整逐轮记录在该文件。

* **第 200–203 轮。** [真实零图标记](notes/reassessment-149/strata-200.md)、[可延拓路径](notes/reassessment-149/pass-201.md)、[临界球单相](notes/reassessment-149/critical-201.md)、[高阶谱尾](notes/reassessment-149/residue-203.md)限制候选真壁及退化序列。[第 202 轮重审](notes/reassessment-149/strategy-202.md)同时核查论文的接触定理。
* **第 204–209 轮。** [相位旋度](notes/reassessment-149/curl-204.md)、[有向跨面](notes/reassessment-149/flux-205.md)、[近壁局部模型](notes/reassessment-149/boundary-205.md)、[斜率峰](notes/reassessment-149/contact-206.md)、[反相片](notes/reassessment-149/slices-207.md)、[切口通量](notes/reassessment-149/cut-208.md)和[首返](notes/reassessment-149/return-209.md)用于固定参考件。回归区未必由零壁封闭，近壁模型未实现真实入射。
* **第 210 轮。** [局部矩](notes/reassessment-149/moment-210.md)、[频率圆](notes/reassessment-149/spectrum-210.md)、[单辅助球](notes/reassessment-149/probe-210.md)给完整候选空间的有限阶检验。对一般 m 分量场 m≥12 的充分阶数 ⌊m/2⌋ 已有反模型证明不可再降。物理行另有出射与真壁信息。

[第 197 轮及以前交接原件](STATE_THROUGH_197.md) · [逐轮索引](notes/reassessment-149/README.md) · [八领域](notes/reassessment-149/literature/README.md) · [十三项](notes/reassessment-149/candidates.md) · [依赖图](notes/reassessment-149/graph.md) · [反模型](notes/reassessment-149/models.md)。全面重审已在[157](notes/reassessment-149/strategy-157.md)、[166](notes/reassessment-149/strategy-166.md)、[175](notes/reassessment-149/strategy-175.md)、[184](notes/reassessment-149/strategy-184.md)、[193](notes/reassessment-149/strategy-193.md)、[202](notes/reassessment-149/strategy-202.md) 轮、[211](notes/reassessment-149/strategy-211.md)、[220](notes/reassessment-149/strategy-220.md)、[229](notes/reassessment-149/strategy-229.md) 、[238](notes/reassessment-149/strategy-238.md)、[247](notes/reassessment-149/strategy-247.md)、[256](notes/reassessment-149/strategy-256.md)、[265](notes/reassessment-149/strategy-265.md) 及[274](notes/reassessment-149/strategy-274.md) 轮完成，下次不迟于第 283 轮。连续两轮仅等价改写立即转向，五轮无一般推进则独立重查前提。

* **第 190–195 轮。** [单实法线](notes/reassessment-149/germ-190.md)、[双边与多片](notes/reassessment-149/many-191.md)、[直管入口](notes/reassessment-149/entrance-192.md)、[法导四阶与面积](notes/reassessment-149/jet-192.md)、[复直线绕行](notes/reassessment-149/detour-194.md)给固定对的条件检验。反例方面，[有限阶真空实解](notes/reassessment-149/vacuum-192.md)可逐级换内件，[切球与有限阶界](notes/reassessment-149/tangent-195.md)说明哪些最远点图必须退化。
* **固定对。** [180 多开口首值](notes/reassessment-149/aperture-180.md)与[182 隐藏层](notes/reassessment-149/fixed-182.md)给几何排除。[180 单束方向](notes/reassessment-149/single-180.md)、[182 两模](notes/reassessment-149/nested-182.md)、[183 热核有限谱](notes/reassessment-149/heat-183.md)比较真实方向差并给拒绝证书。相交时只在无界公共外域等场，参见[分件源](notes/reassessment-149/glue-183.md)和[跨极点修正](notes/reassessment-149/flow-183.md)。没有排尽孤立方向。
* **几何。** [169 亚纯延拓](notes/reassessment-149/curve-169.md)、[184 单圆弧](papers/coaxial/review-184.md)、[185 极点阶及非圆截面](notes/reassessment-149/orders-185.md)得到单弧的全波数几何限制，含两件均无刚体对称的例子。未知一般解析壁是否提供任何一条所需路径。不从固定候选臆推其可变形。
* **独立反例。** [178 辐射](notes/reassessment-149/complex-178.md)的二阶负号在[179 真实高频路径](notes/reassessment-149/vacuum-179.md)翻转。[179 正势](notes/reassessment-149/range-179.md)可[精确匹配无对称外件](notes/reassessment-149/analytic-179.md)，内区有介质。[181 能量极限](notes/reassessment-149/energy-181.md)与[随动谱差](notes/reassessment-149/asym-181.md)包含真空退化列，尚无真空光滑极限。[186 有限解析族与平坦路径](notes/reassessment-149/compact-186.md)区分解析参数和空间解析。第 187 轮只论固定假想反例的邻域。

第 179–196 轮多项主步骤有局部独立 AI 反查，未独立复证全部旧依赖。第 197 轮面积、有限上界及计数均已有独立 AI 反查。

## 论文与核验

[共轴审稿版](output/pdf/coaxial-drift.pdf#page=41)、[149 上确界](papers/coaxial/review-149.md)、[163 局部带与有限群](papers/coaxial/review-163.md)、[169 单子午弧与整圈区别](papers/coaxial/review-169.md)及[184 单圆弧复核](papers/coaxial/review-184.md)，此前保留。[74 页稿定理 7.10](output/pdf/coaxial-hidden.pdf#page=67)及[第 243 轮评议](papers/coaxial/review-243.md)为内部 AI 辅助审稿版。[71 页稿定理 7.8](output/pdf/coaxial-one-mode.pdf#page=65)、[第 230 轮复核](papers/coaxial/review-230.md)与[第 229 轮不同版本](papers/coaxial/review-229.md)均保留。第 282 轮 [LeafReturn](InverseScattering/LeafReturn.lean) 只验第 281 轮的非共振及固定向量降阶，保留[首次类型错误](experiments/devcloud/20261216T170315Z-7ba97fba/run.log)，[修正后全构建](experiments/devcloud/20261216T170440Z-5ef47016/run.log) 4255 项通过，[四项查询](experiments/devcloud/20261216T170440Z-5ef47016/lean-axioms.log)仅标准公理。第 272 轮 [PhaseFiber](InverseScattering/PhaseFiber.lean) 只核验两个原像的四条代数恒等式，[全构建](experiments/devcloud/20261216T163003Z-d6d8c68a/run.log) 4254 项通过，[四项公理](experiments/devcloud/20261216T163003Z-d6d8c68a/lean-axioms.log)限标准公理。第 259 轮 [MeridianSymbol](InverseScattering/MeridianSymbol.lean) 只核验子午极阶奇偶、角向非零、次阶消元与误判样例的代数，[全构建](experiments/devcloud/20261216T155314Z-2a06db6b/run.log) 4253 项通过，[四项公理](experiments/devcloud/20261216T155314Z-2a06db6b/lean-axioms.log)仅标准三项。第 242 轮 [RulingSeparation](InverseScattering/RulingSeparation.lean) 核验零方向、直线、乘子与有限前缀，[全量构建](experiments/devcloud/20261216T145839Z-3a37dd81/run.log) 4252 项通过，[四项公理查询](experiments/devcloud/20261216T145839Z-3a37dd81/lean-axioms.log)限标准公理。联合核及物理应用为纸笔证明。第 234 轮 [AxialMultiplicity](InverseScattering/AxialMultiplicity.lean) 的[全量构建](experiments/devcloud/20261216T142907Z-d00cbc91/run.log) 4251 项通过，[四项公理](experiments/devcloud/20261216T142907Z-d00cbc91/lean-axioms.log)限标准公理，未核验解析输入。第 229 轮 [PhysicalJet](InverseScattering/PhysicalJet.lean) 的[全量构建](experiments/devcloud/20261216T140945Z-43cfed5c/run.log) 4250 项通过，[三条代数的公理记录](experiments/devcloud/20261216T140945Z-43cfed5c/lean-axioms.log)均为标准三项，未形式化解析步骤。第 220 轮 [BoundedBridge](InverseScattering/BoundedBridge.lean) 只核验双符号实聚点推论与抛物面代数，[全量构建](experiments/devcloud/20261216T132321Z-d1dca8d1/run.log) 4249 项通过，[两项公理](experiments/devcloud/20261216T132321Z-d1dca8d1/lean-axioms.log)均为三项标准公理。第 210 轮 [ProbeMoment](InverseScattering/ProbeMoment.lean) 仅核验压力和秩一行的四步代数，[全量构建](experiments/devcloud/20261216T113142Z-319d578c/run.log) 4248 项通过。第 202 轮加入[上侧同高接触](papers/coaxial/review-202.md)，用独立入口编译[70 页审阅版](output/pdf/coaxial-contact.pdf#page=63)。旧入口 68 页图像在比对分辨率下无差异。[FoldReturn](InverseScattering/FoldReturn.lean) 只核对首项系数的代数和符号，[全量构建](experiments/devcloud/20261216T105000Z-2359c528/run.log) 4247 项通过，原警告保留。未投稿。以[第 148 轮前核验明细](STATE_THROUGH_148.md#论文与核验)和[远端回执](experiments/devcloud/README.md)界定 Lean 范围。[DominantAtoms](InverseScattering/DominantAtoms.lean) 核对第 156 轮行占优与维数界，[FinitePressure](InverseScattering/FinitePressure.lean) 仅核对紧性取有限参数及光学切行平方差。[PhaseSampling](InverseScattering/PhaseSampling.lean) 仅核对第 171 轮的三相代数与系数归纳。[全量构建](experiments/devcloud/20261216T075400Z-dfcf1bf0/run.log) 4244 项通过，旧 TwistingRimPeriod 弃用警告仍在。[TraceEnergy](InverseScattering/TraceEnergy.lean) 核对第 181 轮二阶矩阵判据和零弱极限时的平衡，[新构建](experiments/devcloud/20261216T085428Z-733a2838/run.log) 4245 项通过，保留同一旧警告。新重算仅走 orbenchtest。[第 193 轮论文反查](papers/coaxial/review-193.md)与[TubeRatio](InverseScattering/TubeRatio.lean) 分开。后者仅核对四截面模态方程后的代数及极限，[全量构建](experiments/devcloud/20261216T095935Z-e45ec2a7/run.log) 4246 项通过，原警告保留。无完整 PDE 形式化或同行评审。原 Goal 已恢复 active，未更换目标或标记完成。

## 工作区保护

保留全部旧修改及未跟踪文件，包括 PROBLEM.md。与 r214 核对，该轮 974 个未跟踪文件除本交接和第 149 轮目录索引外逐字节相同，原题与 notes/history.md 的既有补丁不变。归档 STATE_THROUGH_148.md 与旧交接逐字节相同。[恢复规则](STATE_THROUGH_148.md#工作区保护)适用于 .git/research-checkpoints/，只能在另一个空副本恢复。STATE_THROUGH_186.md 与 r186 检查点中的交接原件逐字节相同。[STATE_THROUGH_197.md](STATE_THROUGH_197.md) 与 r197 交接按字节核对。STATE_THROUGH_234.md 与 r234 检查点中的交接原件逐字节相同。第 264 轮交接按字节归档。第 225–264 轮共 40 份归档摘要通过，r236 的 1035 个未跟踪文件只有本交接、重审索引、论文 README 与 main.tex 发生更新，原题及 notes/history.md 的旧补丁不变。保留 r149 起逐轮检查点，r282 为本阶段交接，请按 r 编号选最新已核验目录。未暂存、提交、推送或对外发布。
