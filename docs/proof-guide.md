# 证明导读与未决问题

[Results by topic · 结论总览](results/README.md) · [Timeline · 逐轮查证](results/rounds.md) · [Corrections · 修订](results/corrections.md)

[中文主页](../README.zh-CN.md) · [English](../README.md) · [论文目录](papers.md) · [验证范围](verification.md)

[最新研究地图](../RESEARCH_MAP.md) · [两分量构造与证据边界](two-components.md) · [关键结果](../KEY_RESULTS.md) · [待解决的缺口](../OPEN_GAPS.md)

## 实验与验收条件

从[原始问题](../experiments/danus/single-wave-uniqueness/PROBLEM.md)出发。两件必须使用同一个实波数、同一实入射方向和同一平面波。全方向复远场相等只能先推出无界公共外域上的场相等。若公共外域另有有界分量，应分别说明场如何延拓。一般命题要求排除每一对不同的合法障碍物，或者构造满足全部物理条件的一对反例。

## 审查凸体稿件

[英文稿](../output/pdf/convex-single-wave.pdf) · [TeX 源文件](../papers/convex/convex-single-wave.tex) · [第 632 轮复查](../notes/reassessment-149/review-632.md)

| 步骤 | 推导入口 | 审稿时要核查的地方 |
| --- | --- | --- |
| 1. 出射场的曲面通量 | [第 630 轮核恒等式](../notes/reassessment-149/convex-630.md) | 外法向符号、双源核分部积分、复测度的两列平方和。原笔记的调和平均权在英文稿中经偶数阶矩求和加强为几何平均权。 |
| 2. 严格嵌套 | [调和环](../notes/reassessment-149/ring-630.md) | 内壁与外壁都取单位模。调和层凸性和余面积公式把平均通量为零与部分层严格负联系起来。 |
| 3. 相切 | [第 631 轮第一节](../notes/reassessment-149/pair-631.md) | 检查接触点的可达性和有限消失阶。两张光滑图的间隙可无限阶消失。 |
| 4. 横交 | [互补调和层](../notes/reassessment-149/join-631.md) | 检查交线处的楔形极限、共同支撑平面和两侧径向泛函最小值的凸性。 |
| 5. 闭合矛盾 | [第 631 轮第二节](../notes/reassessment-149/pair-631.md) | 截断误差须消失。先固定层再取光滑外逼近，远离交线保留严格负号。 |

[ConvexRadiation.lean](../InverseScattering/ConvexRadiation.lean) 对应四个标量恒等式。表中涉及曲面微积分、调和环、边界正则性和全局唯一性的步骤仍依赖纸笔证明。

## 其他几何类

- **旋转体。** [斜入射判据](../notes/reassessment-149/mixed-673.md)使用方位阶增长识别对称性。另见[角增长稿](../output/pdf/angular-growth.pdf)与[共轴系列的版本说明](../papers/coaxial/README.md)。需要逐条检查入射方向和轴向条件。
- **非凸壁。** [嵌套的倾角判据](../notes/reassessment-149/slope-650.md)、[局部横交推广](../notes/reassessment-149/patch-651.md)与[同心星形壁判据](../notes/reassessment-149/radial-777.md)各有独立的几何条件。
- **可排除的弱化路线。** [真实单束的通量反号](../notes/reassessment-149/reverse-633.md)没有给出第二张完整匹配壁。[穿孔壳的双壁单位模](../notes/reassessment-149/modulus-637.md)没有给出指定平面波的复相位。因此两者都没有否定原命题。

## 一般情形还缺什么

[第 820 轮重审](../notes/reassessment-149/strategy-820.md)将剩余工作分为两个问题。嵌套时需要排除外件的真实复法向导数落在夹层所有本征模态的法向迹空间中。互不包含时需要排除同一个公共场能分别与两个障碍物的外域解相接。相切、隐藏区域和多重共振要保留各自条件。

[第 821 轮](../notes/reassessment-149/weight-821.md)讨论已经实际相接时的延拓判据。[第 821 轮研究计划](https://github.com/JYuhao88/inverse-scattering/blob/snapshot-r821/CURRENT_STATE.md)指向严格嵌套时的变差下界。查阅更早论证时，可对照[证明依赖图](../notes/reassessment-149/graph.md)、[反模型索引](../notes/reassessment-149/models.md)和[文献核查](../notes/reassessment-149/literature/README.md)。
