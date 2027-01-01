# 三维单平面波反散射唯一性

[English](README.md) · [原始问题](experiments/danus/single-wave-uniqueness/PROBLEM.md) · [证明导读](docs/proof-guide.md) · [论文目录](docs/papers.md) · [研究历史](docs/history.md) · [验证与恢复](docs/verification.md)

## Yuhao Jiang 的两篇预印本

**独立研究者** · 2027 年 1 月 1 日 · [下载 v1.0](https://github.com/JYuhao88/inverse-scattering/releases/tag/v1.0) · [引用两篇论文](papers/citations.bib)

| 论文 | 文件 | 主要结果 |
| --- | --- | --- |
| **[单束入射下允许竞争障碍物变化的例外方向](papers/exceptional-directions/paper.pdf)** | [TeX](papers/exceptional-directions/main.tex) · 10 页 | 固定参考障碍物和波数，竞争障碍物可随入射方向改变。全部例外方向组成的集合的 Hausdorff 维数至多为 1。 |
| **[调制 Helmholtz 体源的支撑障碍](papers/modulated-helmholtz/paper.pdf)** | [TeX](papers/modulated-helmholtz/main.tex) · 4 页 | 二维及以上可测集上的支撑限制，以及实调制频率落在紧环域时的统一残差下界。 |

[预印本导读](papers/README.md) · [Lean 与 Arb 验证范围](companions/directions-and-sources/README.md) · [文件校验](papers/SHA256SUMS)

两稿已披露 AI 辅助情况，均待独立同行评审。第一篇允许个别方向例外，第二篇研究体源。下述原题仍未解决。

## 原题与研究档案

**研究记录截至 2026 年 12 月 24 日第 1541 轮。**

给定任意波数 $`k\gt 0`$ 和入射方向 $`d`$，用同一束平面波照射两个三维声软障碍物。两者均有界、连通、边界光滑且外域连通。如果所有观测方向上的复远场相同，两个障碍物是否一定相同？

一个满足全部条件的反例即可否定命题。对事先固定的两个候选体，证明几乎每个方向能区分它们，仍留下特定方向恰好同测的可能。

[最新登记](notes/reassessment-149/decision-1541.md) · [研究地图](RESEARCH_MAP.md) · [关键结果](KEY_RESULTS.md) · [未决问题](OPEN_GAPS.md) · [快照范围及在研稿](docs/verification.md)

## 研究结论目录

[**44 条主题结论与公式**](docs/results/README.md) · [**第 1–1541 轮逐轮查阅**](docs/results/rounds.md) · [**修订和撤回**](docs/results/corrections.md)

| 想了解什么 | 可以从哪条结论读起 |
| --- | --- |
| [A　已覆盖的几何条件](docs/results/README.md#a) | 双凸体、单件旋转对称、高频邻域、任意拓扑的有限频带稠密性、单件与交集的容量条件 |
| [B　任意固定异对](docs/results/README.md#b) | 无界公共外域、至少二重的差室、嵌套的整壁法导等式、相交时的双侧弱拼接 |
| [C　反例条件逐项对照](docs/results/README.md#c) | 特制入射、分离反射体、有限匹配和精确复远场的区别 |
| [D　撤去辅助入射](docs/results/README.md#d) | 小压力前提、极值、内壁起皱、为何未得到光滑连通反例 |
| [E　零集与压力稳定性](docs/results/README.md#e) | 低幂反模型、临界零点、全体夹层模的定量压力下界 |
| [Danus 命题与核验记录](docs/results/danus.md) | 1,583 条早期入图记录、122 条退回记录和 1,405 份后续提案。保留重试与旧稿，分开核对 |

### 最近三轮

- [1539](notes/reassessment-149/pair-1539.md) 给出单件充分条件 $`k\mathrm{cap}(\overline I)\le41/50`$，另一件可任意。球的 Newton 容量按半径归一。
- [1540](notes/reassessment-149/pair-1540.md) 在该容量条件下，给严格嵌套时整壁物理压力到全部夹层模的正距离。
- [1541](notes/reassessment-149/overlap-1541.md) 对互不包含的两件，若闭交集连同所有隐藏流体闭包的 $`k`$ 倍容量不超过 $`2/3`$，则可辨识。无隐藏口袋时阈值为 $`89/100`$。

三项均为含计算机辅助步骤或依赖这些步骤的候选结果。适用条件和核验范围见[结论总览](docs/results/README.md)。

## 一个共同反射体与两个实体分量

[两分量构造导读](docs/two-components.md)汇总了同一束平面波下的[单反射体构造](notes/reassessment-149/screen-1006.md)、[特定数据的最少分量数](notes/reassessment-149/gap-1036.md)与[内部复核](notes/reassessment-149/restart-1068.md)。每组外域连通，实体各有两个分量。该候选证明尚待外部同行核查，一般连通问题仍然开放。

## 按研究目的阅读

| 阅读目的 | 推荐入口 | 需要关注的条件 |
| --- | --- | --- |
| 审查凸体证明 | [论文 PDF](output/pdf/convex-single-wave.pdf) · [分步导读](docs/proof-guide.md) | 两件均为光滑凸体。允许零主曲率。只知道一件凸时仍需额外论证。 |
| 理解共轴与旋转对称性 | [共轴论文沿革](papers/coaxial/README.md) · [第 673 轮](notes/reassessment-149/mixed-673.md) | 一件旋转对称且入射不平行其轴时，稿件允许另一件为任意合法光滑体。沿轴入射另查条件。 |
| 寻找非凸推广 | [第 650 轮](notes/reassessment-149/slope-650.md) · [第 651 轮](notes/reassessment-149/patch-651.md) · [第 777 轮](notes/reassessment-149/radial-777.md) | 分别核对倾角、横交几何、径向斜率和间距条件。 |
| 检查反例的物理条件 | [第 633 轮](notes/reassessment-149/reverse-633.md) · [第 637 轮](notes/reassessment-149/modulus-637.md) | 通量反号或双壁单位模都不足以给出同一束平面波的完整反例。 |
| 只限制交集和隐藏口袋 | [固定对主稿](notes/reassessment-149/fold-1494.md) · [复核和区间验证](notes/reassessment-149/decision-1494.md) | 分情形结论允许两件都很大，须检查隐藏的有界公共流体分支。 |
| 继续一般情形 | [全局重审](notes/reassessment-149/strategy-1502.md) · [接管页](CURRENT_STATE.md) | 严格嵌套需处理完整夹层法导匹配。互不包含需处理公共场向两侧的同时延拓。 |

## 如何判断证据强度

论文和笔记记录了有 AI 参与的纸笔推导，仍待独立同行核验。[Lean 源码](InverseScattering/) 和 [运算记录](experiments/devcloud/README.md) 只支持相应的具体步骤。阅读历史结论时请继续检查后续修正。

本仓库是独立备份，原研究工作区可能已有更新。保存了[第 1538 轮快照清单](docs/snapshot-20261224.sha256)和[第 1541 轮增量清单](docs/delta-r1541.sha256)，校验方法见[恢复说明](docs/verification.md)。第 821 轮的原始文件见 [snapshot-r821](https://github.com/JYuhao88/inverse-scattering/tree/snapshot-r821)。截至第 821 轮的历史检查点另存于 [archive/checkpoints](https://github.com/JYuhao88/inverse-scattering/tree/archive/checkpoints)。恢复时请使用全新目录。
