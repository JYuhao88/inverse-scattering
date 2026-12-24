# 第 1070 轮　从单束定理、节点拓扑到自由边界的定向复查

本轮针对 [1006](screen-1006.md)、[1029](all-1029.md)、[1036](gap-1036.md)、[1069 分解](decomposition-1069.md) 和 [1070 条件提升](lift-1070.md)。项目初始地图见 [149](literature/README.md)。查询涵盖 single incident plane wave、nonuniqueness、sound-soft、multiple / disconnected obstacles、Schiffer、nodal lines、trapping、shape derivative 等组合。以下写清实际核对到的范围。没有凭检索遗漏作首创性或一般定理已解决的断言。

## 一　可能直接冲突的工作

* [Ramm 原文第 1、4–5 页](https://www.math.ksu.edu/~ramm/papers/661.pdf) 开头要求边界连通，不能直接反驳 1006。更重要的是，它对连通情形宣称的结论也不能在这里直接调用。Lemma 4 由式 (6)–(10) 从全入射情况过渡到固定入射，称后者为特例。固定入射只给 Green 差关于源变量的一个远向系数为零。在 \(y=-\tau d+\eta,\ \eta\perp d\) 固定时，每条线为 \(O_\eta(\tau^{-2})\) 并不提供 Rellich 所需整球估计。例如源变量中的出射偶极 \(\partial_e(e^{ik|y|}/|y|)\)，\(e\perp d\)，满足这族逐线界且非零。将式 (10) 改视为对 x 的估计时又不能固定 y 让 \(|x|\to\infty\) 而维持 \(|y|>|x|\)。这是否定该推理的例子，未声称偶极本身是两个障碍的 Green 差。另见 [Ramm 2005](https://www.math.ksu.edu/~ramm/papers/487j.pdf) 的严格凸及非解析条件。[Genqian Liu](https://arxiv.org/abs/1610.03237) 的相关预印本已由作者撤回。
* [Alessandrini–Rondi](https://arxiv.org/abs/math/0307004) 使用多面体结构。[Ikehata 对 Colton–Sleeman 的重证](https://arxiv.org/pdf/1912.05139#page=2) 使用已知容器、正超解或相应的谱界。1006 的曲面解析，装有两张中心零壁的夹层已有两相本征函数，不能在覆盖该夹层的开集随意假定严格正超解。远端屏自身薄不等于整个配置满足小尺度定理。
* [Wang–Liu 定理 3.1](https://arxiv.org/pdf/2612.07683#page=8) 的对象是二维等效介质的填充支撑，需逐件条件和连通性，结论是相交限制。1006 两份中心实体有包含关系，且有公共体。1069 直接对真三维实现的压力远幅给出分解，没有把介质结论移用为最少件数。[Liimatainen、Lin、Ola](https://arxiv.org/abs/2610.12206) 是平面 Schrödinger 内障碍的单次边界测量。

此次未定位到已发表的、具有 1006 同一量词的两个有限光滑分量、真空固定平面波及完全相同非零复远幅构造。优先查重的单元分别为偏置实屏的双输入合成、带权零迹同构、有限三维构造、全部实现的最少分量。经典屏强制性与形导公式已有来源。未检出相同组合不足以认证原创性。

## 二　可调用结果和不能移植的部分

|领域及原始资料|证据范围|对本题的实际后果|
|---|---|---|
|[Chandler-Wilde–Hewett §§4–5](https://arxiv.org/pdf/1401.2805)、[Kirsch 1993](https://people.math.ethz.ch/~hiptmair/Seminars/SHAPECALC/Papers/KIR93.pdf)|平屏 Fourier 强制性、声软散射的区域微分|可交叉核对平屏和零迹形导符号。起伏二次估计、带权图映射、联合调制和真实有限根仍须自己证明|
|[Rüland–Salo 的定量 Runge](https://arxiv.org/abs/1708.06307)|椭圆方程局部逼近及代价|说明不能假设统一控制代价。1068 固定目标先选有限方向阶数，1070 §六需用外推增加解析带余量，普通局部逼近不保证该范数收敛|
|[Kenig–Zhao 定理 1.1](https://arxiv.org/pdf/2107.06324#page=2)、[Alexander 对偶的教材表述](https://people.clas.ufl.edu/henry-adams/files/NotesSec3.3-MTG6347.pdf#page=28)|零边值调和函数在 Dini 壁的有限非零首项。奇异上同调版对偶要求紧且局部可缩|四维调和提升可核 1069 的相切短证。光滑闭壁可用分离定理，不预设粗糙公共零集局部可缩。1069 用开分量和测度完成拼装|
|[Canzani–Sarnak](https://arxiv.org/abs/1701.00034)、[Enciso 等](https://arxiv.org/abs/1503.05101)|单色随机波的零集嵌套和谐振子复本征函数的结链|前者不能自动提供两实相共用的完整零面，后者的线结本身不能分离三维空间。与 [1012](vortex-1012.md) 的真实涡环分开，后者也没有闭零面|
|[Chen–Long–Zhang](https://arxiv.org/abs/2612.11171)、[Freitas–Leylekian](https://arxiv.org/abs/2510.24436)|前一预印本声称单连通平面域的第二根重数和节点线定理，后一文给单孔域闭节点线例|二维 N 的夹层有一个孔。不得由第一篇直接推出两壁都被每个实相碰到。应对完整两实相族使用 Euler 计数和电流指数。此处只把两篇的摘要结论用于筛选路线|
|[Salo–Shahgholian](https://arxiv.org/abs/2106.15154)、[消失对比度推广](https://arxiv.org/abs/2506.22328)|可穿透介质的非散射、变号自由边界|局部正则和薄补集二分是可借鉴方法。声软双壁的压力是面源，缺少同一体源的符号及非退化性，不能直接调用|
|[平面自由参数方案](https://arxiv.org/abs/2608.05114)、[平面计算机辅助方案](https://arxiv.org/abs/2608.01579)、[多维凸例定理 1.1](https://arxiv.org/pdf/2609.35419#page=6)|预印本处理 Neumann 本征函数边值为常数及 Pompeiu 球面 Fourier 消失。第三篇当前版本包含三维，采用计算机辅助估计|这里的 Schiffer 超定问题与单束逆障碍不同。对这类常值解取空间导数虽可得 Dirichlet 模，却没有建立给定纯束的外域匹配。可迁移的是先分离少量模数，再给无限维尾逆证书。未独立重验其数值证书|
|[Lafontaine–Spence–Wunsch](https://arxiv.org/abs/1903.12172)|排除小测度实频集后的高频多项式预解算子界|与 1029 的指数必要门槛相容。即使对固定参考体也留下异常频率，且不能随意对变形族共用异常集。没有排掉单个预设 \(k,d\)|

**判断。** 新一轮优先推进无需远端第二分量的对侧回波和单区域边界奇点。查到的节点线结果特别要求保留孔拓扑，查到的超定反例值得借用逆映射结构。暂不再通过实频平均或单独加入有限个观测矩改变结论。
