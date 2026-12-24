# 第 1489 轮　单件包围半径、两种区间实现和外端闭包

**原题未决。** 结论按来源分开登记。

## 已扩大覆盖的分情形定理

[支撑圆柱](angled-1489.md) 对任一给定纯束、全向复远场、任意拓扑合法比较件，只要求一件位于某颗 \(kR\le53/20\) 的闭球。相对于[第 21 轮](../audit-20261212/round-twenty-one-double.md) 的 \(5/2\)，新增 \(5/2<kR\le53/20\)。不要求两件嵌套或可变形。等场只在公共外域无界分支使用。若两件不同，至少一边产生连通差室，首模及真束两个实相在该室给三维非正空间。最远侧点有母线二阶限制，两个轴端点有相反法向的曲率迹限制。三类接触都被排除，有限柱容不下三维空间。

* [独立笔算](checkangled-1489.md) 复原二阶导数、球谐矩阵、消元、角端点和尾界，复核普通 Bessel 两个简单下界及柱谱。
* [Arb](../../experiments/devcloud/20261223T215142Z-4021e371/run.log) 三类分别 17171、2011、8803 个末盒。[定点整数](integer-1489.md) 使用另一套坐标、法导消元和正系数多项式，[运行](../../experiments/devcloud/20261223T215828Z-37dbea16/run.log) 分别 4954、346、44996 个。数字均含区域外盒。前者按角度，后者按两张有理图自适应细分，两份覆盖均完整。独立性止于算术和投影实现，物理前提与球谐恒等式共用。
* [Lean](../../InverseScattering/CylinderContact.lean) 定向构建及[四项公理报告](../../experiments/devcloud/20261223T215352Z-472dc9c8/axioms.log) 通过。使用常规三项公理，只核标量代数。三个远端任务均在 orbenchtest 完成，源码和回执已逐项验 SHA256。未将任何寻参输出当作证明，未作 PDE 或区间代码全形式化。

## 其它纸笔候选

[双壁覆盖](double-1489.md) 在两件的包围半径一同逼近球第二频率时，导出两件均须贴近整张球面，允许屏退化。[两球](width-1489.md) 另给同心半径 \(\pi\)、\(4.49343\) 的纸笔排除及单件在 \(\pi\) 处的球迹平均模小于五。单件与两件量词不同。交叉检查中补足了最低角阶表格的有效数字，长稿仍待进一步独立复核。

[外端](end-1489.md) 给固定内件、允许外件在两个已知几何之间任意变化的统一间隙和端点分支。负指标为正时有低谱占满和散射弧号两个前提。没有从逼近得到精确个体。下一轮反查保持光滑连通的反向逼近，尝试同时去掉角参数和散射弧条件。

## 事实图

沿用 single-wave-uniqueness 原项目。[全归约提案](../../experiments/danus/signed-runs/round1489-cylinder/proposal.json) 首次环境导入失败留在 startup，改用项目运行环境后[网关超时](../../experiments/danus/signed-runs/round1489-cylinder/gateway.json)，无事实写入。另拆出[几何与谱论命题](../../experiments/danus/signed-runs/round1489-cylinder-contact/proposal.json)，以三项接触不可能为假设，审稿结果以实际回执为准。

第 1490 轮补记　拆分稿[首审未过](../../experiments/danus/signed-runs/round1489-cylinder-contact/verification.json)。[逐项补证](checkangled-1489.md) 后重送，原事实图已存入 [e48a88f98bb70f8b](../../experiments/danus/signed-runs/round1489-cylinder-contact-rev/e48a88f98bb70f8b.md)，[复审记录](../../experiments/danus/signed-runs/round1489-cylinder-contact-rev/verification.json)。该事实只接受从三项接触排除到任意对手唯一性的归约，三项排除本身仍由上列分析与区间运算给出。
