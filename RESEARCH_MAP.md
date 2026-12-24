# 研究地图与新会话入口

2026-12-23 接管。Git 基线 bb24e2d1 只到第 1409 轮。按 [接管页前 40 行](CURRENT_STATE.md)、本页末尾和[恢复演练](notes/reassessment-149/recovery-1459.md)继续。未跟踪研究稿必须保留。

## 最少阅读顺序

1. 读 [AGENTS.md](AGENTS.md) 和 [原始命题](experiments/danus/single-wave-uniqueness/PROBLEM.md)。核对 Git 状态、交接页顶部和研究索引末尾。若发现更新，沿用最新有效记录。
2. 从 [尚缺的证明](OPEN_GAPS.md) 选一个问题，用 [关键结果](KEY_RESULTS.md) 查限制和依赖。全项目以 [1368 路线取舍](notes/reassessment-149/strategy-1368.md) 为主入口。固定对较早复审见 [1350](notes/reassessment-149/strategy-1350.md)，较早的总审见 [1270](notes/reassessment-149/strategy-1270.md)。无须载入聊天历史或通读逐轮文件。
3. 第 1251 轮中断时的恢复顺序为 [1252](notes/reassessment-149/limits-1252.md) 第三节、[1253](notes/reassessment-149/abel-1253.md) 第四至七节。按复核给出的适用范围使用，原稿未改。

## 唯一终点

对每个固定 \(k>0\)、实方向 \(d\in S^2\)，同一束 \(e^{ikd\cdot x}\)，三维均匀外域 Helmholtz 方程，总场在声软壁上为零，散射场满足 Sommerfeld 条件。两件均有界、连通、边界 \(C^\infty\)，各自外域连通。证明所有观测方向的复远场相等必推出同域，或给出一次实验下满足全部条件的两个不同实体。最终证明还需完整写出并可独立复核。

## 从一对假想同测体出发

由远场相同只直接得到无界公共外域 \(G\) 上等场。隐藏的有界公共流体内，须保留两份可能不同的解。不要预设反例能变形、能换频率或能逼近某个极限构型。

| 几何关系 | 核心检验 | 入口 |
|---|---|---|
| N，一件包含另一件 | 严格嵌套 \(I\Subset O\) 时，内件真实总场须在整张外壁为零。等价地，外件的真实复法导属于完整夹层本征空间的外壁法导像。接触另查 | [外壁](notes/audit-20261212/round-nine-closure.md) · [相切](notes/audit-20261212/high2.md) |
| X，互不包含 | 同一外场须在两个完整外域分别无源延拓、各自满足真壁零迹且没有界面源 | [弱拼接](notes/reassessment-149/weak-985.md) · [选面](notes/reassessment-149/return-1201.md) · [口袋](notes/reassessment-149/overlap-1235.md) |
| 同时作用于 N、X | 证明每件外域总场的非零集连通足以推出一般唯一性。单件出现有界非零分支，仍须从中实现第二个合法实体 | [分解](notes/reassessment-149/decomposition-1069.md) · [稳定性](notes/reassessment-149/branch-1178.md) · [反号](notes/reassessment-149/mirror-1180.md) |
| 构造反例 | 允许两件共同改变形状和共同数据。必须在有限合法几何上验证全部条件。使用等价判据须逐项核实逆向假设 | [双分量审计](notes/reassessment-149/restart-1068.md) · [两模检验](notes/reassessment-149/modes-1250.md) |

## 近期分支与证据

- 任意固定对读 [1254](notes/reassessment-149/vector-1254.md)，固定轴向单环体读 [1258](notes/reassessment-149/turn-1258.md)。两稿均不要求同测对属于一族。
- 收尖极限依次查 [1253 的式 (4)](notes/reassessment-149/abel-1253.md)、[1255 的前侧截断](notes/reassessment-149/solid-1255.md)、[1260 的任意回折封口](notes/reassessment-149/chamber-1260.md) 和 [1261 的超多项式谱距](notes/reassessment-149/tuning-1261.md)。这里才用外件紧收敛。
- 连通化先查 [1256 的局部假设和分支标签](notes/reassessment-149/bridge-1256.md)，再按 [斜穿](notes/reassessment-149/cone-1257.md) 或 [近正交](notes/reassessment-149/normal-1259.md) 分开。仍需排除全局其它零片。

## 资料与更新

- 旧档按需查 [前 148 轮](STATE_THROUGH_148.md)、[早期审计](notes/audit-20261212/README.md)，后续按轮号检索 [逐轮索引](notes/reassessment-149/README.md)。[论文目录](papers/coaxial/README.md) 与原题的验收分别记录。
- 新证书、参数扫描和重型 Lean 任务按 AGENTS.md 使用现有远端流程。核验范围以 [运行回执](experiments/devcloud/README.md) 与源码哈希为准。
- 逐轮更新交接页、索引和检查点。仅在假设、证据等级或缺口实质改变时更新地图、结果表和缺口表。保留未提交成果和旧稿。下一次交接区分文件已保存、论证已复核和整体定理已证明。

## 固定对、零集及稳定性

[1262](notes/reassessment-149/envelope-1262.md) 从指定集的增材极值回到 N 与 X，式 (7) 每侧逐室应用，允许隐藏公共流体中有两份场。

[1263 的内部逼近](notes/reassessment-149/area-1263.md) 和 [1264 的局部曲率界](notes/reassessment-149/log-1264.md) 给出壁面积消失时的稳定性界限。小容量检验针对全部连通子件。

[1265 中检](notes/reassessment-149/review-1265.md) 汇总压力矩和[后向响应跳变](notes/reassessment-149/back-1265.md)两种判据。触发后者的是真实连通件序列中的近共振，和前者取正的有界场序列分开。

[1127 的首接触](notes/reassessment-149/landing-1127.md) → [1266 排除三点以上](notes/reassessment-149/triple-1266.md) → [1267 双点曲率检验](notes/reassessment-149/double-1267.md)。输入为任意真外域公开复零片，属于固定 N、X 的必要条件，无需假设存在同测形变族。

[1268](notes/reassessment-149/degenerate-1268.md) 保留圆角参数处理各类退化，不假设退化极小点光滑移动。

[1269](notes/reassessment-149/ruling-1269.md) 与 [1270](notes/reassessment-149/hole-1270.md) 处理单触。与 [977](notes/reassessment-149/exchange-977.md) 的开片存在定理配合时区分原点、分量及测度。最新全局整理见 [1270 总审](notes/reassessment-149/strategy-1270.md)。

[1271 的角方程](notes/reassessment-149/angular-1271.md) → [1272 固定互逆二次型](notes/reassessment-149/quadrics-1272.md)。单触走 [1273 特征积分](notes/reassessment-149/cauchy-1273.md) → [1274 角复化](notes/reassessment-149/angle-1274.md) 或 [单侧版](notes/reassessment-149/oneside-1275.md) → [1275 真实恢复](notes/reassessment-149/fiber-1275.md)。[五轮复核](notes/reassessment-149/review-1275.md) 汇总适用条件。

[1276 相切](notes/reassessment-149/tangent-1276.md) → [1277 凸支撑公式](notes/reassessment-149/patch-1277.md) → [1278 奇性](notes/reassessment-149/critical-1278.md) 与 [1279 局部帽](notes/reassessment-149/twocaps-1279.md)。另一条独立路线从 [1253](notes/reassessment-149/abel-1253.md) 到 [1280 可达轴](notes/reassessment-149/poles-1280.md)。范围和交叉核对见 [1280 十轮复核](notes/reassessment-149/strategy-1280.md)。

[1285 审阅顺序](notes/reassessment-149/review-1285.md) 串起 [1280 轴迹](notes/reassessment-149/poles-1280.md)、[共上焦点](notes/reassessment-149/axial-1280.md) 和 [1281 双扁](notes/reassessment-149/oblate-1281.md)，覆盖全部同轴回转椭球极帽。横向实图见 [1282](notes/reassessment-149/positive-1282.md)，一般实图和二阶失效见 [1283](notes/reassessment-149/signal-1283.md)，移动轴开族见 [1284](notes/reassessment-149/moving-1284.md)、[1285](notes/reassessment-149/slope-1285.md)。

[1290 十轮复核](notes/reassessment-149/strategy-1290.md) 汇总 1281–1290。固定对先看 [1287](notes/reassessment-149/probe-1287.md) 与 [1288](notes/reassessment-149/seam-1288.md)。分离构造沿 [1006](notes/reassessment-149/screen-1006.md) → [1289 可达屏](notes/reassessment-149/screen-1289.md) → [1286 放大](notes/reassessment-149/collar-1286.md) → [1290 小容量外领与两根](notes/reassessment-149/cluster-1290.md)。

[1295 复核](notes/reassessment-149/review-1295.md) 区分真实出射极点、切口谱与滚入补区谱。[1291 插值](notes/reassessment-149/poles-1291.md) → [1292 压力矩阵](notes/reassessment-149/pressure-1292.md) 与 [1293 联合模态](notes/reassessment-149/modes-1293.md) → [1294 定量净空](notes/reassessment-149/clearance-1294.md)。直接的真实两相路线见 [1295](notes/reassessment-149/volume-1295.md)。

- 1296–1300 [复核与分流](notes/reassessment-149/review-1300.md)。口袋看 [实相二次型](notes/reassessment-149/factors-1299.md)，固定对看 [两相乘积](notes/reassessment-149/product-1297.md) 与 [无指定球层的通量](notes/reassessment-149/flux-1300.md)，连接极限看 [局部薄处](notes/reassessment-149/thin-1298.md)。

- [1301–1305 复核](notes/reassessment-149/review-1305.md)。无凸性条件的压力方向与截面预算见 [1301](notes/reassessment-149/pressure-1301.md)、[1303](notes/reassessment-149/slices-1303.md)。构造镜像 X 看 [1304 §五](notes/reassessment-149/mirror-1304.md)。从一个实际实相等价检验一般固定对看 [1305](notes/reassessment-149/real-1305.md) 及 [自由荷反查](notes/reassessment-149/sharp-1305.md)。

## 第 1310 轮更新

从 [1305 五轮复核](notes/reassessment-149/review-1305.md) 和 [1310 十轮判断](notes/reassessment-149/review-1310.md) 接续。相交固定对优先查 [跨 G 涡线](notes/reassessment-149/crossing-1306.md) 与 [镜面首阶](notes/reassessment-149/bridge-1306.md)。任意固定对的几何排除见 [球外体积](notes/reassessment-149/outside-1307.md) 和 [半径比 6](notes/reassessment-149/six-1310.md)。只在出现放大或核查统一最远点界时，再进入 [增长 Robin 窗](notes/reassessment-149/robin-1308.md)、[严格上侧](notes/reassessment-149/window-1309.md)、[两符号同时放大](notes/reassessment-149/turn-1310.md)。

## 第 1315 轮更新

[五轮复核](notes/reassessment-149/review-1315.md)。固定 N、X 先看 [真实角矩与两相质量](notes/reassessment-149/delay-1315.md)，来源为 [Pauli 次解](notes/reassessment-149/pauli-1312.md)。首根近临界看 [1315 首隙](notes/reassessment-149/gap-1315.md)。固定交圈看 [1311 行迹](notes/reassessment-149/ends-1311.md)。共同控制件连接看 [剩余重叠](notes/reassessment-149/control-1311.md) 和 [镜面口袋](notes/reassessment-149/mirror-1314.md)。

- [1316 角弧](notes/reassessment-149/sector-1316.md) 至 [1317 间隙](notes/reassessment-149/critical-1317.md) 处理首根和相位能量。临界列去曲率条件须保留 [四相估计](notes/reassessment-149/holder-1317.md) 的积分版本。

## 第 1320 轮更新

[复核与转向](notes/reassessment-149/review-1320.md)。近首根分支由 [无面积的有限方向](notes/reassessment-149/density-1318.md) 进入 [无限阶消失](notes/reassessment-149/flat-1319.md)，再选 [外露图](notes/reassessment-149/graph-1320.md) 或 [二阶核的分摊](notes/reassessment-149/packing-1320.md) 和 [截断](notes/reassessment-149/endpoint-1320.md)。

- [1321 维数限制](notes/reassessment-149/dimension-1321.md) 由 1320 的局部估计出发，只对带差分的核换序，得到新的几何必要条件。

- 固定壳看 [589](notes/reassessment-149/inertia-589.md)。零净距及长位移看 [1322](notes/reassessment-149/displace-1322.md)，其中第三节给出不能漏掉交棱项的条件。

- [1321 三维球帽计算和混合集下界](notes/reassessment-149/physical-1321.md) 接在分布证明之后，只改善无口袋分支。

- 轴向实心环先看 [1323 两图增长](notes/reassessment-149/confocal-1323.md) 及 [1123 分歧阶](notes/reassessment-149/twice-1123.md)。退化列看 [1323 对称间隙](notes/reassessment-149/connect-1323.md)。实模平面的刚体位移检验看 [1323 两种运动](notes/reassessment-149/motions-1323.md)。

- [1324 外圆](notes/reassessment-149/circle-1324.md) 的两种末端估计及 [Laurent 置换](notes/reassessment-149/laurent-1324.md) 均按给定几何取 c 界。有限轴距可用 [一元轴值与 Abel 接力](notes/reassessment-149/mirror-1324.md) 检查复零图路径。

- [1325 右半平面乘积](notes/reassessment-149/right-1325.md) 处理给定轴距和相交真件。[1325 共同右焦点的换页](notes/reassessment-149/parallel-1325.md) 给出大反支上可用的统一能量及平均剖面。

- **[1326 独立文稿](papers/elliptic-rings/axial-uniqueness.md)** 汇合同轴椭圆截面实心环的轴向证明。仅需该文稿即可阅读限定定理。分稿 [通量](notes/reassessment-149/flux-1326.md)、[共同列](notes/reassessment-149/column-1326.md)、[旋转楔](notes/reassessment-149/wedge-1326.md)、[选角](notes/reassessment-149/angle-1326.md) 与 [近六轮逆审](notes/reassessment-149/review-1326.md)。

## 1327　原始测量和附加测量

[一般几何识别](notes/reassessment-149/cosine-1327.md) 经法向、力矩和高度的联合测度，局部角插值、脐点刚性到全局。[可达环带](notes/reassessment-149/general-1327.md) 仅需局部旋转片。[连通近似](notes/reassessment-149/body-1327.md) 使用同一张法图上异号的相位二阶项。[双壁高频下界](notes/reassessment-149/rigid-1327.md) 用净距、最大距离和压力差荷。

## 1328　局部稳定性、位移和复壁

[解析误差阶及严格凸下界](notes/reassessment-149/stability-1328.md) · [任意光滑紧族的局部锁定](notes/reassessment-149/lock-1328.md) · [严格嵌套、法线像与一个伸缩标量](notes/reassessment-149/offset-1328.md) · [局部波动延拓和两个非旋转例子](notes/reassessment-149/wave-1328.md)。

## 1329　先问有无可达相碰

[局部图与闭截线](notes/reassessment-149/reflect-1329.md) 使用 1328 的波动能量。实主部换坐标另见 [球反演](notes/reassessment-149/inversion-1329.md)。失去镜面时查 [小复扰动](notes/reassessment-149/perturb-1329.md) 和 [全频统一的几何条件](notes/reassessment-149/uniform-1329.md)。仅外件可用时查 [双侧接触及严格圆盘命中](notes/reassessment-149/cone-1329.md)。

## 1330　解析近接的多重根

先读 [目标复查与七阶界](notes/reassessment-149/review-1330.md)，再按需看 [复根簇插值](notes/reassessment-149/cluster-1330.md)、[等温投影和放大模型](notes/reassessment-149/null-1330.md)、[低次投影](notes/reassessment-149/quartic-1330.md)。

## 1331　两条不同的限制

[固定光滑体](notes/reassessment-149/closing-1331.md) 从一处取等点和两条零芽接入，反向积分消灭连续取等。[解析近接](notes/reassessment-149/newton-1331.md) 用无穷端首个配平多项式、常角同余及二次放大。前者不要求近接序列，后者不要求波数有界。

## 1332　单点取等和几何读数

[条带延拓](notes/reassessment-149/hyperbolic-1332.md) 可直接使用第五节的局部版本，只须一个足够小的完整横截面。对照[局部反模型](notes/reassessment-149/strip-1332.md)。[伸缩识别](notes/reassessment-149/dilation-1332.md) 把 1327 的转动全部去掉，关键为截距矩的统一代数关系和零曲率开片的母线延续。

## 1333　有限方向上的分离

[分组证明](notes/reassessment-149/finite-1333.md) 用实圆位置给出局部积分的全纯锥，把迹的可穿性沿每个投影组分开，再用特征初值处理单独方向。

## 1334　不需要共同虚侧

[分离](notes/reassessment-149/split-1334.md) 从各自的复移位获得实面迹的统一解析半径，再传到任意固定长宽比的盒。第 1333 轮的相反法向例外已消去。

## 1335　支撑和真实先验

[可数接点](notes/reassessment-149/orbit-1335.md) 用任意指数率的首一多项式小量分开投影后的相对开闭子集，[法向补证](notes/reassessment-149/tilts-1335.md) 在粗组的实中心上估计误差函数。稳定性两条线分别看 [实外壁下的解析图](notes/reassessment-149/collar-1335.md) 和 [振荡真壁下的不连续量](notes/reassessment-149/rough-1335.md)。

[1331–1335 逆查](notes/reassessment-149/review-1335.md) 含一组通过指定轨道位置检验的严格嵌套光滑几何。未把外件的几何壁片当作内件总场的已知零片。

## 第 1336 轮

固定件从[压力势](notes/reassessment-149/potential-1336.md)进入，再看[零面与实体同调](notes/reassessment-149/homology-1336.md)和[三维公因子](notes/reassessment-149/divisor-1336.md)。上一轮指定环体已由[顶端实壁](notes/reassessment-149/crown-1336.md)排除。互不包含时，[公开交圈](notes/reassessment-149/transport-1336.md)给多射线的有向涡数及相位导数 \(L^{4/3}\) 判据。连接构造中，[固定柱与首半波](notes/reassessment-149/column-1336.md)对柱上压荷不集中且中心场增长受控的一类双零壁推出中心锥内径向读数为零。

## 第 1337 轮

[任意光滑壁](notes/reassessment-149/smooth-1337.md)用相对路径计数代替有限剖分，[公因子](notes/reassessment-149/factors-1337.md)处理分裂、交面和取等。固定一件可先查[几何表](notes/reassessment-149/certificate-1337.md)，扰动家族再看[横段和公开极限](notes/reassessment-149/persistence-1337.md)。区分[第八轮原有签名判定](notes/audit-20261212/round-eight-smooth.md)和[变拓扑加权频率界](notes/reassessment-149/frequency-1337.md)。构造线的[弯柱](notes/reassessment-149/bent-1337.md)放宽了固定直柱及柱内真荷条件，仍需割线分离和能量控制。

## 第 1338 轮

固定两壁先查 [旋转直线场](notes/reassessment-149/twist-1338.md)及[无凸层例](notes/reassessment-149/spiral-1338.md)。有可内延拓到的亚波长截面时用[正测度和割线](notes/reassessment-149/inside-1338.md)，有真实夹层模长和低谱界时用[周期与相位类](notes/reassessment-149/vortex-1338.md)。球中短孔连通构造见[多腔实际频率](notes/reassessment-149/build-1338.md)，区分极限点迹、精确中心、实际正孔径与固定频率。

## 第 1339 轮

同模的两实列已有 [1299](notes/reassessment-149/factors-1299.md)。本轮[任意列](notes/reassessment-149/squares-1339.md)及[正核](notes/reassessment-149/kernel-1339.md)处理更高秩，含强度稳定和固定室检验。无远区可看[局部真壁](notes/reassessment-149/phase-1339.md)。[任意谱截面](notes/reassessment-149/section-1339.md)允许内件穿过截面。[单点迹](notes/reassessment-149/tune-1339.md)使用轴向复延拓与纤维逆幂和消去 1338 单孔特例的坏频窗。[通量交叉核对](notes/reassessment-149/check-1339.md)澄清 1300 与 1338 的重合及内壁严格角度差别。

## 第 1340 轮

[复核和分界](notes/reassessment-149/review-1340.md)串联 1331–1340。严格嵌套不限谱重数可查[旋量](notes/reassessment-149/spin-1340.md)和[斜率](notes/reassessment-149/slope-1340.md)，指定两实相平面可查[方向检验](notes/reassessment-149/double-1340.md)。互不包含优先查[四维提升与异场袋](notes/reassessment-149/hidden-1340.md)。多孔构造先查[对径双点](notes/reassessment-149/pair-1340.md)的共相与独立两相分支。

## 第 1341 轮

[任意阶输入与远幅](notes/reassessment-149/spinor-1341.md) → [逐矩传递](notes/reassessment-149/transfer-1341.md) → [一阶权极限及例](notes/reassessment-149/ratio-1341.md)。[交叠谱](notes/reassessment-149/extend-1341.md)将 1340 四维球面法改为带右端项的静态提升，扣除的限制只在第一侧取球均值。[两相](notes/reassessment-149/phases-1341.md)第六节用无穷远两种尺度去除振幅界。

## 第 1342 轮

[沿弦](notes/reassessment-149/optics-1342.md) → [全壁双焦点](notes/reassessment-149/caustic-1342.md) → [六参数分类](notes/reassessment-149/kerr-1342.md)。若内壁射线可能回入，先查[两种自动首达](notes/reassessment-149/hemisphere-1342.md)。这组结果检验 1340–1341 压力通量的适用范围。互不包含可用[共同取点与谱质量](notes/reassessment-149/pocket-1342.md)，无需提前判定各口袋等场。对径双点迹在[低频](notes/reassessment-149/wall-1342.md)经波长、室外径两次缩放和三次差商排空有限表。

## 第 1343 轮

[折返压力真反号](notes/reassessment-149/return-1343.md) → [应力变形](notes/reassessment-149/deform-1343.md)与[紧支构造](notes/reassessment-149/rank-1343.md)、[拓扑障碍](notes/reassessment-149/shape-1343.md)。高频邻域走[多权](notes/reassessment-149/weights-1343.md)与[1029](notes/reassessment-149/all-1029.md)。固定对看[真实曲率检验](notes/reassessment-149/actual-1343.md)和[共同包络分室](notes/reassessment-149/envelope-1343.md)。连通极限看[对径帽点偶配](notes/reassessment-149/axis-1343.md)。

## 第 1344 轮

[紧族归约与三项权](notes/reassessment-149/family-1344.md)把 [1030](notes/reassessment-149/family-1030.md) 的输入换成小指数场界及全部相似像逐对唯一性。第一项由 [1343](notes/reassessment-149/weights-1343.md) 在凸子午盘验证，第二项对椭圆由 [673](notes/reassessment-149/mixed-673.md) 和[轴向稿](papers/elliptic-rings/axial-uniqueness.md)取得。

## 第 1345 轮

给定两件先看[三域必要式](notes/reassessment-149/joint-1345.md)，有内腔可查[截口频矩](notes/reassessment-149/chamber-1345.md)，有公共口袋可查[内缩边圈](notes/reassessment-149/branch-1345.md)。对连通多腔调谐，先判[偏轴有限阶响应](notes/reassessment-149/connect-1345.md)，不可直接删去总质量趋零的口。

## 第 1346 轮

[多点分布的角奇点](notes/reassessment-149/separate-1346.md) 和[真件两侧背景](notes/reassessment-149/isolate-1346.md) 合用，把至少三口的坏列压到两非对径强口的情形，可能有更多强口。再查[口轴与入射](notes/reassessment-149/strong-1346.md)。

## 第 1347 轮

固定对高频先看[凸包内的位置](notes/reassessment-149/flight-1347.md)，再查[共同相点及三域应力](notes/reassessment-149/rays-1347.md)和[横截镜反](notes/reassessment-149/switch-1347.md)。对共同正常弦先用[解析压力模型](notes/reassessment-149/load-1347.md)反查，下一步区分两件的横向传播。

## 第 1348 轮

对同时满足两件反射的公共相点，先算[返回矩阵](notes/reassessment-149/lens-1348.md)，再用[截面通量](notes/reassessment-149/map-1348.md)、[两尺度原子](notes/reassessment-149/project-1348.md)和[衰减](notes/reassessment-149/mass-1348.md)。重点查有无共同射影概率及横向分布是否必须集中。

## 第 1349 轮

高频固定对先作[应力定位与换件](notes/reassessment-149/paths-1349.md)，再按截面原子或[连续分布](notes/reassessment-149/bundle-1349.md)选射影检验。紧正频带的真实窄口按[长颈](notes/reassessment-149/fixed-1349.md)和[短孔](notes/reassessment-149/finite-1349.md)分开。短孔以实际主矩阵的实失谐参数计维。

## 第 1350 轮

先读[逆审](notes/reassessment-149/strategy-1350.md)。对任意对手只控制已知件，路径是 [局部传播](notes/reassessment-149/collar-1350.md) → [横向高度及迎波公开](notes/reassessment-149/front-1350.md) → 非解析排除或[解析延拓](notes/reassessment-149/inward-1350.md)及[双侧变换](notes/reassessment-149/reflect-1350.md)。有合格极限内件时另可用[单侧能量](notes/reassessment-149/one-1350.md)。多口反例检验参照[真实形导的有限秩分解](notes/reassessment-149/sphere-1350.md)。

## 第 1351 轮　从点核到真实几何

[共相](notes/reassessment-149/original-1351.md)在一般固定半径追踪点项碰撞。[非对径](notes/reassessment-149/axes-1351.md)用非整数幂和迫使零曲线进入大虚角区，在随半径延拓的复图上以第二轴的方程识别入射。两稿都用面积估计控制无穷纤维截断。[直桥](notes/reassessment-149/join-1351.md)在一段圆柱上使用真场的轴向复延拓。[固定单频检验](notes/reassessment-149/exact-1351.md)使用两次子午波方程。

## 第 1352 轮　径向参数与大角的联合延拓

[换支](notes/reassessment-149/type-1352.md)通过搬动线源轮廓给对数半径全平面的统一指数率。[移位](notes/reassessment-149/shift-1352.md)和[反演](notes/reassessment-149/laplace-1352.md)使[主稿](notes/reassessment-149/split-1352.md)可从复图上的联合抵消恢复逐轴增长率。[赤道稿](notes/reassessment-149/equator-1352.md)用频率高阶导数和径向多项式最高项消去轴向投影的重合。

## 第 1353 轮　沿轴入射

[点项分相](notes/reassessment-149/grow-1353.md)及[球模矩法](notes/reassessment-149/small-1353.md)给半阶整函数在复角的增长。[沿独立轴](notes/reassessment-149/axis-1353.md)用半阶纤维计数迫使另一个方向留下径向解。[沿共相轴](notes/reassessment-149/third-1353.md)把入射与球散射并入该轴方程，扣除径向极限后首项要求整数满足 4m²=9。

## 第 1354 轮　传播、几何和局部截面

[沿路稿](notes/reassessment-149/chain-1354.md)以连续变半径三球估计处理高代价路径。[分散位置](notes/reassessment-149/fraction-1354.md)通过碰壁球的频率单调和截面凸性累加，[逐室](notes/reassessment-149/local-1354.md)从已知小环内单独归一化。[斜锥](notes/reassessment-149/cone-1354.md)用大小两圈及容量测试，[共形因子](notes/reassessment-149/conformal-1354.md)对调和势作零迹校正以吸收小孔误差。

## 第 1355 轮

[1351–1355 逆查](notes/reassessment-149/review-1355.md)按固定对、连通构造及退化模型分流。整壁临界列先查[一束大圆](notes/reassessment-149/drift-1355.md)，局部保持重根见[固定外件](notes/reassessment-149/shell-1355.md)，互不包含的隐藏关系见[逐室与闭路](notes/reassessment-149/cross-1355.md)，无分离屏的平面提升见[外环场界](notes/reassessment-149/body-1355.md)。

## 第 1356 轮

[一维大圆分类](notes/reassessment-149/pencil-1356.md)分有限张与唯一轴，连到两项不同检验。真实两列看[方向限制](notes/reassessment-149/optical-1356.md)及[横截面矩](notes/reassessment-149/wall-1356.md)。全临界空间先查[平移应力](notes/reassessment-149/stress-1356.md)、[缺一维的二倍频](notes/reassessment-149/ray-1356.md)，三列全球独立却有缺两维平面覆盖全部方向时，用[两支解调与第二项](notes/reassessment-149/three-1356.md)。

## 第 1357 轮

[纯模卷积](notes/reassessment-149/harmonic-1357.md)接 [1356](notes/reassessment-149/three-1356.md) 的两行消元，余下情形由[暗列实平方](notes/reassessment-149/dark-1357.md)的轴向或斜向零点排除。[误差](notes/reassessment-149/error-1357.md)用 180 的有限阶比较和 951 的共同乘子，[联合微分](notes/reassessment-149/joint-1357.md)用带源二次式因子分解，给三维实空间的全矩阵局部下界。

## 第 1358 轮

[低模检验](notes/reassessment-149/cube-1358.md)接 1337 内点证书和[实相三择](notes/reassessment-149/nodal-1358.md)。[二次通量](notes/reassessment-149/quadric-1358.md)由 1300 双源微分得椭球守恒和凸外法线耗散。[径向递推](notes/reassessment-149/legendre-1358.md)由 650、777 得 Legendre 系数，配合[反查例](notes/reassessment-149/dent-1358.md)检验覆盖面。[方向和基本链](notes/reassessment-149/time-1358.md)与第 409、453、507 轮衔接。[有孔双壳](notes/reassessment-149/rejoin-1358.md)在第 1202 轮共同实压独立与第 1179 轮实形导的基础上只改变隐藏共壁。

## 第 1359 轮

* 互不包含及近似构造从 [1358 有限隐壁调节](notes/reassessment-149/rejoin-1358.md) 分两路。原交圈先查 [周期方程](notes/reassessment-149/seam-1359.md)。更改交圈后按 [压力极限与薄层放大](notes/reassessment-149/band-1359.md) → [长孔传递及归一室模紧性](notes/reassessment-149/passage-1359.md) 查通道和内腔。两路均不以有限远幅匹配代替全角同测。
* 固定对另查 [切开差室的正测度及商维数](notes/reassessment-149/pocket-1359.md) 和 [严格嵌套的曲率配对](notes/reassessment-149/flux-1359.md)。

## 第 1360 轮

[逆向审查](notes/reassessment-149/review-1360.md)汇总第 1351–1360 轮及下阶段的局部反例。固定几何先查[公开与隐藏传递](notes/reassessment-149/phase-1360.md)、[无对数厚度](notes/reassessment-149/flat-1360.md)、[跨壁权差](notes/reassessment-149/normal-1360.md)。双壳先查[复弧增长](notes/reassessment-149/trace-1360.md)，缺该弧则查[变号](notes/reassessment-149/both-1360.md)与[孔口位置](notes/reassessment-149/mouth-1360.md)。

## 第 1361 轮

从[压力首项](notes/reassessment-149/contact-1361.md)区分随列归一的微观凸零壁和先过极限的宏观切锥，证明工具见[可见凸壁](notes/reassessment-149/visible-1361.md)、[多项式](notes/reassessment-149/polynomial-1361.md)。对固定几何，先看[转动应力及截断](notes/reassessment-149/shear-1361.md)与[平移](notes/reassessment-149/stress-1361.md)。具对称轨道或完整装配秩信息的检查[二次乘积](notes/reassessment-149/rank-1361.md)。

## 第 1362 轮

固定对从[截断](notes/reassessment-149/cut-1362.md)读起，核对[新增耗散](notes/reassessment-149/stretch-1362.md)及[旧法的反例](notes/reassessment-149/global-1362.md)。两尺度首项以后查[下一阶](notes/reassessment-149/layer-1362.md)、[曲率计算](notes/reassessment-149/curvature-1362.md)。多口几何查[正传递数](notes/reassessment-149/network-1362.md)，互不包含对查[最小装配与重根](notes/reassessment-149/minimal-1362.md)。

## 第 1363 轮

固定对先看[前段排除](notes/reassessment-149/front-1363.md)，核心是[同一体项](notes/reassessment-149/budget-1363.md)。任意参考体的局部零壁片查[角窗式 (3)](notes/reassessment-149/window-1363.md)，非星形时查[仿射横向乘子](notes/reassessment-149/source-1363.md)。互不包含查[两侧压力比较](notes/reassessment-149/cross-1363.md)，未在口袋内作等场假设。多口符号失效时先检验[直管模与外半球](notes/reassessment-149/modes-1363.md)的几何条件。

## 第 1364 轮

一般固定单件的同测范围先读[五次方界](notes/reassessment-149/tube-1364.md)，只用[三次方稿](notes/reassessment-149/reach-1364.md)的线性半径界、[角窗](notes/reassessment-149/window-1363.md)及真实球面范数。多层壁上比较[复相位](notes/reassessment-149/rays-1364.md)、[模长重数](notes/reassessment-149/product-1364.md)和[折返符号](notes/reassessment-149/turn-1364.md)。大角窗导致[谱窗](notes/reassessment-149/stress-1364.md)，非嵌套比较[真实入流终点](notes/reassessment-149/cross-1364.md)，连通构造查[弯管网](notes/reassessment-149/bend-1364.md)。

## 第 1365 轮

先读[五轮复核](notes/reassessment-149/review-1365.md)。固定对优先看[辅助 Robin 过根](notes/reassessment-149/stress-1365.md)和[穿壁后的入流](notes/reassessment-149/flow-1365.md)。查真实公开片的球源代价和高频限制用[复椭圆](notes/reassessment-149/oval-1365.md)。实方法中的独立工具是[同一高度所有横向位置的多项式导数比较](notes/reassessment-149/select-1365.md)与[薄部质量下界](notes/reassessment-149/forward-1365.md)。

## 第 1366 轮　固定对的谱比较

以 [1365 粘合](notes/reassessment-149/stress-1365.md) 定几何。[1366 体积耗散](notes/reassessment-149/loss-1366.md) 固定球外波数，给双层计数、非正规矩阵耗散求和和单个 k 的投影界。[1366 真极点](notes/reassessment-149/live-1366.md) 把球外也改到同一能量，以半盘估计替代 1291 的固定阶插值，给出真实主部空间的交角要求。两类参数勿混同。[单件唯一近根](notes/reassessment-149/double-1366.md) 的第六、七节分别处理两者。

[多列流线](notes/reassessment-149/flow-1366.md) 对同一场共用矩阵归一化，保留压力相位模 π 的距离。平衡方向下式 (7) 自动满足，改看式 (8) 或仅用壁压的 (9)。[严格余量](notes/reassessment-149/strict-1366.md) 经真实远端排除等号，式 (6) 另有按壁压测试的计算界。反例路线见[双壳衰减轮廓](notes/reassessment-149/join-1366.md)。

## 第 1367 轮　压力、双峰、构造

[两端连线](notes/reassessment-149/rays-1367.md) 在同一复球上逐角选择出射或入射表示，比较隐藏压力与公共场。接[真实宽度](notes/reassessment-149/scale-1367.md) 时先看 (1)，再看 (4)、(9)、(10)。弱实相分支用实频真场控制向上移动，另一分支仍需 1366 的两维要求。以[共用腔构造](notes/reassessment-149/model-1367.md) 反查任何试图从近极点态的交角推出一致几何间距的论证。

[壁压测试](notes/reassessment-149/flow-1367.md) 给 X 的交棱对数项，N 在全部参数不可见时要求低频重根。允许完整压力校正后所有室可取至多 13 个输出频率，不限制所需输入频率数。[多截面极限](notes/reassessment-149/join-1367.md) 先处理临界卷积，再由[可达性稳定](notes/reassessment-149/cycle-1367.md) 去掉共同盘假设并限制两色盘数。

## 第 1368 轮　下一阶段的主入口

按[全题逆审与取舍表](notes/reassessment-149/strategy-1368.md)判断新方向。一般对先看[两内球](notes/reassessment-149/two-1368.md)第三节口袋闭合及第四节谱窗。精确反例先看[有限紧性](notes/reassessment-149/compact-1368.md)、[直接认证](notes/reassessment-149/direct-1368.md)。[双孔反查](notes/reassessment-149/model-1368.md)限制逼近转真解，[稀疏接头](notes/reassessment-149/join-1368.md)限制大圆连接。保持原题与全部验收条件。

## 第 1369 轮　按全局数据筛选

在[1368 重审](notes/reassessment-149/strategy-1368.md)基础上，固定对先读[单件压力](notes/reassessment-149/access-1369.md)和[第三根窗口](notes/reassessment-149/separate-1369.md)。例外严格嵌套按整相节域数分流到[实源](notes/reassessment-149/source-1369.md)或[集中](notes/reassessment-149/cells-1369.md)。有限双环先查[几何排除](notes/reassessment-149/monodromy-1369.md)及[新符号](notes/reassessment-149/fold-1369.md)，三次远端原始版本和收据由[计算反查](notes/reassessment-149/finite-1369.md)链接。

## 第 1370 轮　按所需极限选检验

只要求指定壁远幅时用[整领谱 §八](notes/reassessment-149/trace-1370.md)，要求整个材料上的场极限时用[全壁谱](notes/reassessment-149/hard-1370.md)，核查多束共同极限时用[全角加载](notes/reassessment-149/loading-1370.md)。固定对优先查[第三根两节域的代价](notes/reassessment-149/rate-1370.md)或[轴端投影](notes/reassessment-149/axis-1370.md)，勿把附加假设跨分支套用。

## 第 1371 轮　先辨明材料与固定件的包含方向

候选核心几乎被包含时用[固定核心](notes/reassessment-149/core-1371.md)，候选体反过来包住材料时用[单谱](notes/reassessment-149/saturate-1371.md)。重用旧构造前查[淘汰条件](notes/reassessment-149/recovery-1371.md)。研究第三根临界实验时先查[实源等价](notes/reassessment-149/exception-1371.md)，把逼近层面的可行性与精确同测分开。圆外截面对称与非对称情况分别见[亚纯端](notes/reassessment-149/circular-1371.md)、[割线](notes/reassessment-149/cuts-1371.md)。

## 第 1372 轮　由同一次实验反查

先查[固定对及所有实现](notes/reassessment-149/chain-1372.md)，再按第二根的[刚体与零面](notes/reassessment-149/sheet-1372.md)和第三根的[弱远幅与反模型](notes/reassessment-149/limit-1372.md)分开。几何紧性另见[双环简单零](notes/reassessment-149/construction-1372.md)。单靠高谱双根和光滑远幅收敛的方案淘汰。

## 第 1373 轮　先判逼近是否已经饱和

入口用[全频率闭包](notes/reassessment-149/classification-1373.md)。第三根的[三域构造](notes/reassessment-149/leaf-1373.md)与[真实压力估计](notes/reassessment-149/stability-1373.md)分开审查。两个反模型分别检查[真实第二相](notes/reassessment-149/hidden-1373.md)和[无共同外球](notes/reassessment-149/jets-1373.md)。严格高谱区转向几何不退化或孤立真件的精确限制。

## 第 1374 轮　几何紧性检查

有新序列先查[压力模](notes/reassessment-149/pressure-1374.md)和局部体积，再查[有限负指标或积分](notes/reassessment-149/index-1374.md)及[材料绕行](notes/reassessment-149/neck-1374.md)中是否有一项成立。判据为精确反例的充分路径，无全体非退化保证。

## 第 1375 轮　固定件与逼近的分界

先读[判题条件及路线取舍](notes/reassessment-149/decision-1375.md)。若正向论证只用下游半空间，先过[窄锥反例](notes/reassessment-149/upstream-1375.md)。若靠通用刚体拼接改变连通性，先过[移植刚性](notes/reassessment-149/transplant-1375.md)。逼近侧对照[材料侧反演](notes/reassessment-149/inversion-1375.md)和[真压力随体积的必要振荡](notes/reassessment-149/thin-1375.md)。

## 第 1376 轮　固定对及闭合性反查

[路线取舍](notes/reassessment-149/decision-1376.md)分开检查固定入射和固定交点两种极限。保留完整纯束装配、同一外场中的两张合法壁及一般口袋双侧接续。暂停单项高阶代数、有限读数与单模角谱精度。八份推导从[接管页](CURRENT_STATE.md)进入。

## 第 1377 轮　近同测与精确反例分开检验

先看[重审与淘汰](notes/reassessment-149/decision-1377.md)。固定外件的多实验检验用[谱窗](notes/reassessment-149/packing-1377.md)和[封壁](notes/reassessment-149/seal-1377.md)，有可指定的核心时用[第二根](notes/reassessment-149/rank-1377.md)。横交看[带权低谱和闭圈](notes/reassessment-149/public-1377.md)。任何保留已有斜屏数据的连通构造先对照[不可删去性](notes/reassessment-149/physical-1377.md)。

### 第 1378 轮　按待判对象选入口

[反向审查及取舍](notes/reassessment-149/decision-1378.md)。任意单件及真实包围面先查[通量](notes/reassessment-149/phasegate-1378.md)与[正负域](notes/reassessment-149/revflux-1378.md)，逼近列查[无权相位](notes/reassessment-149/root-1378.md)和[旋度读数](notes/reassessment-149/residue-1378.md)。固定同轴双环查[双端延拓](notes/reassessment-149/joint-1378.md)。互不包含查[整轨返回](notes/reassessment-149/top-1378.md)。放宽入射的匹配方案先过[斜带反模型](notes/reassessment-149/full-1378.md)与[奇权反查](notes/reassessment-149/revfull-1378.md)。

### 第 1379 轮　有限测试与无限维距离

[审查表](notes/reassessment-149/decision-1379.md)区分[固定单件可调范围](notes/reassessment-149/cone-1379.md)、[假设有真根时的形变方向](notes/reassessment-149/thin-1379.md)、[无须真根的实际读数反查](notes/reassessment-149/physical-1379.md)及[旋度总量消失的代价](notes/reassessment-149/drop-1379.md)。对应的[有向弱极限](notes/reassessment-149/weak-1379.md)和[严格有限平衡](notes/reassessment-149/exact-1379.md)依赖不同的方向空间条件。

### 第 1380 轮

先看[判定条件与路线淘汰](notes/reassessment-149/decision-1380.md)。从逐项逼近升格看[合法内靶](notes/reassessment-149/close-1380.md)，反查已知微球列看[固定外球](notes/reassessment-149/ball-1380.md)。[定向公开片](notes/reassessment-149/cross-1380.md)给单侧 X 的全壁追踪和完整辐射检验。[校准计数](notes/reassessment-149/global-1380.md)限制固定对的反复匹配。[长管](notes/reassessment-149/construct-1380.md)去掉稀疏接桥条件，仍需极限可达相切与流体假设。

## 第 1381 轮　退化真场及固定对审计

先读[战略与反模型](notes/reassessment-149/decision-1381.md)。外部极限走[口道](notes/reassessment-149/ports-1381.md)和[应用](notes/reassessment-149/match-1381.md)，零室可达走[单腔实投影](notes/reassessment-149/lip-1381.md)。固定对走[同频全谱](notes/reassessment-149/n-1381.md)与[外领同调](notes/reassessment-149/x-1381.md)。[大环](notes/reassessment-149/construct-1381.md)已排除仅靠任意强中心共振的指定二维涡旋合成。

## 第 1382 轮　频带稳定不控制一次真匹配

先读[组合命题和反查](notes/reassessment-149/decision-1382.md)。实轴谱走[积分](notes/reassessment-149/tangent-1382.md)、[原子公式](notes/reassessment-149/atoms-1382.md)与[加领窗](notes/reassessment-149/rdtn-1382.md)。构造走[固定双重核](notes/reassessment-149/realize-1382.md)与[核验](notes/reassessment-149/rrealize-1382.md)。直接封口严格上侧窗主结论已有 662。

## 第 1383 轮　固定对与逼近路线去留

先看[全题审查](notes/reassessment-149/decision-1383.md)。[真孔贯通](notes/reassessment-149/through-1383.md)延续 1382 的全部双模闭包并检查实际外域的非零集。[弱相](notes/reassessment-149/weak-1383.md)与[逐件唯一](notes/reassessment-149/sharp-1383.md)只需单个简单第二根。固定对走[复频正则化](notes/reassessment-149/cap-1383.md)、[双列](notes/reassessment-149/visible-1383.md)和[公共球环](notes/reassessment-149/joint-1383.md)。[嵌套二阶矩阵](notes/reassessment-149/n-1383.md)、[横交反向路](notes/reassessment-149/rx-1383.md)和[子午装配边界](notes/reassessment-149/c-1383.md)分别有附加条件。

## 第 1384 轮　从固定数据选路线

先读[重审](notes/reassessment-149/decision-1384.md)。构造从[全尾](notes/reassessment-149/c-1384.md)、[反射删层](notes/reassessment-149/rc-1384.md)到[有限度检验](notes/reassessment-149/degree-1384.md)，近似转精确参照[强权估计](notes/reassessment-149/stability-1384.md)。有限光滑从[积分勘误与两点行列式](notes/reassessment-149/joint-1384.md)进入。固定对候选机制先过[局部壁律](notes/reassessment-149/n-1384.md)和[交圈反查](notes/reassessment-149/x-1384.md)。

## 第 1385 轮　按研究目标选择入口

从[重审与淘汰表](notes/reassessment-149/decision-1385.md)开始。单束退化按[峰](notes/reassessment-149/peak-1385.md)、[自由盘](notes/reassessment-149/path-1385.md)、[移动轴](notes/reassessment-149/rpath-1385.md)、[触轴](notes/reassessment-149/axislimit-1385.md)、[真壁提取](notes/reassessment-149/raxislimit-1385.md)进入。应用见[球](notes/reassessment-149/ball-1385.md)和[斜入射](notes/reassessment-149/cut-1385.md)。径移构造先查[横向范围](notes/reassessment-149/rpoly-1385.md)与[宽度](notes/reassessment-149/rw-1385.md)。固定对使用[局部壁律分离](notes/reassessment-149/n-1385.md)和[横交原始差](notes/reassessment-149/x-1385.md)时核实全角输入。

## 第 1386 轮　判定与去重

[全题复审及去留](notes/reassessment-149/decision-1386.md) 从固定 N、X 匹配联系 [凸层](notes/reassessment-149/x-1386.md)、[真实 Cauchy 增量](notes/reassessment-149/n-1386.md) 及 [轴向间距](notes/reassessment-149/c-1386.md)。一般有限性已有 [早期证明](notes/single-wave-finite-fiber.md)。几何链为 [两侧紧性](notes/reassessment-149/willmore-1386.md) → [接触传播](notes/reassessment-149/contact-1386.md) → [全局模](notes/reassessment-149/global-1386.md) 与 [反例提取](notes/reassessment-149/extract-1386.md)。局部二次解析化还可查 [200](notes/reassessment-149/saddle-200.md)。临界反查见 [任意光滑壁凿腔](notes/reassessment-149/rs-1386.md)。

## 第 1387 轮　跨路线审查

从[原题判定链与淘汰表](notes/reassessment-149/decision-1387.md)进入。一般固定对读[逐复平面表示](notes/reassessment-149/slice-1387.md)。柱带按[核](notes/reassessment-149/kernel-1387.md)、[反射](notes/reassessment-149/reflection-1387.md)、[径向](notes/reassessment-149/gate-1387.md)、[轴向](notes/reassessment-149/axial-1387.md)顺读。反例方向先读[横交相位](notes/reassessment-149/rx-1387.md)、[全角优化](notes/reassessment-149/n-1387.md)和[远枝强度](notes/reassessment-149/c-1387.md)各自的终点限制。

## 第 1388 轮　由验收条件反推

[路线表与淘汰](notes/reassessment-149/decision-1388.md) → [严格嵌套第七节](notes/reassessment-149/all-1388.md)与[可数路表](notes/reassessment-149/ra-1388.md)处理存在，[同频指数](notes/reassessment-149/beam-1388.md)与[实分隔](notes/reassessment-149/top-1388.md)检验任意对。横交查[整体残差](notes/reassessment-149/x-1388.md)，紧优化查[预算第七节](notes/reassessment-149/n-1388.md)。保留原题与要求不变。

## 第 1389 轮　按能否精确取得重排

[重审及反模型表](notes/reassessment-149/decision-1389.md) → [取值公式](notes/reassessment-149/values-1389.md) → [压力](notes/reassessment-149/field-1389.md)、[可见壁](notes/reassessment-149/outer-1389.md)、[有限选球](notes/reassessment-149/balls-1389.md)。遇任意小孔、薄流体层或消失真实开口先查[封口损失](notes/reassessment-149/atom-1389.md)。全阶横交、无界复权和有限调参各有不同的物理反查。原始目标未变。

## 第 1390 轮　从真实单束回查路线

先读[原题判定与淘汰表](notes/reassessment-149/decision-1390.md)，再查[非实接触主稿](notes/reassessment-149/essential-1390.md)第一、六、七节及[压力完整装配](notes/reassessment-149/fixed-1368.md)第一节。分相输入和真零拓扑见[实相判别](notes/reassessment-149/detect-1390.md)。横交按[两壁解析](notes/reassessment-149/x-1390.md)、[单体反馈阻断](notes/reassessment-149/c-1390.md)区分。检查逼近列继续使用[取值稿](notes/reassessment-149/values-1389.md)。

## 第 1391 轮　分开审查室、零片和指定入射

从[决策表](notes/reassessment-149/decision-1391.md)接管。固定纯束先区分[局部开窗](notes/reassessment-149/window-1391.md)的有界室定位与[全外域相压缩](notes/reassessment-149/rate-1391.md)的一切真片。构造可从后者得到严格包围的充分条件。一般对仍须同时通过内球真实再生与两侧公开片。压力证明先以[合法双环加混合入射](notes/reassessment-149/pr-1391.md)和[纯束单壁无延拓](notes/reassessment-149/psd-1391.md)分别检验。

## 第 1392 轮　按判定责任分流

从[路线淘汰表](notes/reassessment-149/decision-1392.md)入手。全题先看[真实场通路](notes/reassessment-149/pass-1392.md)与[全壁再生](notes/reassessment-149/fixed-1368.md)。只做严格外包时走[同一预算](notes/reassessment-149/finite-1392.md)或[半正定最大像](notes/reassessment-149/cone-1392.md)。横交先取两件[低谱余项](notes/reassessment-149/rcone-1392.md)，再查两侧整壁，切勿只取一侧零片。辅助谱[全局项](notes/reassessment-149/graph-1392.md)和[临界窗](notes/reassessment-149/joint-1392.md)已有联合极限。

## 第 1393 轮　先量出残量再决定是否能过极限

[决策表](notes/reassessment-149/decision-1393.md)区分加权绝对控制、[实配对](notes/reassessment-149/trace-1393.md)、[完整传递](notes/reassessment-149/hybrid-1393.md)。单束读数逐项趋同的反查优先看[临界反模型](notes/reassessment-149/rprod-1393.md)，全部双角读数趋同却可能无加权自动界见[多支管](notes/reassessment-149/mixer-1393.md)。固定异对仍保留[外室通路](notes/reassessment-149/pass-1392.md)及内球再生。

## 第 1394 轮　从三个完整表述反查

[本轮重审](notes/reassessment-149/decision-1394.md)从填充体真压力逐室匹配、两壁单层再生、共同零点截断路径三个表述核对证明责任。证明先经[1391 混合入射](notes/reassessment-149/pr-1391.md)及[1394 正质量膜](notes/reassessment-149/phys-1394.md)两种反查。构造优先区分是否保留[层两侧真场](notes/reassessment-149/closure-1394.md)，精确提取按[内侧截断](notes/reassessment-149/flux-1394.md)或[任意外伸](notes/reassessment-149/outer-1394.md)查真实残量。

## 第 1395 轮　先区分同测入射和真实纯束

[路线判断](notes/reassessment-149/decision-1395.md)列各路线与充分条件的距离。近几何有[最小室](notes/reassessment-149/rooms-1395.md)和[跨尺度恢复](notes/reassessment-149/scales-1395.md)，任意重数可看[真实外场配对](notes/reassessment-149/filter-1395.md)。试图连接分离环时先看[角谱代价](notes/reassessment-149/build-1395.md)及[长管排除](notes/reassessment-149/beam-1395.md)，共焦退化不能直接丢弃，见[两端符号](notes/reassessment-149/focus-1395.md)。固定对的核心仍是无额外层源的纯束精确装配。

## 第 1396 轮　从固定对重新审核各路线

先读[重审与取舍](notes/reassessment-149/decision-1396.md)。一般 N、X 的压力成本见[极值](notes/reassessment-149/minimum-1396.md)，装配读数与局部正界面反查见[真空判据](notes/reassessment-149/proof-1396.md)。共振逼近优先读[任意重数](notes/reassessment-149/open-1396.md)，二阶定号及基本求逆在[二重根](notes/reassessment-149/resonant-1396.md)，压力的两份极限在[补稿](notes/reassessment-149/rresonant-1396.md)。尝试从混合入射改成真束前查[去尾反查](notes/reassessment-149/construct-1396.md)。

## 第 1397 轮　下一次先查精确点

[深层重审](notes/reassessment-149/decision-1397.md)区分双侧完全匹配、能被真实列逼近的相位律、不能保住平方压力的相位律。物理源界先查[任意实零片](notes/reassessment-149/pressure-1397.md)。逼近转精确先查[压力闭包](notes/reassessment-149/polar-1397.md)及[内部零点的正部应力](notes/reassessment-149/extra-1397.md)。横交归约先以[同一数据恰两件](notes/reassessment-149/global-1397.md)反查。它使用可选的光滑混合入射。保留原题指定纯束和两个方向的结局。

## 第 1398 轮　从真实零片到一般固定对

首读[战略去留](notes/reassessment-149/decision-1398.md)，细柱证明可只读[合稿](notes/reassessment-149/cylinder-1398.md)。用全部外部实开零片的最大柱半径作极值，复角上两行的正维部分推进至更大实半径，单根与共轭恢复实面。薄柱使能量、侧边、角根数三项同时可控。一般厚体须同时防止复奇性、角根出界与共轭对分裂。反例一侧先检验[固定靶单射模型](notes/reassessment-149/test-1398.md)的闭腔退化，勿从递增有限读数直接接受全测。

## 第 1399 轮　完整压力与需要停止的放松

先读[全题重审和淘汰表](notes/reassessment-149/decision-1399.md)。一般对直接使用[整迹判别](notes/reassessment-149/minimum-1396.md)及[室谱计数](notes/reassessment-149/count-1399.md)。从单件零集入手时，逐段小容量下的角根证明只控制同一个公零分支，不需要全局单根。拟将压力估计推广到一般材料先过[整片负指数](notes/reassessment-149/energy-1399.md)和[光学反模型](notes/reassessment-149/opt-1399.md)。反例的连通化先检查[长通道谱隙](notes/reassessment-149/build-1399.md)及[有限周期](notes/reassessment-149/cyclic-1399.md)的重求解排除，能传播的通道仍开放。

## 第 1400 轮　哪些方向还需要独立的桥梁

[战略复查](notes/reassessment-149/decision-1400.md)给出四层判定和去重。固定对先读[内件不动时的精确双根异测列](notes/reassessment-149/n-1400.md)及[横交口袋的互易边界](notes/reassessment-149/x-1400.md)。连通化优先检查是否落入[逐段通量](notes/reassessment-149/peak-1400.md)或[端部解析延拓矛盾](notes/reassessment-149/end-1400.md)的范围。任意慢端部和孤立有限件未覆盖。避免将所有有限读数可达视为无穷维求解。

## 第 1401 轮　最新路线取舍

由[逆向审计](notes/reassessment-149/decision-1401.md)进入。固定对先读[全室重构](notes/reassessment-149/trace-1401.md)第二节与[方向判别](notes/reassessment-149/finite-1401.md)第一节。逼近转精确先用[同一真双壁混合入射](notes/reassessment-149/n-1401.md)和[实势局部替换](notes/reassessment-149/cal-1401.md)反查。完整索引保留所有二审及旧路线。

## 第 1402 轮　把局部核、混合入射和纯束分离

[逆向审计与取舍](notes/reassessment-149/decision-1402.md)将 1401 的全室入射核接到[真实最小补偿](notes/reassessment-149/energy-1402.md)。只保留能在孤立对上证明正代价或实际得到零代价几何的步骤。整延拓、通量读数及反向混合解均不能单独解决。大尺度逃逸先按[横截面代价](notes/reassessment-149/ring-1402.md)和[弯管假设](notes/reassessment-149/bend-1402.md)筛查。

## 第 1403 轮　角相位与微观几何分开审查

[路线取舍](notes/reassessment-149/decision-1403.md)从 1402 的最小密度分出两项。对固定对，[反向密度](notes/reassessment-149/cost-1403.md)和[酉共轭反查](notes/reassessment-149/op-1403.md)检验能否仅靠入射谱消除混束。对 929 的逼近，沿[实侧定相](notes/reassessment-149/align-1403.md)、[角尾](notes/reassessment-149/tail-1403.md)、[角核](notes/reassessment-149/angle-1403.md)至[首层深度](notes/reassessment-149/depth-1403.md)和[下极限](notes/reassessment-149/rough-1403.md)检查极限接触与真壁零迹。另有[余零和相位拓扑](notes/reassessment-149/top-1403.md)的固定单件路线。

## 第 1404 轮　不把精确根的闭包误作固定异对

[路线总审](notes/reassessment-149/decision-1404.md)将几何压缩分成两条。若保容量，先用整轨道的稠密性和高方位投影比较有屏的外域，再用一次增长及容量衰减排除逼近。若不保容量，保留两实相各自的放大量阶，在真实深度取局部极限，再按正深度及零深度分别推导宏观流。另一条[单件实节域路线](notes/reassessment-149/top-1404.md)可以直接作用于孤立异对。平面构造的[同阶极点检验](notes/reassessment-149/exact-1404.md)需要指定延拓路。

## 第 1405 轮　从全路径到真实材料

先看[路线取舍与分级](notes/reassessment-149/decision-1405.md)。1392 的路径量已有[由部分远幅反推](notes/reassessment-149/bridge-1405.md)和细指反查。1404 的实节域结果接[三档极限](notes/reassessment-149/cap-1405.md)。固定对的薄材料并用[谱检验](notes/reassessment-149/sieve-1405.md)，单侧网格及任意小容量改动用[移动壁](notes/reassessment-149/exact-1405.md)。薄领有隐藏谱时先看[真实压力](notes/reassessment-149/hidden-1405.md)，有限孔直接看[光滑有限孔](notes/reassessment-149/jets-1405.md)。纯束的径向模读数在[窄带反查](notes/reassessment-149/full-1405.md)中没有跨几何的相对间隙。

## 第 1406 轮　固定对与混合双壁的分界

以[全题取舍](notes/reassessment-149/decision-1406.md)为入口。[完整实压力判据](notes/reassessment-149/pure-1406.md)、[单室传播](notes/reassessment-149/pivot-1406.md)和[方块角矩阵](notes/reassessment-149/angle-1406.md)处理固定原始实验。[失谐](notes/reassessment-149/shift-1406.md)与[换向反模型](notes/reassessment-149/move-1406.md)说明附近的补偿代价不能替代排除中心的孤立根。

[整盘延续](notes/reassessment-149/build-1406.md)及[窗口复核](notes/reassessment-149/rbuild-1406.md)固定一份辅助入射。[联合控制](notes/reassessment-149/steer-1406.md)撤除附加规约，研究在每一步保持完整零迹的最小修正。若只跟一条反例路线，先读该稿第一、五至七节，再按需看[复核](notes/reassessment-149/rsteer-1406.md)。不能在同一二重室图上单独重选北纬带入射。

### 1407　优先入口

[战略和完整索引](notes/reassessment-149/decision-1407.md) → [远端程序、谱与四组实验](notes/reassessment-149/numeric-1407.md) → [Schiffer 验证结构和纯束规范](notes/reassessment-149/cap-1407.md)。[粗内件](notes/reassessment-149/weak-1407.md)及[任意夹合的外圈](notes/reassessment-149/outer-1407.md)分别给到精确解的两类紧性条件。一般证明独立保留[固定对伸缩矩](notes/reassessment-149/generic-1407.md)与[隐藏压力](notes/reassessment-149/fixed-1407.md)。

### 1408　双壁实测与换路

[总入口](notes/reassessment-149/decision-1408.md) → [明确禁区](notes/reassessment-149/region-1408.md) → [两壁变号的辅助代价](notes/reassessment-149/alternation-1408.md)。[新求根](notes/reassessment-149/fit-1408.md)及[误差复核](notes/reassessment-149/rspec-1408.md)记录真实外压、三行谱约束、两实相匹配，以及无须假定外件内谱可逆的替代方程。

### 1409　同时核对入口和退出条件

见[研究取舍及全部稿件](notes/reassessment-149/decision-1409.md)。近圆高位的形导可逆不保证能走到零控制。[射线](notes/reassessment-149/ray-1409.md)及[通量](notes/reassessment-149/flow-1409.md)在所述大截面、远轴条件下允许外包件任意。[远端计算](notes/reassessment-149/numeric-1409.md)停用三条既有罚路径。任意固定异对保留两实相、全壁 Cauchy 数据及真实出射约束。

### 1410　从求根到双向检验

[连续对偶](notes/reassessment-149/dual-1410.md)与[计算、日志及复算](notes/reassessment-149/whole-1410.md)。取全夹层试探和独立自由波测试，分别逼近相同残差。在固定新图用两组压力、冻结点源与 65 圈控制对照。下一次筛选应用可靠的物理几何余量，避免只按小特征值排序。

### 1411　双壁联合入射的全局解析障碍

[裁决](notes/reassessment-149/decision-1411.md)将 1323 双零图用于 1410 实际几何。指定小极点方向即使容许扩大环上小正则扰动也无法靠任意有限变差辅助修补。另存 [三维控制](notes/reassessment-149/control-1411.md)、[公开迹反控](notes/reassessment-149/raudit-1411.md)和[高频横向接触](notes/reassessment-149/flow-1411.md)候选。

### 1412　按控制带分流

[取舍与证据](notes/reassessment-149/decision-1412.md)。开放极点须按真实入射大小识别整体相消。固定斜带可用无常数项矩使局部极小留在同一根附近，求实际隐逆的有限维值函数。另存[极点切向和修补代价](notes/reassessment-149/tangent-1412.md)及[二阶判别](notes/reassessment-149/arc-1412.md)候选。

### 1413　几何失秩和退化须分别处理

[形导和反周期性](notes/reassessment-149/phys-1413.md) · [平面谱根与导数尾](notes/reassessment-149/chain-1413.md) · [末圈内移和替换后续走](notes/reassessment-149/continuation-1413.md)。固定斜带下，远轴趋向紧的相邻阶一零圆族仍迫 TV 除以 \(\sqrt R\) 发散。下一步必须脱离该极限。[一般高频候选](notes/reassessment-149/flow-1413.md)另查无限阶接触。

### 1414　按截面位置变化筛选

[非圆延续](notes/reassessment-149/cross-1414.md)可以达到任意大等周商，仍会落入[位置代价](notes/reassessment-149/window-1414.md)的排除范围。固定谱的[数值正鞍点](notes/reassessment-149/numerics-1414.md)无需继续当纯束初值。交接拓扑须绕开[全部交圈射流锁定且口袋可失配](notes/reassessment-149/topology-1414.md)的解析密度入射反模型。

### 1415　实返回和反向测试

可复核的[方向裁决](notes/reassessment-149/decision-1415.md)。对固定严格嵌套异对，[有限平移](notes/reassessment-149/power-1415.md)在六个可选位置检验谱弧，允许原位临界簇三重且微小位移失败。[任意固定异对](notes/reassessment-149/hidden-1415.md)无需口袋等场，反向共轭的八个实方向在任一差室二、三重时有严格下界。弯管方向由[无权](notes/reassessment-149/route-1415.md)到[对数权](notes/reassessment-149/weight-1415.md)及[逐尺度读出](notes/reassessment-149/rweight-1415.md)。

### 1416　换支后的加法和减法

[审读记录](notes/reassessment-149/decision-1416.md)。用加法令未知整波逼近一个预紧族，再以减法排除极限。定量输入见[第六节](notes/reassessment-149/invis-1416.md)。[局部特征圆](notes/reassessment-149/sheet-1416.md)在共同外域内换到另一件源，允许实支撞 I，另有非旋转光滑方位变形。[趋极圆族](notes/reassessment-149/axis-1416.md)允许任意连续角尺度。

### 1417　物理传递与独立方向

[八次远端记录与判断](notes/reassessment-149/decision-1417.md)。球壳使用[极点角向换基](notes/reassessment-149/leg-1417.md)、[临界权增益一阶](notes/reassessment-149/radial-1417.md)与[有限逆和无穷尾](notes/reassessment-149/interval-1417.md)，非线性排除使用[完整高方位半阶损失](notes/reassessment-149/rcomm-1417.md)。[复交线估计](notes/reassessment-149/edge-1417.md)保住[无旋转外环邻域](notes/reassessment-149/open-1417.md)的统一下界。固定对改用[相反位移联合型](notes/reassessment-149/fixed-1417.md)，高重构造待审。

### 1418　以真实控制代价检验延续

[本轮主稿](notes/reassessment-149/decision-1418.md)及[九条数值路径](notes/reassessment-149/march-1418.md)。双球实纬圈与任意方向的[对偶下界](notes/reassessment-149/dual-1418.md)一同使用。一般异对用[单位预算锥](notes/reassessment-149/cone-1418.md)及[时间反演计数](notes/reassessment-149/rcone-1418.md)。严格嵌套的[联合功率](notes/reassessment-149/rfixed-1418.md)给指数型延拓，[单方向微分功率](notes/reassessment-149/general-1418.md)及[复核](notes/reassessment-149/rgeneral-1418.md)分类半正定障碍。

### 1419　固定角隙与真实降本

[本轮主稿](notes/reassessment-149/decision-1419.md) · [实际计算与尾界](notes/reassessment-149/price-1419.md) · [区间审读](notes/reassessment-149/rcert-1419.md) · [真实压力控制](notes/reassessment-149/equator-1419.md) · [非凸非零方位](notes/reassessment-149/harm-1419.md) · [任意单件的双角相位](notes/reassessment-149/fixed-1419.md)及[共焦二重室](notes/reassessment-149/sph-1419.md)。

### 1420　用可实现的代价淘汰近圆退化

[裁决](notes/reassessment-149/decision-1420.md) · [实际谱与单表压缩](notes/reassessment-149/numbers-1420.md) · [无导数双环下界](notes/reassessment-149/tube-1420.md) · [精确 Cauchy 两列](notes/reassessment-149/rows-1420.md) · [无轴对称长管](notes/reassessment-149/pole-1420.md) · [固定圆全整谱](notes/reassessment-149/tor-1420.md)。

### 1421　有限非圆图的淘汰和两端延拓

[主线](notes/reassessment-149/decision-1421.md) · [夹逼稳定](notes/reassessment-149/kernel-1421.md) · [路径反模型](notes/reassessment-149/rray-1421.md) · [换支](notes/reassessment-149/negative-1421.md) · [混束双端奇性](notes/reassessment-149/singular-1421.md) · [一般夹层方向](notes/reassessment-149/global-1421.md)。上轮[固定圆稿复核](notes/reassessment-149/rtor-1421.md)和[三维位置复核](notes/reassessment-149/rpole-1421.md)未发现实质错误，两份新增推广待审。

### 1422　转查局部驻点与全局延拓

[主线](notes/reassessment-149/decision-1422.md) · [奇性位置](notes/reassessment-149/inversion-1422.md) · [反演复核](notes/reassessment-149/rinv-1422.md) · [双端传递](notes/reassessment-149/top-1422.md) · [负次换支](notes/reassessment-149/signed-1422.md) · [外切球](notes/reassessment-149/rglobal-1422.md)。

### 1423　真实分支上沿两种球域撤束

[总览](notes/reassessment-149/decision-1423.md) · [有限几何试验](notes/reassessment-149/fit-1423.md) · [整平面和同心圈](notes/reassessment-149/wall-1423.md) · [复角两支](notes/reassessment-149/rsigned-1423.md)。

### 1424　区分辅助触轴和复轴零线

[取舍](notes/reassessment-149/decision-1424.md) · [主算子](notes/reassessment-149/layer-1424.md) · [接触速度](notes/reassessment-149/touch-1424.md) · [缺失控制](notes/reassessment-149/range-1424.md) · [精确实例](notes/reassessment-149/cross-1424.md)。

### 1425　可达复点、真实球内逆和远场双程

[决策](notes/reassessment-149/decision-1425.md) · [物理切分](notes/reassessment-149/prop-1425.md)。复临界点的零值、旋转对称及全局复代数奇点均可消去，仍有无匹配样本。用 [1381 正型](notes/reassessment-149/n-1381.md)与矩提升处理共振对，区分固定对、变动对与给定方向。

### 1426　有限维角谱例外如何消去及反查

[取舍](notes/reassessment-149/decision-1426.md) · [球谐漏检](notes/reassessment-149/sky-1426.md) · [弧长及压力](notes/reassessment-149/branch-1426.md)。以时间反演补列，解析余项单独估计。强制判据分别按固定几何、变几何和实际换带费用记录。暂停单带外迹及近单相位优化。

### 1427　完整复平移矩的失效范围

[反查](notes/reassessment-149/decision-1427.md)在奇异纬圈上同时满足无限阶复混合矩和实际解析双壁。非零光滑辅助不能满足该零乘积。[实势表示](notes/reassessment-149/real-1427.md)对离轴环体全外域或夹层任一轴向解用固定三阶算子即可。保留真实额外入射与另解出射后的功率路线。[数值](notes/reassessment-149/calc-1427.md)给出三次平面极限扫描。

### 1428　全壁收缩的淘汰

[非局部权最优值](notes/reassessment-149/transfer-1428.md)即块传递谱实部上界。[局部乘权](notes/reassessment-149/local-1428.md)、[单槽](notes/reassessment-149/slot-1428.md)和[多槽](notes/reassessment-149/many-1428.md)说明保持真实二重共振也不能寄望全空间的统一压缩。[五次计算](notes/reassessment-149/calc-1428.md)直接限制到两列，真实抵消率仍远离一。

### 1429　定量长管和单位预算

[取舍](notes/reassessment-149/decision-1429.md)将室预解式夹逼、方位转向点及完整壁压联用。[单位锥](notes/reassessment-149/pole-1429.md)给极点分布与有余量的条件提升。[驻点](notes/reassessment-149/peak-1429.md)给有限表二重轴室上的二阶限制。

### 1430　恢复入射正性的适用范围

[闭外件相位](notes/reassessment-149/cup-1430.md)和[单轴开束正核](notes/reassessment-149/gram-1430.md)各有精确混束反模型。[取舍](notes/reassessment-149/decision-1430.md)区分真实混束和仅局部压力组合。

### 1431　两条互补的近闭腔方法

[放大与传递](notes/reassessment-149/port-1431.md)适于任意混束且有访问条件。[入口符号](notes/reassessment-149/thin-1431.md)对纯束允许任意细的管网。[混束反模型](notes/reassessment-149/max-1431.md)使全空间最大值常数 3 与真实双壁匹配共存。

### 1432　从外领到真实压力

[高频两件](notes/reassessment-149/pair-1432.md)分开迎波支撑差与共有片两种几何。[非凸参考壳](notes/reassessment-149/escape-1432.md)以人工面检验，[凸参考壳](notes/reassessment-149/slab-1432.md)由切平面向内投影，[室流](notes/reassessment-149/current-1432.md)处理大片共振。[窄角单件](notes/reassessment-149/lock-1432.md)反查小孔正模传输。

### 1433　两条无界路径和未投影压力

[实算](notes/reassessment-149/tips-1433.md) 发现远端小分母，改用水平路径及随两交点改变的组合得到[整段判别](notes/reassessment-149/gate-1433.md)。[全投影反查](notes/reassessment-149/project-1433.md) 停用任意重数的纯投影消元。[扫路](notes/reassessment-149/sweep-1433.md) 处理固定件方向例外，[尖端微球](notes/reassessment-149/bead-1433.md) 处理几何退化，均未排除孤立一般对。

### 1434　长环上的临界角频与离散斜谱

[双极帽](notes/reassessment-149/cone-1434.md) 到[远平面](notes/reassessment-149/wide-1434.md) 再到[净谱集中](notes/reassessment-149/packet-1434.md) 和[任意固定多团](notes/reassessment-149/many-1434.md)。[独立方位结式](notes/reassessment-149/harm-1434.md) 与[投影多边形](notes/reassessment-149/polygon-1434.md) 覆盖不同谱类。[固定束扫路](notes/reassessment-149/nosweep-1434.md) 说明全参数空间整性有时先消去散射项。

### 1435　公共零点质量与内支正权

[无限谱](notes/reassessment-149/infinite-1435.md) 依赖 1434 的真实角传递、远平面与新二维侧向系数。推广到[任意固定真件](notes/reassessment-149/paths-1435.md) 只得平移相位群意义下的拓扑结论。[偏斜双环](notes/reassessment-149/oval-1435.md) 用三行谱校正和内部单层取样直接检验正权，需真谱投影的无限维误差界。

### 1436　相位测试的空间范围

[杯形例](notes/reassessment-149/cup-1430.md) 已推翻只用整件内正实部的普遍排除。改用[全空间](notes/reassessment-149/decision-1436.md)须保留真实整入射，沿指定方向的 Poisson 延拓等于三维热延拓，另可在外平面用收敛出射展开。

### 1437　整壁与方向控制

[联合控制的限制](notes/reassessment-149/decision-1437.md)区分有界整波全空间小辅助和[固定宽度管内](notes/reassessment-149/positive-1437.md)小辅助。任意固定对的检测不等于未知几何的求解，参照[逐室稿](notes/reassessment-149/sites-1437.md)及[形变反查](notes/reassessment-149/move-1437.md)。[真实流面候选](notes/reassessment-149/slice-1437.md)区分净流、零迹与真实非零点的通路。

### 1438　整壁、入射和几何须同时控制

[取舍](notes/reassessment-149/decision-1438.md)串联 1406、1417 与 1437。固定双壁的[时间反演](notes/reassessment-149/reverse-1438.md)与[双束联合形变](notes/reassessment-149/mobile-1438.md)分开处理。压力方面[两开片](notes/reassessment-149/patch-1438.md)分实相、[密网格](notes/reassessment-149/reach-1438.md)漏高频，均不能代替全复余项。独立唯一性看[任意重数的选孔稿](notes/reassessment-149/unique-1438.md)，几何由孔表选定。

### 1439　三种检验不能互替

[取舍](notes/reassessment-149/decision-1439.md)区分完整真根的保两相下降、近似列的低正则紧化、具体图的无限尾判定。实际三图的证书用平方势的压缩减去势压缩的平方，包住全部高频往返。进一步计算优先保二重和实对角传递。

### 1440　双壁联合控制由谱校正改为直接检验入射

[取舍](notes/reassessment-149/decision-1440.md) · [计算](notes/reassessment-149/continuation-1440.md) · [真场涡圈](notes/reassessment-149/audit-1440.md) · [共同立方对称](notes/reassessment-149/universal-1440.md)。可从轴室外法导单层恢复八点入射，以全尾估计排除邻域。保 Gram 和只保迹的两个离散弧均能同时下降 25 步。下一步直接搜索指定入射方向，最终仍须整壁匹配。独立的有号涡圈计数与斜束 48 列各受几何限制。

### 1441　同测真根的成本与纯束的压力须分开检验

[取舍](notes/reassessment-149/decision-1441.md) · [预算](notes/reassessment-149/front-1441.md) · [纯束](notes/reassessment-149/recovery-1441.md)。固定代价的正则预算最优弧可用解析有限表标记，不能直接串成撤束路。数值上用三条移动内圈与整壁压力作两列联合投影。放开星形性后两末图仍落入[严格排除区](notes/reassessment-149/pressure-1441.md)。

### 1442　放开预算与保留双实相

[正则聚集](notes/reassessment-149/infinity-1442.md)与[独立主项](notes/reassessment-149/audit-1442.md) · [最优节点](notes/reassessment-149/nodes-1442.md) · [驻点](notes/reassessment-149/flow-1442.md) · [全轴唯一](notes/reassessment-149/flownew-1442.md) · [单环面积](notes/reassessment-149/universal-1442.md) · [锥约束与区间几何验证](notes/reassessment-149/fit-1442.md) · [取舍](notes/reassessment-149/decision-1442.md)。有正则聚集的预算最优正极限给出反正弦支点分布及精确支数次阶。

### 1443　固定对与真实撤束分开核验

[取舍](notes/reassessment-149/decision-1443.md) · [多支](notes/reassessment-149/sheets-1443.md) · [远轴无正驻点](notes/reassessment-149/flow-1443.md) · [迭代反演障碍](notes/reassessment-149/audit-1443.md) · [结型下界](notes/reassessment-149/universal-1443.md)。[实际求解](notes/reassessment-149/axial-1443.md)的离散压力下降不构成连续解存在。

### 1444　由双壁真根同时检查绕数和撤束条件

先查[有限绕行条件](notes/reassessment-149/cover-1444.md)和[次数](notes/reassessment-149/extent-1444.md)，再查[全方向定量界](notes/reassessment-149/rate-1444.md)。[驻点假设](notes/reassessment-149/flow-1444.md)配合[原函数整族](notes/reassessment-149/short-1444.md)及[局部消去](notes/reassessment-149/resolvent-1444.md)，将非圆正则远轴驻定转为指定平面纯束真同测的必要性。对不依赖形变的一般异对，使用[共同复零超面](notes/reassessment-149/universal-1444.md)的跨平面远端界和同一份带重数表。证据分级与取舍见[本轮综述](notes/reassessment-149/decision-1444.md)。

### 1445　先检验旋转轴，再选择未被排除的真双壁

[诊断顺序](notes/reassessment-149/decision-1445.md)为先查外圈绕行，再查内壁复轴碰撞。后者由外壁定积分下限，见[证明](notes/reassessment-149/push-1445.md)。[连续下降](notes/reassessment-149/flow-1445.md)对第 1406 轮合格有限轴距根、全纬度及 0<σ<1/2，正终点缩至紧极小分支或无正则返回。第十至十二节待进一步独立复核。[任意固定内件](notes/reassessment-149/universal-1445.md)由前向光学相位排除上半平面中三分之二角区内的同相复径向分隔。

### 1446　优先查两尾的极小方程

[取舍](notes/reassessment-149/decision-1446.md) · [计算](notes/reassessment-149/test-1446.md)。无惩罚新代价直接查几何与谱返回。有惩罚路查高频强迫，不再单纯增大 d。[中央波动截面](notes/reassessment-149/audit-1446.md)和[变相角复零页](notes/reassessment-149/universal-1446.md)独立检验固定对。[临界负一阶](notes/reassessment-149/flow-1446.md)可用于有限表和排除两相退化，仍需查真正正极小。均待复核。

### 1447　区分双尾极小和单侧择路

[双尾](notes/reassessment-149/decision-1447.md)的几何紧性允许非纯失阶室极小。可用极限辅助壁任一点固定球的场界排除该极限。另选[四种复分导及单侧惩罚](notes/reassessment-149/compactness-1447.md)，控制物理壁和辅助正尾临界量，尚缺末端一阶返回。[直接解移位势](notes/reassessment-149/shift-1447.md)揭示实解指数放大的假近零，应直接在移位方程验证。[一般异对](notes/reassessment-149/arbitrary-1447.md)限制无界共同复零支及实接触点，独立于构造路。

### 1448　真实室压力与两极同时插值

[双极](notes/reassessment-149/polar-1448.md)连接 1440 室谱压缩、物理 Green 弱法导、全方向椭球补偿和 1418 单位锥。极点测试消去大部分锥，一阶方位谱排除余下切向点导。[浮点筛选](notes/reassessment-149/probe-1448.md)仅用于其他候选的取舍。

### 1449　从真实室到固定极限

依次读 [特征方形](notes/reassessment-149/square-1449.md)、[六行补偿](notes/reassessment-149/localize-1449.md)、[局部物理比较](notes/reassessment-149/pinch-1449.md)、[径向平滑](notes/reassessment-149/smooth-1449.md)。最后一份仅对规定尺度、三重指数几何项和全局趋优。[实际压力搜索](notes/reassessment-149/scan-1449.md)以 Robin 恢复避开内部单层共振，形导仍需检查 S。另见[原目标一阶绝对和失紧](notes/reassessment-149/select-1449.md)与[几何乘子反向检验](notes/reassessment-149/extra-1449.md)。

### 1450　三簇替代二模小隙停步

[计算与严格范围](notes/reassessment-149/numeric-1450.md) · [三簇证明](notes/reassessment-149/triple-1450.md) · [路线取舍](notes/reassessment-149/decision-1450.md)。整簇求逆再秩一分裂，另查高频压力形变及差室标记。

### 1451　压力目标优先顺序

先读[路线淘汰](notes/reassessment-149/decision-1451.md)。[真实大圆路](notes/reassessment-149/infinity-1451.md) 同分支弱误差趋零且 TV 发散，[室皱褶](notes/reassessment-149/relax-1451.md) 分开参数弱误差与物理面积误差，[高角阶](notes/reassessment-149/target-1451.md) 允许任意有限积分命中却不控制其余误差。集中于未归一化整壁压力和外端逃逸。

### 1452　排除大轴距起圈邻域，转向有限辅助支集与固定对

[本轮](notes/reassessment-149/decision-1452.md) 将[平面扇形](notes/reassessment-149/disk-1452.md)、[单件压力](notes/reassessment-149/pressure-1452.md)与[退化壁](notes/reassessment-149/channels-1452.md)接到[实体邻域唯一性](notes/reassessment-149/solid-1452.md)。[解析图](notes/reassessment-149/torus-1452.md) 另有独立证明。固定斜带撤束需要离开[正代价类](notes/reassessment-149/cost-1452.md)。[真根下降](notes/reassessment-149/drive-1452.md) 处理有 TV 预算的无限支集，[辅助端](notes/reassessment-149/edge-1452.md) 处理无预算分支极限。[数值](notes/reassessment-149/band-1452.md) 在两份合法十进制几何上直接最小化复迹误差下的离散辅助总变差，含未成功子问题及重算。独立的[全空间压力](notes/reassessment-149/fixed-1452.md) 不假定可变形。

### 1453　严格根、有限表与数值三重簇分开

[总决策](notes/reassessment-149/decision-1453.md) 串接 1406、1412、1439、1447、1450–1452。[强测度下降](notes/reassessment-149/split-1453.md) 要区分移点和原位保留质量。[可动双壁计算](notes/reassessment-149/move-1453.md) 从 1450 的三重簇比较定误差最小辅助二范数与纯束投影压力，按积分矩阵逐项微分，再把非线性求根所用的几何保护直接纳入选步。只有所列十进制几何通过 Arb，三重簇不套用二重室定理。

### 1454　先验排除与控制窗口

[取舍](notes/reassessment-149/decision-1454.md) · [区间审计](notes/reassessment-149/raudit-1454.md) · [共用室模实算](notes/reassessment-149/measured-1454.md) · [通量](notes/reassessment-149/pole-1454.md)。淘汰已排除解析盒的精确构造，保留 1406 实际双壁及一般固定件两个方向。小压力区的预算上界与物理夹逼的成本下界使用不同误差。

### 1455　压缩辅助与几何逃逸分开

[选择依据](notes/reassessment-149/decision-1455.md)。正压力用 1453 固定表，小压力用 1455 无预算实际弧，有预算时 1454 还保证压力单调。实际根已避开 1454 解析排除盒。另查孤立全遮蔽。

### 1456　以真实外圈为主的压力判定

[本轮取舍](notes/reassessment-149/decision-1456.md)优先锁模数及 Gram。用[外圈统一尺度](notes/reassessment-149/locked-1456.md)处理非圆真外壁的单束压力与内零迹兼容性。可先用[单件变号与区间分离](notes/reassessment-149/onewall-1456.md)排除区域，余下须检验完整 Cauchy 传递。一般固定件路线独立，未假定可变形。

### 1457　固定模数的两种实际延续与非圆二重根

[本轮取舍](notes/reassessment-149/decision-1457.md)将真实控制、纯室谱根、固定对分开。保内端光滑路长后着重查移位退化与辅助面积耗尽。保全图的正极限有特定非解析尾，继续收紧固定高阶预算本身不能强迫降至零。计算从连续谱约束和单壁压力两项分别验证。[已排除的参数盒](notes/reassessment-149/oval-1457.md)停止纯束求根。

### 1458　正终值的几何和物理可实现性

见[取舍](notes/reassessment-149/decision-1458.md)。先读[远点](notes/reassessment-149/wind-1458.md)与[裂缝](notes/reassessment-149/slits-1458.md)，再按需核查[扩张](notes/reassessment-149/exhaust-1458.md)、[高频](notes/reassessment-149/global-1458.md)及[三模计算](notes/reassessment-149/release-1458.md)。逐段正宽恢复和真实物理压降是不同接口，辅助发散与正压力终值可同时发生。

### 1459　双壁极值、开柱闭端与十份候选排除

[接管与运行核对](notes/reassessment-149/recovery-1459.md) · [主稿](notes/reassessment-149/decision-1459.md)。保留固定异对、物理压力可达性两线。通过开柱图才使用闭端，部分包覆另查[适用条件](notes/reassessment-149/audit-fixed-1459.md)。

### 1460　高频真路径与穿源角点复核

两份原稿均保留。[振荡复核](notes/reassessment-149/audit-return-1460.md)更正任意趋优列的量词，[角点复核](notes/reassessment-149/audit-pushm-1460.md)划分局部与整入射。

### 1461　任意相交对的一侧压力与出射能量

[一侧定量延拓](notes/reassessment-149/interior-1461.md) → [出射能量](notes/reassessment-149/energy-1461.md) 处理一般三维 B 与有体积重叠的任意 A。[双环读数](notes/reassessment-149/defect-1461.md) 另处理内盘薄化。[末端与非零方位](notes/reassessment-149/decision-1461.md) 分别有单侧光滑和传递假设。

### 1462　可测角集、单侧停振与公开壁的一个实相

[外壳与倍增](notes/reassessment-149/arc-1462.md) → [移动角集与零数](notes/reassessment-149/trace-1462.md)。[单侧振荡](notes/reassessment-149/folds-1462.md) 给压力上限的反查。[一般交叉壁](notes/reassessment-149/cross-1462.md) 保留完整公开与隐藏壁配对。

### 1463　极限双端内缩与粗内压方向

[粗壁相位](notes/reassessment-149/angle-1463.md) → [开柱双端同时内缩与全局比较](notes/reassessment-149/support-1463.md)。另见[逐项谱微分](notes/reassessment-149/holder-1463.md)、[加入压力代价的路径](notes/reassessment-149/foldsplus-1463.md)和[任意固定室的镜面限制](notes/reassessment-149/physical-1463.md)。

### 1464　纯束零端的角导数与任意通道上的承压面积

先读[角集](notes/reassessment-149/free-1464.md)与[移动特征](notes/reassessment-149/angular-1464.md)。移位退化不能直接除。逐点极端行为见[无穷端](notes/reassessment-149/far-1464.md)。非对称固定几何见[通道](notes/reassessment-149/fixed-1464.md)。

### 1465　有限端的局部幂率、共同根重数与小球承压

[重数](notes/reassessment-149/checkfree-1465.md)和[秩亏弧](notes/reassessment-149/rank-1465.md)先处理几乎处处。[有限端](notes/reassessment-149/vertical-1465.md)与[复核](notes/reassessment-149/vcheck-1465.md)处理固定有限角。逃逸尚有[速率障碍](notes/reassessment-149/infinity-1465.md)。非轴检验见[小球](notes/reassessment-149/global-1465.md)。

### 1466　真实开放层势排除竖直零线，二重根混合弧有限长

[真实开放层势](notes/reassessment-149/cut-1466.md)和[轴端复核](notes/reassessment-149/cutcheck-1466.md)缩短有限端证明。[两根](notes/reassessment-149/branch-1466.md)给弱二次速度。[无穷](notes/reassessment-149/out-1466.md)与[一般三维](notes/reassessment-149/nonax-1466.md)区分迫零和严格正的配对。

### 1467　有限端至多可数例外，正极小底端余量接触零

[有限角](notes/reassessment-149/count-1467.md)及[传输复核](notes/reassessment-149/checkcount-1467.md)用根分层、物理混合方程和面积传递，接[三根](notes/reassessment-149/ternary-1467.md)及[缩放复核](notes/reassessment-149/checktri-1467.md)。正端另查[应力](notes/reassessment-149/unpen-1467.md)和[辅助尖端](notes/reassessment-149/checkunpen-1467.md)。

### 1468　镜移两相谱界，口袋反号近模与撤束高频代价

[镜移](notes/reassessment-149/rigid-1468.md)与[等号](notes/reassessment-149/checkrigid-1468.md)只对试验位置要求内含。[试验相交](notes/reassessment-149/mirror-1468.md)用两件各自完整的真壁。[隐壁相消](notes/reassessment-149/pockets-1468.md)保留口袋两份场。反例路线见[应力](notes/reassessment-149/loss-1468.md)与[临界频率](notes/reassessment-149/checkloss-1468.md)。

### 1469　同点抵消后的单束五次下界，极限面源与口袋反模型

[取舍](notes/reassessment-149/decision-1469.md) · [非图形首项](notes/reassessment-149/measure-1469.md) · [移动点](notes/reassessment-149/local-1469.md) · [两实列](notes/reassessment-149/indent-1469.md) · [实面源](notes/reassessment-149/limit-1469.md) · [局部口袋](notes/reassessment-149/pockets-1469.md)。均为纸笔结果。

### 1470　两袋反号近根，真壁五次最优与正极小二次界

[取舍](notes/reassessment-149/decision-1470.md) · [两袋](notes/reassessment-149/cluster-1470.md) · [全室](notes/reassessment-149/global-1470.md) · [真图](notes/reassessment-149/sharp-1470.md) · [正极小二次界](notes/reassessment-149/nolog-1470.md)。有限矩阵代数经 Lean 核验。

### 1471　小球极点的真实连通件，任意有限角精确与全角超代数小

[主稿](notes/reassessment-149/transfer-1471.md) · [任意有限线性读数](notes/reassessment-149/checktransfer-1471.md) · [尺度](notes/reassessment-149/checkscale-1471.md) · [正层矩](notes/reassessment-149/dual-1471.md) · [静态闭合](notes/reassessment-149/nonlinear-1471.md) · [真件](notes/reassessment-149/holes-1471.md)。

### 1472　固定尺度真件列和任意有限观测的精确匹配

[本轮判定](notes/reassessment-149/decision-1472.md) · [全角带层](notes/reassessment-149/helm-1472.md) · [固定尺度真件](notes/reassessment-149/real-1472.md)。球的实际半径在任意有限观测及任意精度之前确定。

### 1473　临界壁压、逐点真零迹、隐藏口袋与四域谱窗

[取舍](notes/reassessment-149/decision-1473.md) · [临界场界](notes/reassessment-149/endpoint-1473.md) · [连通件逐点零](notes/reassessment-149/logwall-1473.md) · [尖端](notes/reassessment-149/checklog-1473.md) · [精确端点](notes/reassessment-149/sharpwall-1473.md) · [谱窗](notes/reassessment-149/fixed-1473.md) · [口袋](notes/reassessment-149/pocket-1473.md)。

### 1474　相反短扇、热迹、深区与电流弧

[整室体积](notes/reassessment-149/heat-1474.md) 合用 [短扇](notes/reassessment-149/sector-1474.md)，含 Arb 和 Lean 标量核验。[深区择一](notes/reassessment-149/checkconstruct-1474.md) 修正强场构造稿。[电流](notes/reassessment-149/checkflows-1474.md) 从任意多项式到远幅。

### 1475　单侧强度、临界空化、双相放大与真实周期

[强度删球](notes/reassessment-149/intensity-1475.md) 与 [临界](notes/reassessment-149/threshold-1475.md) 给出只读一件的近场判据。[逐室谱窗](notes/reassessment-149/checkrelease-1475.md)、[定相](notes/reassessment-149/phase-1475.md) 约束面势退出。[两极](notes/reassessment-149/fixed-1475.md) 与 [周期](notes/reassessment-149/periodic-1475.md) 直接检验真实异对。

### 1476　三外域实谱、体积收缩与固定螺距连通试验

[实谱](notes/reassessment-149/detune-1476.md) 与 [球面反模型](notes/reassessment-149/peaks-1476.md) 区分两份实迹。[相位](notes/reassessment-149/wall-1476.md) 连接体积收缩与壁面积。[换位](notes/reassessment-149/connect-1476.md) 在固定螺距上检验真正连通的控制件。

### 1477　内零点、无净距通量与贯通流

[通量](notes/reassessment-149/nodal-1477.md)、[独立屏障](notes/reassessment-149/nodalcheck-1477.md) 与 [整壁](notes/reassessment-149/mixed-1477.md) 适用于任意真件。[贯通](notes/reassessment-149/flux-1477.md) 使用无穷远相位。[导模](notes/reassessment-149/guide-1477.md) 与 [穿隧](notes/reassessment-149/tunnel-1477.md) 限制连通换位。

### 1478　逐室角谱与单件贯通整数

[角谱](notes/reassessment-149/cap-1478.md) 与 [体积](notes/reassessment-149/caparea-1478.md) 去掉曲率读数。[真实单件](notes/reassessment-149/phase-1478.md) 检验整数余相的可能范围。[准周期](notes/reassessment-149/gluing-1478.md) 检验低速候选。

### 1479　平行端掠射、局部连接与曲率

[掠射](notes/reassessment-149/grazing-1479.md) 用全宽窗射流和实参数取矩排除首项非恒零且偏置变化的平行端。[局部连接](notes/reassessment-149/construction-1479.md) 把链接限制到材料的局部截取。

### 1480　锁线非凸对、唯一轴与临界曲率

[全频非凸对](notes/reassessment-149/quartic-1480.md) 可处理被锁的平行直线。[十轮](notes/reassessment-149/strategy-1480.md) 区分被排除的分支与原题仍缺的两项真实匹配。

### 1481　单片调和与粗糙双壁

[单片](notes/reassessment-149/patch-1481.md) · [高斯测试](notes/reassessment-149/packet-1481.md) · [粗壁](notes/reassessment-149/rough-1481.md)。不要求整圈和背面，未将隐藏流体中的两场认同。另有[深周期](notes/reassessment-149/checkperiod-1481.md)、[母线](notes/reassessment-149/axisfactor-1481.md)。

### 1482　两参考体高频定理与压力互补行

[两参考体](notes/reassessment-149/pair-1482.md) · [领层](notes/reassessment-149/cap-1482.md) · [反射](notes/reassessment-149/compare-1482.md)。沿用 1481 真实次指数条件。另见[单行模型](notes/reassessment-149/oneside-1482.md)与[配对](notes/reassessment-149/scalar-1482.md)。

### 1483　临界半球、隐藏室与极化压力

[五维试验](notes/reassessment-149/joint-1483.md)整合实际差室和公开流体。[固定净空](notes/reassessment-149/twosign-1483.md)同时压住各件及公共域的严格上根。[分割](notes/reassessment-149/equality-1483.md)与[压力](notes/reassessment-149/polar-1483.md)限制临界退化。

### 1484　球帽真实泄漏、符号失衡与高角逃逸

[真实球帽](notes/reassessment-149/leak-1484.md)从临界分割到实际传输。[两号](notes/reassessment-149/signs-1484.md)限制失衡代价。[应力](notes/reassessment-149/boundary-1484.md)分离高角逃逸。[真孔反查](notes/reassessment-149/escape-1484.md)仅近似。

### 1485　全相质量下界与压力采样

[球压负阶误差](notes/reassessment-149/flux-1485.md)、[横截网格](notes/reassessment-149/reviewgrid-1485.md)、[主结论](notes/reassessment-149/all-1485.md)与[实相恢复](notes/reassessment-149/mixed-1485.md)合用真实压力乘积和辐射。另有[复盘路线](notes/reassessment-149/relative-1485.md)。

### 1486　横向放置与真实梯度截断

[平移](notes/reassessment-149/move-1486.md) 允许每次放置更换同辐射代表，覆盖大位移回绕。[梯度截断](notes/reassessment-149/clip-1486.md) 配合调和梯度小值集估计给正容量恢复。

### 1487　刚体运动与带符号的压力

[刚体](notes/reassessment-149/rotate-1487.md) 只需每次放置分别可行。[弱压](notes/reassessment-149/tvjet-1487.md) 和 [混合](notes/reassessment-149/reviewclip-1487.md) 允许公开压力的符号振荡。

### 1488　互补散射弧、口袋延拓与角谱接续

[中间件](notes/reassessment-149/operator-1488.md) 和 [端点](notes/reassessment-149/reviewop-1488.md) 直接检验固定嵌套。另查 [覆盖](notes/reassessment-149/contact-1488.md) 与 [齐次角域](notes/reassessment-149/tetra-1488.md)。

### 1489　单方包围半径提高至 53/20

[单方小球](notes/reassessment-149/angled-1489.md) 用支撑圆柱代替最远球，侧面用入射方向二阶导，端面用曲率迹，再以圆柱第三根排除差室。[整数区间](notes/reassessment-149/integer-1489.md) 另走有理角图。[双壁贴近](notes/reassessment-149/double-1489.md) 与 [外端闭包](notes/reassessment-149/end-1489.md) 保留临界分支。

### 1490　同迹填充、连通返回与临界首模

[同迹能量](notes/reassessment-149/fill-1490.md) 将带角检验换成两份实 Dirichlet 问题。[连通恢复](notes/reassessment-149/return-1490.md) 与 [路径](notes/reassessment-149/path-1490.md) 区分闭包和精确件。[强场极限](notes/reassessment-149/pole-1490.md) 的角测度受真实光学约束。

### 1491　临界球屏的单件唯一性与出射逆界

[主稿](notes/reassessment-149/screen-1491.md) 与[独立推导](notes/reassessment-149/screencheck-1491.md)把近球屏单件归到秩一正测度场。差室三模迫外环两模，真实壁最远点满足紧化接触，由[双行矩阵及完整闭带](notes/reassessment-149/paircertificate-1491.md)、[远端复算](notes/reassessment-149/checktail-1491.md)一起排除。[选壳](notes/reassessment-149/choose-1491.md)核验嵌套时负方向数的局限。

### 1492　任意多处分离主体与粗返回壁

[局部三列](notes/reassessment-149/sparse-1492.md)和[新极限支撑](notes/reassessment-149/thorn-1492.md)把柱证书用于直径、体积均不设界的一件。[参考体](notes/reassessment-149/global-1492.md) 给非零集连通性保持，[上游](notes/reassessment-149/reviewtrain-1492.md)允许定向排列的累计倒距无界。[提取](notes/reassessment-149/reconnect-1492.md)与[不可定向性](notes/reassessment-149/immersion-1492.md)检验底谱分支到光滑合法件的障碍。

### 1493　真实压力三阶相容与固定异对有向矩

[三阶相容](notes/reassessment-149/curl-1493.md)和[旋度检验](notes/reassessment-149/curlcheck-1493.md)限制固定首层的真实实现。[静态像](notes/reassessment-149/universal-1493.md)与[高频](notes/reassessment-149/illum-1493.md)分别处理任意固定解析壁，旋转轴向另有[任意片排除](notes/reassessment-149/localfront-1493.md)。一般嵌套固定对另见[有向矩](notes/reassessment-149/torque-1493.md)。

### 1494　两件都可任意大时的交集与口袋判据

[和差填充](notes/reassessment-149/fold-1494.md)在 K 球内时给两种半径，K 是闭交集与全部隐藏口袋闭包的并。[多处](notes/reassessment-149/manyfold-1494.md)允许倒距和小的任意多中心，[单侧伸出](notes/reassessment-149/foldcheck-1494.md)转向删去部分的混合首根。另见[外腔](notes/reassessment-149/realize-1494.md)、[变号](notes/reassessment-149/pockets-1494.md)与[非轴长体](notes/reassessment-149/second-1494.md)。

### 1495　越球口袋的截面、共振与真实强度

[选支](notes/reassessment-149/protrude-1495.md)允许同一外伸口袋碰两类壁，需能用小截面切开，删除块可用[开口容量与失谐](notes/reassessment-149/detune-1495.md)或高首根。另见[薄隙](notes/reassessment-149/splitcheck-1495.md)、[球外覆盖树](notes/reassessment-149/bare-1495.md)和[等强度复核](notes/reassessment-149/barecheck-1495.md)。

### 1496　共振孔、真实压力与夹层返回

[长条](notes/reassessment-149/fluxstrip-1496.md)与[谱位](notes/reassessment-149/newreturn-1496.md)给真实压力返回的两条独立路径，分别容许共振孔与任意平柱范数。[单涡](notes/reassessment-149/stripcheck-1496.md)需一整折支的外共形角坍缩。三维[夹层静电势](notes/reassessment-149/fullwall-1496.md)和[实杆接头](notes/reassessment-149/tubejoin-1496.md)各给出额外必要条件。

### 1497　第二轴谱位强制壁距与模数正下界

[第二轴谱位](notes/reassessment-149/alllevels-1497.md)下的[小面源紧性](notes/reassessment-149/smalljump-1497.md)与[任意填充端点](notes/reassessment-149/innerrcheck-1497.md)阻止壁距和真实面积一范数失配同趋零。[固定三维异对](notes/reassessment-149/sixthcheck-1497.md)有含隐藏孔的远端六次幂界。

### 1498　任意面积幂分离与光滑填充排奇

[一般面积幂](notes/reassessment-149/arbitraryjump-1498.md)用局部乘积与低压对数估计越过长壁。[奇性排除](notes/reassessment-149/singular-1498.md)另需双倍图和光滑填充。[逆向构造](notes/reassessment-149/recovery-1498.md)预设粗精确匹配。

### 1499　三维小跳、低幂反模型与一列实场拼袋

[本轮](notes/reassessment-149/decision-1499.md)按三维临界幂上侧恢复、低幂反模型、固定旋转交集上的单实相角谱、第二轴谱位粗端分线。本轮验证范围见末节。

### 1500　到达角矩与三维交线亏格

[取舍](notes/reassessment-149/decision-1500.md)　[角权](notes/reassessment-149/cornerweight-1500.md)和[擦边](notes/reassessment-149/sides-1500.md)检验固定异对。[交线](notes/reassessment-149/genuslift-1500.md)检验小跳提取。[粗端](notes/reassessment-149/height-1500.md)检验辅助端异常增长。

### 1501　首碰切割与反号实投影

[首碰切割](notes/reassessment-149/cutpairs-1501.md)与[反号](notes/reassessment-149/signedcut-1501.md)对固定异对直接用奇偶两类外端换号。[图管](notes/reassessment-149/graphlift-1501.md)及[混束捏点](notes/reassessment-149/horn-1501.md)检验小跳提取。

### 1502　双份流体的临界换号与链接数

[总审](notes/reassessment-149/strategy-1502.md) · [双份流体](notes/reassessment-149/grazing-1502.md) · [链接](notes/reassessment-149/linkbound-1502.md) · [解析叶](notes/reassessment-149/leaves-1502.md) · [压力方向秩](notes/reassessment-149/direction-1502.md)。本轮无需让旋转袋只保留一份。

### 1503　旋转隐壁与真实公开零弧

[逐角阶](notes/reassessment-149/arcrot-1503.md)从两条旋转隐壁和两张实际共零图分别延入缺角。[弱叶](notes/reassessment-149/leafweak-1503.md)将真壁叶图横向正则性减至一致 Lipschitz。

### 1504　角频率失衡与二重夹层的常强度

[实位移](notes/reassessment-149/spin-1504.md)与[角谱扩展](notes/reassessment-149/auditspin-1504.md)比较首阶真实零弧上的正负角频率。[二重室强度](notes/reassessment-149/intensity-1504.md)给出单束可行性的半正定凸检验。

### 1505　任意交角的反射与公开壁片覆盖

[双反射](notes/reassessment-149/reflect-1505.md)以已知消失阶分别放大两组实列，复核见[分支](notes/reassessment-149/auditreflect-1505.md)与[矩形权](notes/reassessment-149/checkreflect-1505.md)。[公开片覆盖](notes/reassessment-149/public-1505.md)只需各片一个合格邻圈，口袋无条件。

### 1506　合并角矩与首幅退化

[角矩](notes/reassessment-149/moments-1506.md)将交圈判据减至两级数据。[球值整波](notes/reassessment-149/eigen-1506.md)追查三实列解的秩二端。

### 1507　各方位公开根与三实球值整波的刚性

[各方位消元](notes/reassessment-149/multi-1507.md)及[独立核算](notes/reassessment-149/auditmulti-1507.md)把直角检验扩至两个不同方位的组合。[球值整波](notes/reassessment-149/eigen-1507.md)及[逆审](notes/reassessment-149/auditeigen-1507.md)不用测度角谱。

### 1508　分离反射体的论文及增长远球的连接障碍

[第 1508 轮](notes/reassessment-149/decision-1508.md)对照 Wu 与 Yang 的三维分离反射体。见[第四节复核](notes/reassessment-149/shellwu-1508.md)、[增大远球](notes/reassessment-149/waist-1508.md)、[弱星形](notes/reassessment-149/auditwaist-1508.md)、[只限中间段](notes/reassessment-149/tube-1508.md)。另有[角幅镜映](notes/reassessment-149/finite-1508.md)及[常强度](notes/reassessment-149/decay-1508.md)。

### 1509　允许传播模的长接头与多权重谱计数

[合并稿](notes/reassessment-149/join-1509.md)将反射体增长族排除推进到任意固定横宽、允许传播。由[单件加权核](notes/reassessment-149/bound-1509.md)与[移动谱指标](notes/reassessment-149/sweep-1509.md)控制上界，由[共轭试验](notes/reassessment-149/guide-1509.md)给必要下界。

### 1510　任意固定对的全频横向范围

> 1512 去重　[1365 第一节](notes/reassessment-149/review-1365.md)同预算下已控整球半径 C(a+Q)，撤回尺度增量。

[全频横向范围](notes/reassessment-149/aperture-1510.md)只需球外出射和二维零面芽。[复角线](notes/reassessment-149/projection-1510.md)与[固定实图](notes/reassessment-149/selection-1510.md)提供独立能量核算。另见[三路全局检查](notes/reassessment-149/decision-1510.md)。

### 1511　正轴长度的次线性界

> 1512 去重　[1365 第一节](notes/reassessment-149/review-1365.md)同预算下已控整球半径 C(a+Q)，撤回尺度增量。

[正轴主稿](notes/reassessment-149/forward-1511.md)与[合并核对](notes/reassessment-149/decision-1511.md)使用上一轮横宽、截面零净流和代数曲线计数。在任意固定对上由一件给另一件的最远距离上界。

### 1512　内点撤束、穿透通道与有界投影孔

[真混束极限](notes/reassessment-149/make-1512.md)和[穿透通道](notes/reassessment-149/fog-1512.md)给出新的单束充分条件。[固定对](notes/reassessment-149/core-1512.md)另以整孔重数限制实相位。[去重及核验范围](notes/reassessment-149/decision-1512.md)订正 1510、1511 的尺度判断。

### 1513　第二件对临界树和球层的限制

[临界树及球层](notes/reassessment-149/decision-1513.md)将双件真室引入穿透模型。[实度反模型](notes/reassessment-149/vortex-1513.md)制约投影孔方法。

### 1514　有限标记管体与任意同测对手

[有限标记和固定非凸几何](notes/reassessment-149/decision-1514.md)以两纯幂正规形、两端单值和公开片放大处理任意对手。另有闭圈、复纬度和复移法。

### 1515　光滑公图、单一高度与旋转体所有大角阶

[公图紧性](notes/reassessment-149/jets-1515.md)适用于完全不受控对手的公开壁。[一件覆盖全部同频有限和](notes/reassessment-149/oneheight-1515.md)沿同一高度取任意多个内读数，依赖第 887 轮形导核。[旋转体](notes/reassessment-149/rotation-1515.md)对斜入射所有大角阶均有下界。

### 1516　内压有符号弧与隐藏孔的任意大放大

[方向返回](notes/reassessment-149/decision-1516.md)允许内压条件用有符号弧或无权角。[调腔](notes/reassessment-149/free-1516.md)保持第二谱位、恰二重和正绕。另有[静态角模](notes/reassessment-149/arbitrary-1516.md)及[收缩交圈](notes/reassessment-149/cross-1516.md)。

### 1517　真束开口代价、双腔放大与三维静态极限

[取舍](notes/reassessment-149/decision-1517.md)记录深挖的真实开口代价、[同角几何](notes/reassessment-149/doublespiral-1517.md)、[双腔调节](notes/reassessment-149/twin-1517.md)和[静态极限](notes/reassessment-149/static-1517.md)。

### 1518　整圈几何退缩与三维内挖的压力要求

[取舍](notes/reassessment-149/decision-1518.md)记录整圈内壁方向与对数容量代价、[全圈核](notes/reassessment-149/full-1518.md)、[三维多口](notes/reassessment-149/threecap-1518.md)及[直达波](notes/reassessment-149/global-1518.md)。

### 1519　精确内壁自动紧性、复交叉刚性与局部选弧

[本轮](notes/reassessment-149/decision-1519.md)处理单束精确聚列。用[内壁自动紧性](notes/reassessment-149/collar-1519.md)与[共同零曲线](notes/reassessment-149/subcurve-1519.md)恢复全带，另用[端点选弧](notes/reassessment-149/select-1519.md)绕过中间分歧。

### 1520　真壁三阶障碍、端点退化与锁定撤束空层

[固定真件的三阶标签](notes/reassessment-149/universal-1520.md)及[普通次数复算](notes/reassessment-149/checkuniversal-1520.md)。轴向由[端点解析](notes/reassessment-149/rankzero-1520.md)及[无图远端](notes/reassessment-149/beyond-1520.md)分进。

### 1521　有号复零曲线整支有界、单侧迹与赤道聚簇

[整支有界最短链](notes/reassessment-149/decision-1521.md) · [一般隐藏接触](notes/reassessment-149/fixed-1521.md) · [过赤道混束](notes/reassessment-149/equator-1521.md)。双环整支有界不预设共形双倍图或同测变形。

### 1522　双材料角的有限标签、复轴接触零测和共同压力首项

[双角输运](notes/reassessment-149/transport-1522.md) · [非轴角应用](notes/reassessment-149/corner-1522.md) · [复轴接触](notes/reassessment-149/axis-1522.md) · [一般压力首项](notes/reassessment-149/pressure-1522.md)。任意固定异对的三维论证与轴向分支限制相互独立。

### 1523　单触压力失配与真壁横向 Gevrey 界

[实端及两复端](notes/reassessment-149/joint-1523.md)通过源的物理横移形成一组 Hilbert 方程。需要真压失配、单触、解析叶及包含正交方向的接触开片。给任意固定异对检验单件的局部工具，[复核答卷](notes/reassessment-149/review-1523.md)列两次未通过的意见。

### 1524　独立叶的零长传输与物理二阶 Gevrey 界

[固定单叶的传输](notes/reassessment-149/nullframe-1524.md)沿共轭零长法向构造独立坐标，以[两条不重合弧](notes/reassessment-149/cauchyarc-1524.md)作用于同一实源参数。相较 1523 去掉邻近全方向的输入，给确定指数。

### 1525　无解析叶的真实角窗与高阶方向限制

[任意光滑真壁](notes/reassessment-149/directions-1525.md)不需单参数解析叶，以[固定零长补偿](notes/reassessment-149/shadow-1525.md)处理双零形式图，按[角窗](notes/reassessment-149/angular-1525.md)约束高阶分量。有效方向取受检余切窗及相反角。[双源稿](notes/reassessment-149/twosources-1525.md)补给第二片环境射流的实质增长条件。

### 1526　指定完整光滑件与双触高频分离

[光滑件选择](notes/reassessment-149/dense-1526.md)在任意真壁拓扑下逐片排入各角向的高频项。若 [977](notes/reassessment-149/exchange-977.md) 和 [1525](notes/reassessment-149/decision-1525.md) 成立，则完整件在所有单束实验中唯一。

### 1527　单方向实帽响应与有限复段消元

[单方向证明](notes/reassessment-149/decision-1527.md)只用一条线的实际失配接触。在 1526 构造件上取代 1525 的高阶估计，保留 [977](notes/reassessment-149/exchange-977.md) 依赖。

### 1528　凸体覆盖与两实际壁的通量收缩

[覆盖表示](notes/reassessment-149/mix-1528.md)将出射核的正号用于非嵌套抽取面，再由[本壁权](notes/reassessment-149/trace-1528.md)比较两端。用到[最小曲率下界](notes/reassessment-149/curvature-1528.md)，Danus 事实 7b1f1f6a7492f4d8 只签收非负正则层到该下界。

### 1529　任意参考平片与调和覆盖的正分解

[小帽](notes/reassessment-149/profile-1529.md)与[余量层](notes/reassessment-149/bands-1529.md)拼合，适用任意光滑凸参考对的足够小光滑邻域，内件仍须凸。Danus 8039b1af1eaf60b6 从 P 的显式界验证覆盖与半截断。

### 1530　负曲率薄壳与全波数出射收缩

[调和多项式与点源](notes/reassessment-149/shell-1530.md)直接指定非凸外壁、凸内壁及实际环势，随机高度沿方位以中间次数转动。

### 1531　调和覆盖的阈值与相位抽样

[相平面和整数转速](notes/reassessment-149/orbit-1531.md)实现给定平均加速度，几何抽样为 Danus 事实 5f6b2e096961ffff。[同质量上尾](notes/reassessment-149/tails-1531.md)给必要条件，Lean 两条核验。

### 1532　非调和覆盖势与实际两壁的质量差

[覆盖势原则](notes/reassessment-149/potential-1532.md)将曲率面积和环内拉普拉斯组合为正测度，比较两端权。只需新的 q 在两壁取值与实际 h 相同。

### 1533　完整角矩最小值与变权公开片

[半轴角矩](notes/reassessment-149/matrix-1533.md)由整数递推解出连续首零点及极值。Danus cff3f8a2c5726382 核验标量部分。[出射法导](notes/reassessment-149/weighted-1533.md)加入切向权，含任意实 k。

### 1534　实际方向的差室权与射线体积分

[变权平方和](notes/reassessment-149/project-1534.md)把指定纯束带入真实差室的弱方程，含所有实轴向指数。Danus 49776207815950eb 核验室内身份与严格半体积界。[出射路径](notes/reassessment-149/paths-1534.md)保留任意方位和折返。

### 1535　任意双侧误差与完整室模的实际压力距离

[压力空间](notes/reassessment-149/decision-1535.md)中两侧公开片各自作真实外域源，法导总变差有限。三维单位谱带和出射对偶将变权体积分离转到整个迹空间，无需控制对手的谱重数或与本件的距离。

### 1536　任意远端、完整压力的紧性与合法返回

[远端与极限](notes/reassessment-149/decision-1536.md)在任意直径、洞数及谱重数下，将完整压力趋零传到实际真件的有界非零分支。真件可作容量和体积意义的粗改动。检查 [严格返回](notes/reassessment-149/return-1536.md) 的两类坏点，避免将光滑异件从极限直接假定。

### 1537　复非零分支的内球与接触角域

[真实角域](notes/reassessment-149/cone-1537.md)在各个尺度保持同一复分支，排除首项锥中只见到零宽尖端的假象。用两实相的共同角域检验 1536 的内壁例外。

### 1538　单中心加权压力与任意法线再入

[单中心下界](notes/reassessment-149/decision-1538.md)通过固定件正频与零频 Green 核比较，给沿路径和任意法线再入的完整压力下界。粗真件版本控制远端立体角，保持正则入口的统一排除。

### 1539　单件容量 0.82 与任意对手

[能量定理](notes/reassessment-149/estimate-1539.md) 用屏蔽势与正定修正核直接控制任意零边界的填充容量。[核证书](notes/reassessment-149/kernel-1539.md) 与[任意对手](notes/reassessment-149/pair-1539.md) 将单件界从 0.616 提到 0.82。

### 1540　任意形状的响应与完整压力下界

[归一化压力距离](notes/reassessment-149/pair-1540.md) 对严格外件真实全压和相交对双侧弱拼接分开。输入为[单件响应](notes/reassessment-149/uniform-1540.md)、[单相位原理](notes/reassessment-149/phase-1540.md)及[总荷容量界](notes/reassessment-149/flux-1540.md)。

### 1541　互不包含异对的交集与隐藏流体

[两件同时任意大](notes/reassessment-149/overlap-1541.md)将两侧各两份体积与[有符号口袋估计](notes/reassessment-149/optical-1541.md)合并，容许非横截接触和任意多隐藏分支。
