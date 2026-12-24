# 第 1497 轮　第二轴谱位由完整压力强制分离

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [前轮](decision-1496.md) · [接管页](../../CURRENT_STATE.md)

**原题未决。** [主定理](alllevels-1497.md)为本轮应优先反查的结果。波数一的轴向纯束，两件光滑实心旋转环，子午盘在固定离轴紧集内，内径有正下界，实验值恰在夹层第二轴谱位。无须预设两壁压力绕数、辅助束、室场大小、延伸至辅助圈的图、填充光滑或孔不共振。真实外压面积一范数失配与壁距之和有正下界，与模数之和也有正下界。此为纸笔候选、内部复核。特别，若另有[1456](limit-1456.md)双倍图、平柱范数上界及光滑填充，实际失配趋零就会产生合法反例。尚无此序列。只知面积二范数小、没有表面积界时仍需单独处理。

1. [小面源稿](smalljump-1497.md)把极快放大点缩放成指数乘余弦，保存正负交替域的体积估计，因而穿过有小跳跃的真实外壁。底边传压和法导符号见[反查](jumpcheck-1497.md)。[光滑内端](ordersin-1497.md)从分布迹直接给首项。[任意粗内端](innerrcheck-1497.md)用[角阶稿第二节](orders-1497.md)的正乘子和拟共形点态保角。已查 [Shishikura 所列定理一](https://arxiv.org/pdf/1802.09137#page=1) 的加权伸缩率可积条件。缩放半环至一阶的加强须另用单叶面积，不能直接对小余项求导。
2. [单涡稿](vortexlevel-1497.md)先以一条闭流线排除零方向。[全部水平](alllevels-1497.md)改由 Stokes 加平行圈度计数。任何非空正规水平避开壁值就只有一圈，方向取一周。反幂同阶由拼合场的整半圆流量排除，双偶由内压四次交替排除，余下任意共同因子使首扇第一个零与末扇最后一个零在同一等流圈上同向，矛盾。[独立反查](levelcheck-1497.md)核对了 1071 的公共压力零和上述推广。不需要交换零水位和几何极限。
3. [外角主带](mainband-1497.md)及[端点阶次](orders-1497.md)仍作无谱计数时的研究稿。主定理只引角阶稿第二节的半盘展开。[孔秩分解](holes-1497.md)独立审查归一化极限，面积一范数情形因本轮新结果已不需以秩分岔处理。
4. [三维远尾稿](sixth-1497.md)给抛物截面上的真实场和整壁压力六次幂界。[反查](sixthcheck-1497.md)还将体项推广至含隐藏有界分支的填充体，壁项限于公开壁。已检查二次插值、Kato 分部、各阶截断和首次体积分数的尺度。原稿长指例已由[1365](oval-1365.md)排掉，不能再计作新排除。

[Lean](../../InverseScattering/StreamDegree.lean)在 orbenchtest 的[定向构建](../../experiments/devcloud/20261224T004716Z-a6d07dca/run.log)及[公理检查](../../experiments/devcloud/20261224T004716Z-a6d07dca/axioms.log)通过，范围仅为两项整数计数。前轮[长条补证](../../experiments/danus/signed-runs/round1496-strip-full/proposal.json)已由 Danus 原项目收为[事实 d22ac0521474d4be](../../experiments/danus/signed-runs/round1496-strip-full/d22ac0521474d4be.md)，[自动符号表](../../experiments/danus/signed-runs/round1496-strip-full/gateway.json)含下标、偏导和连写乘积等片段。未将验收范围扩大到整个撤束推论。

本轮[原项目回执](../../experiments/danus/signed-runs/round1497-levels/receipt.json)为 correct，[事实 94073322c6df8579](../../experiments/danus/signed-runs/round1497-levels/94073322c6df8579.md)入图。对应第一节在已给壁度及涡点分类下的正规等值圈定理。自动列出的四个符号为电流分量和正涡计数等文本片段，定义见[提案](../../experiments/danus/signed-runs/round1497-levels/proposal.json)。
