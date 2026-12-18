# 第 149 轮文献地图

2026-12-16 · [重审报告](../README.md) · [交接](../../../CURRENT_STATE.md) · [旧文献编年](../../history.md) · [全项目索引](../../audit-20261212/README.md) · [反模型对照](../models.md)

## 从所需引理反查

| 调研域 | 核心原文和本次判断 | 要补的一步 |
|---|---|---|
| 1 单测量 | [D0–D8 与争议链](direct.md)。一般位置、局部夹逼、群轨道、可选输入、真实全称分开 | 固定孤立点的排除不能由一般位置推出 |
| 2 零面 | [N1–N3，S1–S2](nodes-phase.md)。零集包含才可取解析商，节点谱流须区分重根 | 把正则片接到全局，而不人为合并不同实节点 |
| 3 自由边界 | [§3.1–3.6](bifurcation.md)。Schiffer 内谱、Serrin 双壁、求积域 | 两实相必须给同一实际外法导，导数模族受 §1 阻断 |
| 4 算子 | [O1–O6](operators.md)。内外对偶、单调性、奇异 Herglotz、介质散射 | 从核中辨别原子，再用真空局部 PDE 排除原子 |
| 5 相位及拓扑 | [定理 A、B 及命题 C、文献 P](nodes-phase.md) | 有界回归区与能成为真壁的零面间还隔着闭合、光滑和拓扑 |
| 6 复分析 | [H1–H6](analysis.md)。反射、复几何光学、定量 Runge、解析波前、紧支 Fourier、局部化波 | 一壳缺径向信息。寻找两壁法导特有的不消失首项 |
| 7 分岔与计算 | [§§2–4](bifurcation.md)。实际形状解析性、有限块加无穷尾、离散参数回收 | 保持实几何、正壁距与全尾控制，或证明它们不相容 |
| 8 跨领域 | [A1–A3](analysis.md)。稀疏插值、函数超越、球堆积的 Fourier 插值 | 秩逼出原子已有迁移。有限谱方法仍缺出射连续项 |

**证据口径。** 1 题（仅题录），2 摘（摘要或引言），3 定（核具体陈述），4 证（读关键证明），5 审（独立审查所标推理，可得负面结论），6 迁（写出本题所用特例的证明）。同一文献可逐条分级。第 6 级不表示整篇已复证。将论文原有结论、项目推导和猜想分开。页码以各页开头说明为准。新稿与旧稿定理号可能不同。

## 检索链与不确定性

以公开 arXiv 题录和 PDF、作者本校网页、期刊、机构论文库为主，交叉查题名、定理和引用修正。不对外提供项目源稿。可按以下路径续查。

1. Schiffer / fixed energy fixed angle / one far-field pattern / lifting lemma / non-over-determined data。从 Colton–Kress 的标准证明回查固定入射改写，从 Alessandrini–Rondi 追到单独勘误，从早期 Ramm 检到两类不同断点，另查 2024 almost surely 及 2026 planar Schrödinger、ATD、equivalent medium。
2. Common nodal set / division / boundary Harnack / ground state transform / spectral flow / Bohmian completeness。由调和商到退化权估计，再回到奇点和流的终止问题。对更一般拓扑、极小曲面和涡结，未找到能强制真双壁闭合或排除的可用定理。
3. Pompeiu / Schiffer conjecture / annular bifurcation / quadrature domain / shape analyticity。跟至近期预印本的具体版本，追查解析验证中有限块、尾算子和几何验证分别依赖什么。内部过定问题的进展没有自动解答外散射。
4. Inside-outside duality / localized waves / monotonicity / distributional Herglotz / transmission eigenvalues / Heisenberg uniqueness pair / sparse moment problem。把每个结论在光滑密度、点质量、改变介质三个测试下重读。查验失败项见 H6 和分岔 §3.8。
5. 不声称穷尽检索或首创。专著的基础引理与项目既有引用按 [旧核验索引](../../audit-20261212/README.md) 复用，未重新通读整本。尚需核查同时局部化的完整证明、复曲壁驻相的非抵消条件和更新版本的勘误。新增条目必须写清它**改变了哪条箭头**，仅有关联的题名不升级为引理。

[第 157 轮补查 A4–6](transfer-157.md)　无原子核的连续单位相位与实条带下界，未消除纯原子。
