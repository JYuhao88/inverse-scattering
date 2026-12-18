# 三维单平面波反散射唯一性

[English](README.md) · [原始问题](experiments/danus/single-wave-uniqueness/PROBLEM.md) · [证明导读](docs/proof-guide.md) · [论文目录](docs/papers.md) · [研究历史](docs/history.md) · [验证与恢复](docs/verification.md)

**第 821 轮快照，2026 年 12 月 18 日。一般情形仍未解决。**

给定任意波数 $k>0$ 和入射方向 $d$，用同一束平面波照射两个三维声软障碍物。两者均有界、连通、边界光滑且外域连通。如果所有观测方向上的复远场相同，两个障碍物是否一定相同？

一个满足全部条件的反例即可否定命题。对事先固定的两个候选体，证明几乎每个方向能区分它们，仍留下特定方向恰好同测的可能。

## 按研究目的阅读

| 阅读目的 | 推荐入口 | 需要关注的条件 |
| --- | --- | --- |
| 审查凸体证明 | [论文 PDF](output/pdf/convex-single-wave.pdf) · [分步导读](docs/proof-guide.md) | 两件均为光滑凸体。允许零主曲率。只知道一件凸时仍需额外论证。 |
| 理解共轴与旋转对称性 | [共轴论文沿革](papers/coaxial/README.md) · [第 673 轮](notes/reassessment-149/mixed-673.md) | 一件旋转对称且入射不平行其轴时，稿件允许另一件为任意合法光滑体。沿轴入射另查条件。 |
| 寻找非凸推广 | [第 650 轮](notes/reassessment-149/slope-650.md) · [第 651 轮](notes/reassessment-149/patch-651.md) · [第 777 轮](notes/reassessment-149/radial-777.md) | 分别核对倾角、横交几何、径向斜率和间距条件。 |
| 检查反例的物理条件 | [第 633 轮](notes/reassessment-149/reverse-633.md) · [第 637 轮](notes/reassessment-149/modulus-637.md) | 通量反号或双壁单位模都不足以给出同一束平面波的完整反例。 |
| 继续一般情形 | [第 820 轮全面重审](notes/reassessment-149/strategy-820.md) · [第 821 轮交接](CURRENT_STATE.md) | 严格嵌套需处理完整夹层法导匹配。互不包含需处理公共场向两侧的同时延拓。 |

## 如何判断证据强度

论文和笔记记录了有 AI 参与的纸笔推导，仍待独立同行核验。[Lean 源码](InverseScattering/) 和 [运算记录](experiments/devcloud/README.md) 只支持相应的具体步骤。阅读历史结论时请继续检查后续修正。

本仓库是独立备份，原研究工作区可能已有更新。原始文件见 [snapshot-r821](https://github.com/JYuhao88/inverse-scattering/tree/snapshot-r821)。此前保存在 Git 元数据目录中的逐轮文件另存于 [archive/checkpoints](https://github.com/JYuhao88/inverse-scattering/tree/archive/checkpoints)。恢复时请使用全新目录。
