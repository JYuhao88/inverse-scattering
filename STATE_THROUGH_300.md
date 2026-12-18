# 三维单平面波反散射唯一性 · 接管页

2026-12-17，main 基线 f25306b2（第 88 轮）。先读 [AGENTS.md](AGENTS.md)、[原题](experiments/danus/single-wave-uniqueness/PROBLEM.md)，按需查 [旧研究索引](notes/audit-20261212/README.md) 和 [第 148 轮及以前交接原件](STATE_THROUGH_148.md)。无需旧会话。

**原题未决。** 任意给定 \(k>0,d\in S^2\) 实，同一束 \(e^{ikd\cdot x}\)，三维有界连通光滑声软体且外域连通，全方向复远场相同是否推出同域，或有精确反例。一般严格嵌套缺排除物理外法导落入完整夹层迹空间，互不包含缺排除两侧同时弱拼接。等场直接只在无界公共外域。不得假定反例可变形或逼近临界几何。

## 第 300 轮 · 当前交接

[两极完整零迹与三条方位分量](notes/reassessment-149/poles-300.md) · [指定无理转角的快速衰减反模型](notes/reassessment-149/exception-300.md)

真单束远幅的零方位阶若为非零常数、负一阶消失，则正一阶不可能只是任意单个球谐，全部更高阶自由。双手性一次模式有显式圆约束。任意预给无理转角均有满足出射与光学定理的多项关系反模型，由真壁判据排除。Lean 仅核验两项实代数，远端全量 4257 项通过，原警告保留。

**第 301 轮**　完成八领域与十三候选重审，优先把低阶极点检验提升为非对称固定对的一条有障碍射线唯一性判据。

## 第 299 轮 · 阶段记录

[转角秩与整数幂的可数例外](notes/reassessment-149/orbits-299.md) · [变轴刚性、任意运动族和单个无理旋转](notes/reassessment-149/motions-299.md)

对真实平面波，任意可达搬移族若有有理函数有限秩，则模真实轴旋转至多剩可数个运动，紧集上统一次数只剩有限个。微分生成证明允许不交换的变轴运动和球形凸支撑。单个无限阶相对运动的两项关系没有例外步长。一般零迹尚未迫出关系。

**第 300 轮**　反查给定无理步长的多项关系，检验快速衰减和真实完整零迹能否排除例外。301 进行全面战略重审。

## 第 298 轮 · 阶段记录

[小列、真净空与迭代切平面](notes/reassessment-149/clearance-298.md) · [反向穿越要求完整导通能力](notes/reassessment-149/passage-298.md) · [第 297 轮补录的有限维例外](notes/reassessment-149/pairs-297.md)

真实小列和两个负部一致局部 Lipschitz，乘积二阶、流一阶、应力二范数受控。第 290 轮反向穿越型的填充体必迭代趋于整张切平面，同时每个法向圆柱的绝缘能量须趋于无障碍值，排除固定比例阻断。正轴残余与互奇源未排除。第 297 轮补证了固定夹层至多 m 条无向轴可逃过有界远幅下的双列放大。

**第 299 轮**　核对无限阶相对运动和连续搬移的纯波刚性，接续第 296 轮。

## 第 297 轮 · 阶段记录

[逐点 Robin 逼近的放大、固定带和实谱调谐](notes/reassessment-149/growth-draft-297.md) · [纯波两列的谱窗维数与外壁符号](notes/reassessment-149/pairs-297.md)

若严格嵌套极限声软失配，光滑小内系数和完整外壁测试迫内迹在任意固定负阶超幂放大，统一解析时指数放大并传至内侧固定子带。严格负内系数需极近实谱。利用两颗纯行波原子与有界远幅，夹层非共振时窗口至少二重。若外系数非正且一致趋零，撤去远幅界并得到至少 2 减夹层重数。没有得到声软反例。

**第 298 轮**　查两源粗糙极限的双列净空及对反向穿越的实际约束。

## 第 296 轮 · 阶段记录

[散射凸支撑的微分不变性与局部全阶秩](notes/reassessment-149/carrier-296.md)

给出球外延拓半径的复球增长公式和多项式除法证明，得到任意非零常系数微分（模 Helmholtz）保留整个散射凸支撑、有限平移的精确 Minkowski 和。给任意固定对的差室小球实模作全阶秩检验，撤去整室全等，可横移和镜反，须共同可达及支撑能分开。尚无一般室违反的证明。

**第 297 轮**　复核负 Robin 严格反例逼近所需的迹放大、调谐与内层传播。随后查双列净空、无理相对运动。301 前后按时全面重审。

## 第 295 轮 · 阶段记录

[无对称、同频精确双根和全方向法导正间隔](notes/reassessment-149/split-295.md) · [可见区穿零与相位缺口](notes/reassessment-149/scope-295.md)

构造一类固定横交对，无刚体对称且互不全等，有公共口袋和三条正交交线，可令均无平面开弧。在三分之一核心低谱窗内保持两个差室的第二根精确二重且交叉满秩。全部物理入射方向的真实法导与整个复重根迹空间仍有正距离。仅覆盖所构造类，原题未决。普通电流矩阵即使穿内零也应与第 121 轮旧法合并，缺相位射线时证书失效。

**第 296 轮**　转向无对称参考体时的单束障碍，先查能否用局部角向消去量和纯入射的轴向残差，在固定非轴几何直接检验任意二重迹空间。独立路线查两源互奇和有界能量的严格反例。下次全面重审不迟于 301。

## 第 294 轮 · 阶段记录

[三分之一核心内正交交圈、同时共振和满秩](notes/reassessment-149/caps-294.md)

构造两件光滑障碍物，核心半径比 1/3，三圈正交，单个封闭口袋，差室同频有两套实模，包围环域恰四个严格低根且物理待选的二列交叉块可满秩。排除仅凭这些谱与几何条件迫亏秩的推断。没有给定入射匹配。

**第 295 轮**　定频移除可能的第三实模，并破除每件全部刚体对称，检查纯行波法导是否有统一正缺口。

## 第 293 轮 · 阶段记录

[口袋交叉实块、分离与旧试验覆盖](notes/reassessment-149/angular-293.md)

在包围域严格低谱至多四时，若两实模对两实模的交叉块为零，则两件的每一个真实相位投影都必须在共用口袋变号，无需口袋首值条件。若口袋首值有间隔且两件各有一条定号投影，则物理交叉块必满秩。第 292 轮普通可见片计数受旧完整角矩阵覆盖，已更正研究评价。

**第 294 轮**　攻满秩交叉块及低谱四时的真正障碍。检验能否利用口袋入射面上两套实际 Cauchy 迹排除满秩，避免继续优化等价的普通角列。保留独立互奇源和真零迹分支。

## 第 292 轮 · 阶段记录

[八领域十三项全面重审](notes/reassessment-149/strategy-292.md) · [固定对的可见电流矩阵和两侧联合计数](notes/reassessment-149/pencil-292.md)

一般唯一性和严格反例均未完成。给任意实重组下仅用可见片的有限判据，局部非正方向成双计入，横交时独占部额外方向不增加口袋矩阵秩。无图极限仍可能两源互奇，负 Robin 流面仍缺完整零迹。

**第 293 轮**　首查固定两侧口袋交矩阵是否随实重组必降秩，比较电流计数与旧可见谱判据。并行检验边界互奇源与有一致能量的真壁反例方案。下次全面重审不迟于第 301 轮。

## 第 291 轮 · 阶段记录

[无绕数前提的双倍谱计数与尖锐截断代价](notes/reassessment-149/current-291.md) · [平坦谱与有向电流](notes/reassessment-149/twist-draft-291.md)

任意固定严格夹层中，电流二次型的每个负方向迫两个低于 k² 的方向，无需内部涡线绕数延到全域。计入端点后给普通低谱数不超过二或外件不超过四时的局部有向流界。半相位截断代价提高到尖锐 1/4。尚欠由纯单束迫违反的机制。

**第 292 轮**　八领域十三候选重审，优先探索单束强迫电流失衡、互奇源和真空零迹逼近。

## 第 290 轮 · 阶段记录

[共同源整流性、唯一放大与体积限制](notes/reassessment-149/planes-290.md) · [两类放大及双侧独立模型](notes/reassessment-149/blowup-draft-290.md)

对准连续函数作容量截断，转到两不交真开域的调和测度。两源重叠部分二维整流，几乎处处唯一放大为互斥或反向穿越，共同零集体积密度为零。仅有支撑一致仍容许两源互奇。Lean 只验斜率代数。

**第 291 轮**　检验一般严格夹层的平坦线丛谱约束与有向电流。第 292 轮全面重审。

## 第 289 轮 · 阶段记录

[固定层距与能量审查](notes/reassessment-149/tori-high-289.md) · [固定物理频率的高阶构造](notes/reassessment-149/tori-high-draft-289.md)

撤掉第 287 轮几何缩小。可固定分离的极限几何，实负 Robin 系数光滑趋零，远幅还可趋于任一真件远幅。壁迹却指数增长。另证一阶界或非负侧可迫真实声软极限。尚无这样的有界例。

**第 290 轮**　核验双变号同源点的必要结构和局部模型，区分平面代数核验与一般 PDE。

## 第 288 轮 · 阶段记录

[无图极限两相各自必须变号](notes/reassessment-149/sign-288.md)

在双侧第二根间隔下撤掉单列存活分支。以定号列的零集分割另一列，证明外部部分的源同时受两个互斥次调和相控制，放大后混合应力排除非零源。固定对上若两侧积分均大，所选两条弱相的四个符号各须有统一正质量。仍可能同时变号。

**第 289 轮**　检验固定尺度多层标量模型的统一估计、符号、远幅逼近与真壁差距。再攻双变号。

## 第 287 轮 · 阶段记录

[标量 Robin 审查及负号更正](notes/reassessment-149/tori-287.md) · [非轴环面族完整构造](notes/reassessment-149/tori-draft-287.md)

纯行波和同一真空外场给不可数层精确逐点实 Robin 律，壁面非轴非代数，系数逐壁确定。核查小除子迭代和通量。缩放使系数趋零时总场迹反而发散，有限中心仍禁止声软。

**第 288 轮**　在无图极限证明单列定号不可能，分别检查局部正负相和互奇能量。继续独立审查固定尺度高频构造。

## 第 286 轮 · 阶段记录

[两相可达支撑一致与光滑细柱模型](notes/reassessment-149/screen-286.md)

证明从外半球可达的两个无源分支相同。构造同一局部穿孔域上满足定向、分面弱通量和混合 Kato 的两列解，混合应力明确排除了它们的极限。尚不能排除两源在同一粗糙集合一起出现。

**第 287 轮**　逐项审查纯平面波产生的实标量 Robin 环面族，并界定与声软的差距。

## 第 285 轮 · 阶段记录

[真实匹配的逐点法导乘积与无缺陷混合应力](notes/reassessment-149/stress-285.md)

用四维两相单调公式获得固定真壁法导的逐点乘积上界。两列各有独立弱相时，若两侧角谱积分趋无穷，极限混合应力严格无散度。通过混合 Kato 证明交叉能量无缺陷，未假设各自强一阶收敛。

**第 286 轮**　写出光滑细柱的局部穿孔模型，检验它通过的旧约束以及新应力为何排除它。独立核对精确标量流面。

## 第 284 轮 · 阶段记录

[两弱相角间隔、定向和单列存活条件](notes/reassessment-149/oriented-284.md)

两件的第二个净空特征值均有正间隔时，两侧角谱积分若都很大，两条弱实相方向必分离，公开面各自只有一条有向射线承载主要复法导。极限同一局部球中不能两相都定号，若仅一相定号则另一相必须在前者的零集上占有正质量。

**第 285 轮**　用同一光滑穿孔域的两列真空解检验单列存活能否兼容分面绝对通量。独立推进两张严格嵌套的逐点标量 Robin 流面。

## 第 283 轮 · 阶段记录

[八领域十三项全面重审](notes/reassessment-149/strategy-283.md) · [容许方向失效的零容量例外集](notes/reassessment-149/punctures-283.md)

一般唯一性与严格反例仍未决。第 278 轮放宽横交第二件的条件。第 281–282 轮排除非代数整壁上的正则复方向并限制局部回归。第 283 轮允许若干法导非零的例外点，须检验共形容量。仅有壁上共线还不能触发上述方向场定理。

**第 284 轮**　优先恢复无需代数性假设的路线。用单符号控制和混合 Kato 测试粗糙极限的相位能否在局部定号，同时独立检验第 276 轮局部微分律降到标量乘法的障碍。下次不迟于第 292 轮全面重审。

## 第 282 轮 · 阶段记录

[任意普通开壁片上的全部回归芽与形式核验](notes/reassessment-149/germ-282.md)

撤掉整壁处处正则的要求，在满足条件的普通壁片内，每一保向横向回归芽必须恒等，含一次部分为一的情形。Lean 只核验第 281 轮的固定向量降阶。

**第 283 轮**　八领域与十三项全面重审。归档 r282 交接及远端回执，区分需方向场的定理与无此假设的横交判据。

## 近两段交接

[第 282 轮为止完整交接原件](STATE_THROUGH_282.md)已与 r282 字节核对。第 266–273 轮见[第 274 轮重审](notes/reassessment-149/strategy-274.md)，第 275–282 轮见[第 283 轮重审](notes/reassessment-149/strategy-283.md)。第 257–264 轮见[第 265 轮重审](notes/reassessment-149/strategy-265.md)及[第 264 轮档案](STATE_THROUGH_264.md)，第 247–255 轮见[第 256 轮重审](notes/reassessment-149/strategy-256.md)，更早见[第 246 轮档案](STATE_THROUGH_246.md)。

* **无需预设代数方向。** [两符号](notes/reassessment-149/signs-269.md)、[混合通量](notes/reassessment-149/interlaced-270.md)、[单侧临界](notes/reassessment-149/one-side-278.md)共同给横交及嵌套的逐半径谱判据。[285 混合应力](notes/reassessment-149/stress-285.md)、[288 双变号](notes/reassessment-149/sign-288.md)及[290 切平面](notes/reassessment-149/planes-290.md)放宽对普通图的依赖，互奇源仍未排。固定对另见[291 电流](notes/reassessment-149/current-291.md)与[292 可见矩阵](notes/reassessment-149/pencil-292.md)。
* **纯行波与完整真壁。** [代数偏导](notes/reassessment-149/algebraic-267.md)、[两幅值](notes/reassessment-149/fiber-272.md)、[角微分秩](notes/reassessment-149/rank-273.md)、[实路径延拓](notes/reassessment-149/continuation-277.md)、[法导相位](notes/reassessment-149/wall-275.md)、[法向流](notes/reassessment-149/flow-279.md)、[秩二](notes/reassessment-149/return-280.md)、[任意有限秩](notes/reassessment-149/flag-281.md)和[普通片](notes/reassessment-149/germ-282.md)。一般同测尚未给出开球上的代数微分关系。
* **反例压力测试。** [两中心模型](notes/reassessment-149/model-274.md)及[有限阶局部律](notes/reassessment-149/local-276.md)可同时保持低秩、出射与无损互易。[289 固定层距](notes/reassessment-149/tori-high-289.md)已做到逐点实负 Robin 系数光滑趋零，壁迹指数增长，仍欠两件真空声软障碍物同测。

## 主线与证据

[第 234 轮为止交接原件](STATE_THROUGH_234.md) · [第 211 轮为止交接原件](STATE_THROUGH_211.md)。第 157 轮已完成用户指定的第 158 轮前重审。当前重审见[第 292 轮八领域与十三项](notes/reassessment-149/strategy-292.md)。

* **第 221–228 轮。** [221 可达端点](notes/reassessment-149/ends-221.md)、[222 同束实相](notes/reassessment-149/quadrature-222.md)与[223 真空反模型](notes/reassessment-149/mimic-223.md)、[224 外壁首项](notes/reassessment-149/divide-224.md)、[225 投影代价](notes/reassessment-149/gap-225.md)、[226 速度像](notes/reassessment-149/motion-226.md)、[227 统一单点](notes/reassessment-149/onepoint-227.md)及[228 实源降阶](notes/reassessment-149/physical-228.md)。未证明任意真实候选空间都排斥预给平面波。
* **第 212–220 轮。** 见[第 220 轮重审](notes/reassessment-149/strategy-220.md)。[口袋回差](notes/reassessment-149/pocket-213.md)与[带内控制](notes/reassessment-149/oblique-215.md)区分真实延拓和近似拼接。[有界两端](notes/reassessment-149/bounded-219.md)只在确有指定延拓时给结论。

[第 211 轮交接存档](STATE_THROUGH_211.md)与 r211 检查点已按字节比对。第 198–211 轮的完整逐轮记录在该文件。

* **第 200–203 轮。** [真实零图标记](notes/reassessment-149/strata-200.md)、[可延拓路径](notes/reassessment-149/pass-201.md)、[临界球单相](notes/reassessment-149/critical-201.md)、[高阶谱尾](notes/reassessment-149/residue-203.md)限制候选真壁及退化序列。[第 202 轮重审](notes/reassessment-149/strategy-202.md)同时核查论文的接触定理。
* **第 204–209 轮。** [相位旋度](notes/reassessment-149/curl-204.md)、[有向跨面](notes/reassessment-149/flux-205.md)、[近壁局部模型](notes/reassessment-149/boundary-205.md)、[斜率峰](notes/reassessment-149/contact-206.md)、[反相片](notes/reassessment-149/slices-207.md)、[切口通量](notes/reassessment-149/cut-208.md)和[首返](notes/reassessment-149/return-209.md)用于固定参考件。回归区未必由零壁封闭，近壁模型未实现真实入射。
* **第 210 轮。** [局部矩](notes/reassessment-149/moment-210.md)、[频率圆](notes/reassessment-149/spectrum-210.md)、[单辅助球](notes/reassessment-149/probe-210.md)给完整候选空间的有限阶检验。对一般 m 分量场 m≥12 的充分阶数 ⌊m/2⌋ 已有反模型证明不可再降。物理行另有出射与真壁信息。

[第 197 轮及以前交接原件](STATE_THROUGH_197.md) · [逐轮索引](notes/reassessment-149/README.md) · [八领域](notes/reassessment-149/literature/README.md) · [十三项](notes/reassessment-149/candidates.md) · [依赖图](notes/reassessment-149/graph.md) · [反模型](notes/reassessment-149/models.md)。全面重审已在[157](notes/reassessment-149/strategy-157.md)、[166](notes/reassessment-149/strategy-166.md)、[175](notes/reassessment-149/strategy-175.md)、[184](notes/reassessment-149/strategy-184.md)、[193](notes/reassessment-149/strategy-193.md)、[202](notes/reassessment-149/strategy-202.md) 轮、[211](notes/reassessment-149/strategy-211.md)、[220](notes/reassessment-149/strategy-220.md)、[229](notes/reassessment-149/strategy-229.md) 、[238](notes/reassessment-149/strategy-238.md)、[247](notes/reassessment-149/strategy-247.md)、[256](notes/reassessment-149/strategy-256.md)、[265](notes/reassessment-149/strategy-265.md)、[274](notes/reassessment-149/strategy-274.md) 及[283](notes/reassessment-149/strategy-283.md) 轮完成，下次不迟于第 292 轮。连续两轮仅等价改写立即转向，五轮无一般推进则独立重查前提。

* **第 190–195 轮。** [单实法线](notes/reassessment-149/germ-190.md)、[双边与多片](notes/reassessment-149/many-191.md)、[直管入口](notes/reassessment-149/entrance-192.md)、[法导四阶与面积](notes/reassessment-149/jet-192.md)、[复直线绕行](notes/reassessment-149/detour-194.md)给固定对的条件检验。反例方面，[有限阶真空实解](notes/reassessment-149/vacuum-192.md)可逐级换内件，[切球与有限阶界](notes/reassessment-149/tangent-195.md)说明哪些最远点图必须退化。
* **固定对。** [180 多开口首值](notes/reassessment-149/aperture-180.md)与[182 隐藏层](notes/reassessment-149/fixed-182.md)给几何排除。[180 单束方向](notes/reassessment-149/single-180.md)、[182 两模](notes/reassessment-149/nested-182.md)、[183 热核有限谱](notes/reassessment-149/heat-183.md)比较真实方向差并给拒绝证书。相交时只在无界公共外域等场，参见[分件源](notes/reassessment-149/glue-183.md)和[跨极点修正](notes/reassessment-149/flow-183.md)。没有排尽孤立方向。
* **几何。** [169 亚纯延拓](notes/reassessment-149/curve-169.md)、[184 单圆弧](papers/coaxial/review-184.md)、[185 极点阶及非圆截面](notes/reassessment-149/orders-185.md)得到单弧的全波数几何限制，含两件均无刚体对称的例子。未知一般解析壁是否提供任何一条所需路径。不从固定候选臆推其可变形。
* **独立反例。** [178 辐射](notes/reassessment-149/complex-178.md)的二阶负号在[179 真实高频路径](notes/reassessment-149/vacuum-179.md)翻转。[179 正势](notes/reassessment-149/range-179.md)可[精确匹配无对称外件](notes/reassessment-149/analytic-179.md)，内区有介质。[181 能量极限](notes/reassessment-149/energy-181.md)与[随动谱差](notes/reassessment-149/asym-181.md)包含真空退化列，尚无真空光滑极限。[186 有限解析族与平坦路径](notes/reassessment-149/compact-186.md)区分解析参数和空间解析。第 187 轮只论固定假想反例的邻域。

第 179–196 轮多项主步骤有局部独立 AI 反查，未独立复证全部旧依赖。第 197 轮面积、有限上界及计数均已有独立 AI 反查。

## 论文与核验

[共轴审稿版](output/pdf/coaxial-drift.pdf#page=41)、[149 上确界](papers/coaxial/review-149.md)、[163 局部带与有限群](papers/coaxial/review-163.md)、[169 单子午弧与整圈区别](papers/coaxial/review-169.md)及[184 单圆弧复核](papers/coaxial/review-184.md)，此前保留。[74 页稿定理 7.10](output/pdf/coaxial-hidden.pdf#page=67)及[第 243 轮评议](papers/coaxial/review-243.md)为内部 AI 辅助审稿版。[71 页稿定理 7.8](output/pdf/coaxial-one-mode.pdf#page=65)、[第 230 轮复核](papers/coaxial/review-230.md)与[第 229 轮不同版本](papers/coaxial/review-229.md)均保留。第 290 轮 [InterfaceFlux](InverseScattering/InterfaceFlux.lean) 仅验两侧斜率和混合绝对通量代数，[全构建](experiments/devcloud/20261216T173038Z-0bfb3ee3/run.log) 4256 项通过，[四项公理](experiments/devcloud/20261216T173038Z-0bfb3ee3/lean-axioms.log)限标准三项。第 282 轮 [LeafReturn](InverseScattering/LeafReturn.lean) 只验第 281 轮的非共振及固定向量降阶，保留[首次类型错误](experiments/devcloud/20261216T170315Z-7ba97fba/run.log)，[修正后全构建](experiments/devcloud/20261216T170440Z-5ef47016/run.log) 4255 项通过，[四项查询](experiments/devcloud/20261216T170440Z-5ef47016/lean-axioms.log)仅标准公理。第 272 轮 [PhaseFiber](InverseScattering/PhaseFiber.lean) 只核验两个原像的四条代数恒等式，[全构建](experiments/devcloud/20261216T163003Z-d6d8c68a/run.log) 4254 项通过，[四项公理](experiments/devcloud/20261216T163003Z-d6d8c68a/lean-axioms.log)限标准公理。第 259 轮 [MeridianSymbol](InverseScattering/MeridianSymbol.lean) 只核验子午极阶奇偶、角向非零、次阶消元与误判样例的代数，[全构建](experiments/devcloud/20261216T155314Z-2a06db6b/run.log) 4253 项通过，[四项公理](experiments/devcloud/20261216T155314Z-2a06db6b/lean-axioms.log)仅标准三项。第 242 轮 [RulingSeparation](InverseScattering/RulingSeparation.lean) 核验零方向、直线、乘子与有限前缀，[全量构建](experiments/devcloud/20261216T145839Z-3a37dd81/run.log) 4252 项通过，[四项公理查询](experiments/devcloud/20261216T145839Z-3a37dd81/lean-axioms.log)限标准公理。联合核及物理应用为纸笔证明。第 234 轮 [AxialMultiplicity](InverseScattering/AxialMultiplicity.lean) 的[全量构建](experiments/devcloud/20261216T142907Z-d00cbc91/run.log) 4251 项通过，[四项公理](experiments/devcloud/20261216T142907Z-d00cbc91/lean-axioms.log)限标准公理，未核验解析输入。第 229 轮 [PhysicalJet](InverseScattering/PhysicalJet.lean) 的[全量构建](experiments/devcloud/20261216T140945Z-43cfed5c/run.log) 4250 项通过，[三条代数的公理记录](experiments/devcloud/20261216T140945Z-43cfed5c/lean-axioms.log)均为标准三项，未形式化解析步骤。第 220 轮 [BoundedBridge](InverseScattering/BoundedBridge.lean) 只核验双符号实聚点推论与抛物面代数，[全量构建](experiments/devcloud/20261216T132321Z-d1dca8d1/run.log) 4249 项通过，[两项公理](experiments/devcloud/20261216T132321Z-d1dca8d1/lean-axioms.log)均为三项标准公理。第 210 轮 [ProbeMoment](InverseScattering/ProbeMoment.lean) 仅核验压力和秩一行的四步代数，[全量构建](experiments/devcloud/20261216T113142Z-319d578c/run.log) 4248 项通过。第 202 轮加入[上侧同高接触](papers/coaxial/review-202.md)，用独立入口编译[70 页审阅版](output/pdf/coaxial-contact.pdf#page=63)。旧入口 68 页图像在比对分辨率下无差异。[FoldReturn](InverseScattering/FoldReturn.lean) 只核对首项系数的代数和符号，[全量构建](experiments/devcloud/20261216T105000Z-2359c528/run.log) 4247 项通过，原警告保留。未投稿。以[第 148 轮前核验明细](STATE_THROUGH_148.md#论文与核验)和[远端回执](experiments/devcloud/README.md)界定 Lean 范围。[DominantAtoms](InverseScattering/DominantAtoms.lean) 核对第 156 轮行占优与维数界，[FinitePressure](InverseScattering/FinitePressure.lean) 仅核对紧性取有限参数及光学切行平方差。[PhaseSampling](InverseScattering/PhaseSampling.lean) 仅核对第 171 轮的三相代数与系数归纳。[全量构建](experiments/devcloud/20261216T075400Z-dfcf1bf0/run.log) 4244 项通过，旧 TwistingRimPeriod 弃用警告仍在。[TraceEnergy](InverseScattering/TraceEnergy.lean) 核对第 181 轮二阶矩阵判据和零弱极限时的平衡，[新构建](experiments/devcloud/20261216T085428Z-733a2838/run.log) 4245 项通过，保留同一旧警告。新重算仅走 orbenchtest。[第 193 轮论文反查](papers/coaxial/review-193.md)与[TubeRatio](InverseScattering/TubeRatio.lean) 分开。后者仅核对四截面模态方程后的代数及极限，[全量构建](experiments/devcloud/20261216T095935Z-e45ec2a7/run.log) 4246 项通过，原警告保留。无完整 PDE 形式化或同行评审。原 Goal 已恢复 active，未更换目标或标记完成。

## 工作区保护

保留全部旧修改及未跟踪文件，包括 PROBLEM.md。与 r214 核对，该轮 974 个未跟踪文件除本交接和第 149 轮目录索引外逐字节相同，原题与 notes/history.md 的既有补丁不变。归档 STATE_THROUGH_148.md 与旧交接逐字节相同。[恢复规则](STATE_THROUGH_148.md#工作区保护)适用于 .git/research-checkpoints/，只能在另一个空副本恢复。STATE_THROUGH_186.md 与 r186 检查点中的交接原件逐字节相同。[STATE_THROUGH_197.md](STATE_THROUGH_197.md) 与 r197 交接按字节核对。STATE_THROUGH_234.md 与 r234 检查点中的交接原件逐字节相同。第 264 轮交接按字节归档。第 225–264 轮共 40 份归档摘要通过，r236 的 1035 个未跟踪文件只有本交接、重审索引、论文 README 与 main.tex 发生更新，原题及 notes/history.md 的旧补丁不变。第 225–282 轮 58 份归档校验通过，r266 已有的 1085 个未跟踪文件中只有本交接与新轮次索引更新。第 282 轮交接按字节归档。第 225–293 轮 69 份归档摘要通过，r283 已有的 1123 个未跟踪文件中只有本交接与重审索引更新。保留 r149 起逐轮检查点，r300 为本阶段交接，请按 r 编号选最新已核验目录。未暂存、提交、推送或对外发布。
