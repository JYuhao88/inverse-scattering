# 第 1523 轮　固定真壁单触与物理横向 Gevrey 界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [前轮](decision-1522.md) · [接管页](../../CURRENT_STATE.md)

**原题未决。** 本轮在任意固定三维真件上直接检验两行共同接触的正则性。[977](exchange-977.md)的传递仍允许双触，也未给定任意叶的正交方向。

[平行叶主项](leafcontact-1523.md)及[估计](leafbounds-1523.md)给同步端点的主值系统。[真实横移](motion-1523.md)将它推广到任意一套单参数解析叶，假设单位切圆丛开片上的失配单触族包含垂直于叶的方向。候选结论是在真实物理坐标下局部壁图和压力有某个有限阶 Gevrey 界。由[显式光滑环带](scope-1523.md)，真壁带可以处处不满足任何这样的界，此时上述接触如果成立即有矛盾。未断言全题反例的接触必须落在这种带或方向。

[首次验证](../../experiments/danus/signed-runs/round1523-contact/gateway-01.json)未接受。[独立合稿](joint-1523.md)区分实参数差与纯标量解析变量，按物理方向取有限系数。[第二次验证](../../experiments/danus/signed-runs/round1523-contact/gateway-02.json)仍未接受，未写入事实图。[复核答卷](review-1523.md)给出具体边界正则性来源及逐点核对。候选仍待审。远端 [Lean](../../InverseScattering/ContactFactorial.lean) 已核验两种阶乘合并界，见[运行及公理记录](../../experiments/devcloud/README.md#round-1523)，不涉及分析主张。

下一项　使用每条独立叶的两条复零长法向重做传输，目标去掉附近全方向的输入并给明确指数。另查能否直接处理多触或未给出解析叶的真实固定几何。原题的单束、全复远场、真连通性条件不变。

