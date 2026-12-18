# 三维单平面波反散射唯一性 · 接管页

2026-12-17，main 基线 f25306b2（第 88 轮）。先读 [AGENTS.md](AGENTS.md)、[原题](experiments/danus/single-wave-uniqueness/PROBLEM.md)，按需查 [旧研究索引](notes/audit-20261212/README.md) 和 [第 148 轮及以前交接原件](STATE_THROUGH_148.md)。无需旧会话。

**原题未决。** 任意给定 \(k>0,d\in S^2\) 实，同一束 \(e^{ikd\cdot x}\)，三维有界连通光滑声软体且外域连通，全方向复远场相同是否推出同域，或有精确反例。一般严格嵌套缺排除物理外法导落入完整夹层迹空间，互不包含缺排除两侧同时弱拼接。等场直接只在无界公共外域。不得假定反例可变形或逼近临界几何。

## 第 329 轮 · 当前交接

[零局部功差、有限能量测度与真实零迹](notes/reassessment-149/screen-329.md)

无需内领。若局部功差分布为零，原本仅属负一阶空间的源必为有限能量测度，在其上总场零迹，两实相同时为测度约束空间本征函数。要不同测仍通过检验，须在正面积的内壁上完全缺失荷量。内部共振时两代表的分布之差已可检验整壁。仍未推出真源与同测条件矛盾。

**第 330 轮**　全面重审八领域和十三候选，核对零功差方向是否仅改写问题，转向对真实完整解也有约束的新路线。

## 第 328 轮 · 阶段记录

[局部权重、障碍分布与无对称反查](notes/reassessment-149/weighted-328.md) · [真实有限球谐形变的逐阶延拓](notes/reassessment-149/deform-328.md)

在任意固定严格嵌套对上把零总功差加强为局部分布检验。若外场延入整圈内领，零分布等价于全部内迹实现。给任意大固定尺度的无对称真件反查，内件可非解析，使无权功差为零而局部功差严格检出不匹配。旧复旋转定理已给近球唯一性，此处只计方法反查和新判别。

**第 329 轮**　无内领时，研究部分源支撑、光滑零迹与真实开屏的关系，区分何时能从局部零功差恢复整壁。第 330 轮全面重审。

## 第 327 轮 · 阶段记录

[任意严格嵌套的单一障碍方向及真球反查](notes/reassessment-149/obstruction-327.md)

去掉全部稀疏和管状条件，在内壁源空间扣除无外场的核后，保持纯波矩的正实功转移存在与否最多受一个方向阻碍。严格构造外半径 4、内半径在 4−π 与 π 之间的不同测真球，唯一障碍源可实现外壁完整迹及零功差，一级内壁迹仍不合。否定无附加限制的统一正性。

**第 328 轮**　加入局部内壁测试，识别剩余的部分支撑与屏障情形，并查固定对能否由纯波和完整复迹排除。最迟第 330 轮全面重审。

## 第 326 轮 · 阶段记录

[全方向的缺片容量与分段估计](notes/reassessment-149/missing-326.md)

在正轴向也允许一部分格缺失。用参考片容量、已测一方的能量及缺段数的对数控制损失，连续长缺段无需限制其单段格数，仍有总漏失容量条件。项目内交叉审查后又加入逐格容量加权版本。未排除大容量或全壁无可用测度的固定对。

**第 327 轮**　回到任意固定对。检验能否将三个指数矩的有限维转移替换成不依赖稀疏小量的完整边界空间估计，并独立反查该估计在近共振真件上是否必然失败。第 330 轮前后全面重审，最迟 330。

## 第 325 轮 · 阶段记录

[允许缺失窗口的非轴相位余量](notes/reassessment-149/windows-325.md)

对任意固定对，以入射在实际壁测度上扣除两支轴向波的正交余量给定量必要条件，无稀疏性也成立。用于可增宽稀疏件时只需正比例窗口满足投影条件且横向相位差离零。纯轴向余量消失。新增 Lean 三个有限代数声明，首次缺导入后已修正，远端全量 4259 项通过，未核验解析证明。

**第 326 轮**　保留未覆盖格的正定实部，在包括纯轴向的全部方向上以缺片容量和位置控制误差。

## 第 324 轮 · 阶段记录

[实际壁上的三项指数矩转移](notes/reassessment-149/copy-324.md) · [一般非凸填充壁的局部投影判据](notes/reassessment-149/area-324.md)

撤掉填充体凸性，改为每个有源格附近的真实外壁能复现两支轴向波及指定入射的矩。投影面积条件给可检验充分条件，适用于任意长、可增宽稀疏管和非凸横交几何，方向趋于轴向也有效。未证明一般对处处有这种壁片。

**第 325 轮**　去掉逐格覆盖，直接用保留入射而消掉两支轴向波的测度，给出不设稀疏的真源必要条件。反查小偏角和例外格。

## 第 323 轮 · 阶段记录

[扩张横宽定理去掉全部轴长限制](notes/reassessment-149/length-323.md) · [端点全覆盖与 Yukawa 能量](notes/reassessment-149/ends-323.md)

用端点分片、近场能量与长程正定平方差去掉上一轮 η log(2+l)≤P 的全部要求。按波数缩放后，每个高四轴片壁容量的上界 η 和横半径 B≥2 满足 η log B 足够小，即排除不同的凸比较件及凸填充体同测对，任意长度、方向。仍需要参考件稀疏。

**第 324 轮**　转向一般非凸壁的固定对检验。尝试在实际外壁上同时复制轴向两支与入射方向的三个矩，直接抵消长程项。

## 第 322 轮 · 阶段记录

[扩张横宽的稀疏壁与凸比较体排除](notes/reassessment-149/work-322.md) · [凸外壁带相位传递](notes/reassessment-149/transfer-322.md) · [正定长程项与整片实核估计](notes/reassessment-149/sparse-322.md)

给定任意 P，在波数归一后，若每个高四轴片的壁容量至多 η，η log B 足够小，η log(2+l)≤P，且 η 依 P 充分小，则填充并体凸时唯一。排除任意凸比较件。横半径 B 可增长，轴长 l 和总容量可无界。关键是同一束入射在两壁的实功冲突。已作项目内交叉查错。

**第 323 轮**　用整个轴的分段积分、Yukawa 势能量及负一范数取代源总变差，去掉 η log(2+l) 的限制。

## 第 321 轮 · 阶段记录

[真凸长胶囊的尖锐比例及近管估计](notes/reassessment-149/tube-321.md)

构造真实声软凸单件，轴向入射使壁源总量与容量之比趋于 3/2，且体积可有任意预设下界。正定核分离已在第 46 轮使用，固定横宽的稀疏管状真件已有第 52 轮的全方向唯一性。单件尖锐不说明同测对常数二也尖锐。

**第 322 轮**　处理不受固定管宽约束的稀疏壁。结合完整复零迹、纵向长程正定项和同一个前向实功，检验能否排除凸填充体。

## 第 320 轮 · 阶段记录

[八领域和十三候选全面重审](notes/reassessment-149/strategy-320.md) · [差室逐弦与内切线](notes/reassessment-149/chords-320.md) · [方向算子、全谱和与静态严格余量](notes/reassessment-149/pencil-320.md)

给任意有界差室的纯波投影增加严格的静态下界，允许重根和不规则边界。严格嵌套另有逐弦长度与内切处的严格增量。尚无一般散射能量上界形成矛盾。重审后转入内外壁的同一带相位实功。下次全面重审不迟于 330。

**第 321 轮**　检验第 319 轮凸体单件系数是否最优，独立核对长度一致的实核强制性。

## 第 319 轮 · 阶段记录

[下游顶图与缺口的投影检验](notes/reassessment-149/projection-319.md) · [凸填充体的统一比例间隔](notes/reassessment-149/convex-319.md) · [非凸分段覆盖和轴向偏角](notes/reassessment-149/gaps-319.md)

在填充体凸时撤去源强及局部平衡质量假设。真同测对 k 倍直径趋于无穷时，任一件的壁源总量与填充体容量之比下极限至少二，非细长时趋于无穷。一般单件有体积下界时统一离一，细长极限下界 3/2。非凸体有可计算的投影及分段覆盖版本。未排除源强充足的同测对。

**第 320 轮**　全面重审八领域与十三候选，回到固定差室上的平面波相位、逐弦零迹和完整空间投影。

## 第 318 轮 · 阶段记录

[无总量上界的局部绝对间隔](notes/reassessment-149/local-318.md) · [显式常数和尺度反查](notes/reassessment-149/explicit-318.md)

只要填充体平衡测度在半径 r 球内不少于 mr 且 kr 有上界，即有显式的 c k²r³ 绝对差，可沿两倍球互不相交的球族相加。撤掉全局源强与另一份局部质量假设。体积下界不能单独强制这样的球，大球给反查。

**第 319 轮**　处理平衡质量在每个波长球都稀薄的剩余情形，优先检验声软零迹对入射低角频率的强制效应。第 320 轮前后按原计划全面重审，最迟第 320 轮。

## 第 317 轮 · 阶段记录

[远隔小球和细颈的真实极限](notes/reassessment-149/dilution-317.md)

固定波数一，含固定大球的光滑连通真件可在所有方向一致使容量与法导总量之比趋一。保留正的绝对差。以极细颈和远隔小球严格否定把第 315 轮单件比例间隔无条件推广到无界源强的设想。各件没有同测伙伴的构造。

**第 318 轮**　撤去全局源强上界，检验局部平衡荷量能否单独迫出绝对差，并对不同尺度求和。

## 第 316 轮 · 阶段记录

[三点定位的显式绝对间隔](notes/reassessment-149/quantitative-316.md)

两种测度在同一固定球内各有正质量和势上界时，真实壁源总量与填充体容量之间有显式绝对间隔。由此将第 315 轮常数显式化，数值很小。远端 Lean 全量 4258 项通过，新模块的三个声明只核查有限圆周方差和距离误差，未形式化解析论证。

**第 317 轮**　反查去掉 kS 上界后的单件比例结论。另查如何仅由一种局部质量保证绝对间隔。

## 第 315 轮 · 阶段记录

[三处观测与无直径限制的统一容量余量](notes/reassessment-149/separation-315.md)

有界 kS 的任意同测对，填充体容量与任一真壁源总量 S 的比值统一低于一，不需要直径、几何紧性或另一件源强控制。排除极限两种有限能量测度同步同相，给 kS 超过 π·2.02^(1/3) 的绝对正余量。仍允许有余量的匹配。

**第 316 轮**　尝试将统一间隔显式化，检验极端构造并研究随源强增大的极限。下次重审不迟于 320。

## 第 314 轮 · 阶段记录

[双观测相位方差与单件容量上界](notes/reassessment-149/phase-314.md)

对任意固定真件，以填充体平衡测度抽取两处外壁观测，利用同一纯波相位和法导模给严格、只依赖一方的容量余量。适合嵌套和横交，无小容量假设。每件每方向都有越过旧总量加体积阈值而仍可证明唯一的开频段。大源强仍可能通过必要条件。

**第 315 轮**　研究相位方差在源点对与观测点对两个方向的共同约束，及近饱和对完整壁形的限制。

## 第 313 轮 · 阶段记录

[双角核共同余量和单方容量 0.616](notes/reassessment-149/pair-313.md)

用同一个点对余量控制均匀角核和入射加权角核，能量只扣一次。远端 128 位 Arb 和整数区间覆盖分别通过 1050 及 20567 盒，任一件 k 倍容量至多 0.616 即唯一。超出此区间仍然未决。

**第 314 轮**　暂停小容量常数，研究填充外壁上入射相位如何在真壁源总量中留下必要的损失，优先只依赖单件的判据。

## 第 312 轮 · 阶段记录

[任意几何的单方容量 0.614](notes/reassessment-149/joint-312.md) · [径向损失控制均匀角算子](notes/reassessment-149/angular-312.md)

实际声软单平面波数据，若任一件的 k 倍牛顿容量至多 0.614，则排除所有不同实现。较第 127 轮扩大 0.004。用同一对壁源点的径向余量控制均匀角核，结合角密度和 2.02 体积界。远端 36065 个有理盒通过末步，保留两个未通过的更强阈值试算。未覆盖任意大容量。

**第 313 轮**　检验两个角核能否同时受实部和径向余量控制，随后转向完整外壁复相位。

## 第 311 轮 · 阶段记录

[非解析支撑面和强制横交开弧](notes/reassessment-149/ridge-311.md) · [严格凸横交壁的局部反模型](notes/reassessment-149/arc-311.md)

任意真件的等高数据支撑面恰为该方向非解析真支撑点的凸包。两件若处处无正径双首触，或 K 为一件凸包且自动 C¹,¹，另一件凸包严格包住 K，或有一整段双侧非解析公开横交弧和连续暴露角区间。局部真空反模型显示仅凭曲率和两张完整复零图不能穿过棱。它不满足全局入射。

**第 312 轮**　改用真实物理法导和填充外壁的平面波相位，联合检验方向核、绝对法导、能量和旧证书。

## 第 310 轮 · 阶段记录

[八领域和十三候选全面重审](notes/reassessment-149/strategy-310.md) · [一件真壁的任意有限多层复零图](notes/reassessment-149/caps-310.md)

对任意预给有限层数有一个固定的光滑连通真件，任意正波数和纯入射下，从数据支撑的实际暴露点可见同一开盘上的多层同向解析复零图。低频时可精确计根。只有最外层是本件首触。排除单凭局部解析多图判定突破的思路。转向一般支撑的横交弧与外壁全部相位，原题未决。

**第 311 轮**　无双图时，尝试撤掉支撑的严格凸性和光滑性，用局部真空反模型检验横交弧延拓。下次全面重审不迟于 320。

## 第 309 轮 · 阶段记录

[球远幅的前向复纬圈渐近](notes/reassessment-149/forward-309.md)

真球在任意固定 ka>0 时沿过心入射线的 kA(1+iT) 主项为 −(ka/2) exp((1+i)ka√T)。配合偏心线的全实轴解析性，排除所有球、所有平行入射线触发第 307 轮的有限变号判据。物理线转角判据仍可用。尚未排除一般双图。

**第 310 轮**　全面重审第 302–309 轮，研究一般凸支撑的端点例外及真实复零壁。

## 第 308 轮 · 阶段记录

[暴露点正径双图与赤道三重计数](notes/reassessment-149/fan-308.md) · [法锥、交集和严格凸支撑的分类](notes/reassessment-149/support-308.md)

任意固定同测对在每个暴露点要么给同一解析场的两张分离正径简单零图，要么整条赤道每线计重至少三。若处处无双图，凸支撑须满维、各暴露法锥至多二维且包含两闭体交集。若支撑严格凸且 C¹，只余严格嵌套且内件就是支撑内部、壁处处无解析开片。未排除实际双图及该余项。

**第 309 轮**　检验正径双图是否能在相同的真实远幅和无矛盾导数预算下出现，及几何图条件怎样与主目标合并。第 310 轮全面重审。

## 第 307 轮 · 阶段记录

[纯波首触的转角下界和单件法导扇形](notes/reassessment-149/turn-307.md)

沿入射平行线，实际内件总场去掉纯波相位后，导数转角计零至少为 Mπ−arg A(d)，M 为从无穷至该件首触的实现数。一条低转角线即排所有严格包围比较。两真件必须在开投影盘同一段上满足闭合代价。给出有限法导扇形充分条件和复纬圈投影计数。一般件尚缺必然的低转角或低变号线。

**第 308 轮**　查无对称真对在暴露点附近的端点例外及两张正径解析零图。

## 第 306 轮 · 阶段记录

[复纬圈的逆 Laplace 表示与实轴变号](notes/reassessment-149/borel-306.md)

以实轴符号取代 Hankel 半正性。任意定向线的强度 Borel 函数变号 N 次给至多 N+1 件，非负非零给唯一。球的过心横线任意频率只有有限变号，充分小 ka 时全正，证明条件可由真件触发。尚无一般件能取非负射线的结论。

**第 307 轮**　研究完整相位下必须同时实现的两个实投影，特别是如何把一次首触计数推进到整片方向的共同条件。

## 第 305 轮 · 阶段记录

[真实球在所有直线上否定正矩假设](notes/reassessment-149/ball-305.md) · [偏心线分歧点增长与任意加权双侧无界惯性](notes/reassessment-149/offset-305.md)

真实声软球给出严格反查，任何直线、任何非零实多项式变换后的强度矩 Hankel 块，正负惯性指数均无界。中心线由 Mie 高阶系数与 Legendre 生成函数，偏心线由非负强度在全线的积分直接证明，另给两叶增长证据。短证也适用于任意几何中散射场不恒零的无阻挡直线。否定把正矩变换当作全称途径，球仍由旧定理唯一。

**第 306 轮**　改用只到首触为止的单调性或完整相位。先用球检验逆距离系数变号与原点选择，若再次不能普适就转向整个方向开集的成对首触，不再堆叠 Hankel 条件。另查去缝估计对实际两件的可用性。下次重审不迟于 310。

## 第 304 轮 · 阶段记录

[任意直线上的强度矩与变号计数](notes/reassessment-149/moments-304.md) · [任意相邻两阶唯一性与去缝所需带宽](notes/reassessment-149/adjacent-304.md)

从任意直线远区强度构造 Hankel 矩阵，全正半定且首矩正即唯一。允许多项式变换和带变号线测度，给出件数上界。轴向平均任意两相邻 Legendre 阶即唯一，一般有限阶 L≥1 至多 2L−1 件。去缝逼近所需角带宽有下界。上述充分条件的普遍适用性须反查。

**第 305 轮**　用真实球的全部定向直线测试正矩方法是否有希望成为全称机制，若失败则改用更弱的变号或相位约束。

## 第 303 轮 · 阶段记录

[固定正宽双环带去缝逼近及局部增长的下界](notes/reassessment-149/slit-303.md)

固定两球及两层有厚度的环带，仅各删窄角缝和极帽，真空多极可保持整条二次方位平均和光学等式，同时任意精度逼近两球各自真实场。缝上任意固定小邻域的负阶范数至少按 exp(c|log δ|/δ) 放大，δ 为角缝半宽。故近乎整壁逼近仍非合格反例，且误差无法在有界能量下隐藏。

**第 304 轮**　从任意实射线上的强度矩与相邻次数的方位平均抽取一般唯一性条件，检验是否一定能在真实数据中找到。

## 第 302 轮 · 阶段记录

[二次方位平均、固定双壁任意有限阶插值及精确光学](notes/reassessment-149/quadratic-302.md)

构造严格嵌套固定壁、固定真空入射、两极各两个简单复零及精确光学等式。原点非轴多极可联合插值任意有限壁点及有限阶远幅读数，保持同一二次零方位分量。反驳仅由此类有限检查排除假匹配的设想。每个场仍被有限中心排除，无完整零壁。

**第 303 轮**　检验大开片和小缺口能否通过。独立加强相邻次数及连续轴平均的唯一性，保留射线方向之间的耦合。

## 第 301 轮 · 阶段记录

[暴露点外半球的强制首触与单轴平均唯一性](notes/reassessment-149/rays-301.md) · [八领域和十三候选重审](notes/reassessment-149/strategy-301.md)

任意固定真数据的凸散射支撑每个暴露点向闭外半球发出的射线，每件都须首触。沿任一条按总场复零点消失阶数求和即给实现数上界。单轴零阶平均为任意非零仿射函数或单个 Legendre 分量时唯一，其余方位谱不受限。未证一般数据必有计重至多一的强制射线。第 300 轮交接已归档。

**第 302 轮**　反查二次平均、光学定理及两端有限阶真壁射流，随后转向开方向集的完整复零迹。下次全面重审不迟于 310。

## 第 300 轮 · 阶段记录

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

## 前期交接与重审

[至第 300 轮的交接原件](STATE_THROUGH_300.md)已与 r300 逐字节核对。近期重审见[第 292 轮](notes/reassessment-149/strategy-292.md)，定频无对称横交例见[第 295 轮](notes/reassessment-149/split-295.md)。先读本页顶部最新任务，再按需打开依赖。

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

保留全部旧修改及未跟踪文件，包括 PROBLEM.md。与 r214 核对，该轮 974 个未跟踪文件除本交接和第 149 轮目录索引外逐字节相同，原题与 notes/history.md 的既有补丁不变。归档 STATE_THROUGH_148.md 与旧交接逐字节相同。[恢复规则](STATE_THROUGH_148.md#工作区保护)适用于 .git/research-checkpoints/，只能在另一个空副本恢复。STATE_THROUGH_186.md 与 r186 检查点中的交接原件逐字节相同。[STATE_THROUGH_197.md](STATE_THROUGH_197.md) 与 r197 交接按字节核对。STATE_THROUGH_234.md 与 r234 检查点中的交接原件逐字节相同。第 264 轮交接按字节归档。第 225–264 轮共 40 份归档摘要通过，r236 的 1035 个未跟踪文件只有本交接、重审索引、论文 README 与 main.tex 发生更新，原题及 notes/history.md 的旧补丁不变。第 225–282 轮 58 份归档校验通过，r266 已有的 1085 个未跟踪文件中只有本交接与新轮次索引更新。第 282 轮交接按字节归档。第 225–293 轮 69 份归档摘要通过，r283 已有的 1123 个未跟踪文件中只有本交接与重审索引更新。第 225–301 轮 77 个归档摘要通过，r295 原有 1151 个未跟踪文件只有本交接和重审索引更新。第 300 轮远端全量 Lean 构建 4257 项通过，新模块仅核对两个局部代数矛盾。保留 r149 起逐轮检查点，r329 为本阶段交接，请按 r 编号选最新已核验目录。未暂存、提交、推送或对外发布。
