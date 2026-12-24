# 三维单平面波反散射唯一性

[English](README.md) · [原始问题](experiments/danus/single-wave-uniqueness/PROBLEM.md) · [证明导读](docs/proof-guide.md) · [论文目录](docs/papers.md) · [研究历史](docs/history.md) · [验证与恢复](docs/verification.md)

**截至第 1537 轮，2026 年 12 月 24 日。一般情形仍未解决。**

给定任意波数 $k>0$ 和入射方向 $d$，用同一束平面波照射两个三维声软障碍物。两者均有界、连通、边界光滑且外域连通。如果所有观测方向上的复远场相同，两个障碍物是否一定相同？

一个满足全部条件的反例即可否定命题。对事先固定的两个候选体，证明几乎每个方向能区分它们，仍留下特定方向恰好同测的可能。

[最新登记](notes/reassessment-149/decision-1537.md) · [研究地图](RESEARCH_MAP.md) · [关键结果](KEY_RESULTS.md) · [未决问题](OPEN_GAPS.md) · [快照范围及在研稿](docs/verification.md)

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

本仓库是独立备份，原研究工作区可能已有更新。本次发布的[文件校验清单](docs/snapshot-20261224.sha256)与历史版本分别保存。第 821 轮的原始文件见 [snapshot-r821](https://github.com/JYuhao88/inverse-scattering/tree/snapshot-r821)。截至第 821 轮的历史检查点另存于 [archive/checkpoints](https://github.com/JYuhao88/inverse-scattering/tree/archive/checkpoints)。恢复时请使用全新目录。
