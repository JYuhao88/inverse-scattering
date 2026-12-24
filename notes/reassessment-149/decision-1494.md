# 第 1494 轮　两件都可任意大时的固定交集判据

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [前轮](decision-1493.md) · [接管页](../../CURRENT_STATE.md)

**原题未决。** [主稿](fold-1494.md)直接对给定的两件作比较。两闭体交集连同所有隐藏有界公共流体分支装进半径 \(12/(5k)\) 闭球则唯一；无袋时交集半径可到 \(53/(20k)\)。两件都可非凸，体积和直径无上限。用和、差两份迹的模相同及各自的最小填充能量，口袋中保留两份物理解。

* [物理复核](foldcheck-1494.md)和[程序反查](foldarbcheck-1494.md)检查选区、配方、尾部和半径端点。[正式区间记录](../../experiments/devcloud/20261223T234246Z-c442eacb/run.log)通过三个方向，无袋版复用[1489](angled-1489.md)。[四项 Lean 代数](../../InverseScattering/BranchFilling.lean)与[公理审计](../../experiments/devcloud/20261223T234413Z-918e0bfc/axioms.log)通过。Danus 原项目[事实 ce6bcffd7e190524](../../experiments/danus/signed-runs/round1494-fold/ce6bcffd7e190524.md)已核实入图，[复核](../../experiments/danus/signed-runs/round1494-fold/verification.json)只验证球内能量和通量。自动符号表有两项公式碎片，定义见[原提案](../../experiments/danus/signed-runs/round1494-fold/proposal.json)。
* [多中心](manyfold-1494.md)可混用两档球，中心倒距和及外余带权容量须小。用两真场的最大值归一，排除球内大幅相消；局部第三列来自同一侧变号。已经独立反查。另据[单侧外伸](foldcheck-1494.md)可让各个体积小的口袋外伸部分只碰一类壁，保留删去支的外能。均未把未知 P 当作空集。
* [口袋谱](pockets-1494.md)在所有过渡的第四根高于临界时给至多三袋共用的变号限制，[外腔稿](realize-1494.md)给固定尺度把分离控制屏接回主体时的重数障碍。[独立复核](peer-1494.md)补充连通极限腔不能供多个移动室复用及第四根取等时的保留例外。试验过渡不作为物理粘合。
* [非轴长体](second-1494.md)在横向几何条件下，同测严格夹层必须有线性多个严格低根。已核对横向乘子、人工柱 Hankel 导数、相位能局部化、压力的模及轴频反射。零轴频使用角阶奇偶性。仍依赖指定的外伸体积或内件规则区，按纸笔候选登记。

下一项研究越球口袋碰两类壁时的截面代价与低谱。保留孤立嵌套异对及真实构造路线。
