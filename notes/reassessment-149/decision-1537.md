# 第 1537 轮　固定复分支的角域与临界接触

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [上轮](decision-1536.md) · [接管](../../CURRENT_STATE.md)

**原题未决。** 这一轮直接研究任一件的真实单束。若无界非零分支 H 触及内壁但没有任何正则入口，须能在两列消去首项比例后的实际切向多项式中看到一整块不通向正则赤道的角域。

* [同号内球](growth-1537.md)在任意接触点的所有小尺度取得首项大小。路径始终在原来的复分支，两个不同消失阶的实相也能同时取得各自大小。文中区分 [Lin–Lin 定理 3.1](https://arxiv.org/pdf/2106.08524#page=9) 的相关方法和本文的一点 Taylor 推导。实际边界有限阶仍用 [Kenig–Zhao 定理 1.1](https://arxiv.org/pdf/2107.06324#page=2)。
* [角域](cone-1537.md)给固定真壁点的全阶必要条件。取两实相调和首项除法向坐标后的公因子，在高度一平面上至少有一块补域容不下任何无限扇形。[低阶表](low-1537.md)到三阶压力只剩平行条带和圆盘。二阶正定时另一压力至少六阶，等号只有一个无序特征值比，沿用并复核了 807 的齐次计算。与 807、1361 的移动壁距离缩放前提不同。本轮也给了不满足全局条件的正频局部例，故不能从局部模型取得纯束反例。
* [Danus 命题](../../experiments/danus/signed-runs/round1537-contact/proposal.json)的[首次提交](../../experiments/danus/signed-runs/round1537-contact/gateway-01.json)因[本机转发连接失败](../../experiments/danus/signed-runs/round1537-contact/transport-01.log)没有判决。使用相同的直接路线并显式指定已有命令行二进制后，[第二次提交](../../experiments/danus/signed-runs/round1537-contact/gateway-02.json)签收 03037938b0cae2fc，验证 e836d8f6087d6653，已查原事实图。保留球符号识别警告。仅核有限阶前提下的单实相增幅及内球。[DevCloud Lean 构建及公理](../../experiments/devcloud/README.md#round-1537)只核抽象步长迭代和终点球。标签、复两相和几何结论仍为纸笔。
* 检索复查 [Wu 与 Yang 第一篇](https://arxiv.org/abs/2612.38266) 的共同分离反射体和[第二篇](https://arxiv.org/abs/2612.38270)的均匀介质模型，均未提供原题所要求的连通声软异对。第一篇的当前核验边界见[1508](decision-1508.md)。

下一步回到完整实际压力的全局阻断。1536 用了所有球心上一致趋零，单一原点权容许远端逃逸。对固定真件沿一束真正通行路径积分外域 Green 核，处理越过压力测试的近壁奇性和最远端衰减。
