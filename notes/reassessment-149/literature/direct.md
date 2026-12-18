# 1　单波逆障碍问题，原文与争议

[分级与总图](README.md) · [旧编年表](../../history.md) · [共轴稿的既有比对](../../../papers/coaxial/literature.md)。页码默认所链 PDF 文件页，期刊印页另标。下列诊断针对具体推理，未断言问题的答案或穷尽了后续修订。

## 一　哪些量词可以迁移

**D1 · P. Stefanov, G. Uhlmann (2004), [Local Uniqueness for the Fixed Energy Fixed Angle Inverse Problem in Obstacle Scattering](https://www.math.purdue.edu/~stefanop/publications/obst.pdf#page=2)，Thm 1 页 2，[DOI](https://doi.org/10.1090/S0002-9939-03-07363-5)，迁。** 固定 \(k,d\)，两件均在 \(O_-\subset O_j\subset O_+\) 内外夹逼的障碍物类中，若 \(|O_+\setminus O_-|<\omega_n k^{-n}\)，同远场推出相同。先取无界公共外域再找有限体积零迹室。对本题，外容器外域连通使每个差室包含于夹逼层，按[截断证明](../filters.md)和三维 Faber–Krahn 甚至有单模下界 \(|C|\ge4\pi^4/(3k^3)\)。能排除靠近对角线的反例列。它允许远离对角线的孤立二重点，微分单射也不提供全局单射。

**D2 · M. Ikehata，作者稿署 2012，arXiv 2019，[On uniqueness in the inverse obstacle problem via the positive supersolutions of the Helmholtz equation](https://arxiv.org/pdf/1912.05139#page=3)，Thm 1.2 页 3，证。** 已知连通开容器 \(\Omega\) 内有正的 \(C^2\) 函数 \(v\)，满足 \((\Delta+k_0^2)v\le0\)，对 \(k\le k_0\) 的固定单波作唯一性判断。这里采用保守的迁移条件 \(C\Subset\Omega\) 对每个待测室成立，不把外容器的孔自动填入 \(\Omega\)。在室上用商 \(w/v\) 测试，能量给 \(\nabla(w/v)=0\)，零迹使 \(w=0\)。这沿 Colton–Sleeman 至 Gintides 的小域法发展。大型共振室不允许这样的比较函数。[相位新检验](nodes-phase.md)先用实际场造势，再测试是否有室。

**D3 · G. Alessandrini, L. Rondi (2005)，[Determining a sound-soft polyhedral scatterer by a single far-field measurement](https://arxiv.org/pdf/math/0307004#page=3)，Thms 2.2、2.4 页 3，及 [Corrigendum](https://arxiv.org/pdf/math/0601406#page=2) (2006)，Lemma 2 页 2，证。** 在文中多面体散射体类，固定 \(k,\omega\) 的单远场唯一。外域零集不含平开片，证明借平面反射把有界零片推向远区。原 Prop 3.2 关于正则节点和邻接的环节须看勘误，用一实解的临界零集余维及避集连通性修正。能借的是在正则弧上过界、避开奇点的选择。一般曲面缺等距反射，绕圈还可能走到另一支。局部解析双零面本身可由 Cauchy 问题造出。

**D4 · C. Borges, J. Lai (2020)，[Inverse scattering reconstruction of a three dimensional sound-soft axis-symmetric impenetrable object](https://arxiv.org/pdf/2005.01541#page=6)，Thm 3.1 页 6，迁。** 共轴旋转体，入射方向不平行共同轴，包围球散射迹相等。作者用角模态独立。对本题更短的复证是同时旋转两件后原来一个匹配方向变成整个纬圈，违反[有限维注入](../filters.md)。只从无界分支开始，不把原文中联合补集全域的等场读到口袋里。平行方向轨道是一个点，只有局部共轴带亦不能旋转整个实验。此二者才是共轴稿值得单独核查处。

**D5 · Hongyu Liu (2024)，[Solving Schiffer’s problem in inverse scattering theory almost surely](https://arxiv.org/pdf/2408.10132#page=3)，Thm 2.1 页 3，迁。** 两件先固定且不同，波数取自有限正区间，方向取自球面，通常连续随机取样几乎必能区别。对本题逐室重推，匹配波数必须落在一个固定有界室的离散谱开方，固定波数的方向至多有完整重数那么多。任一参数按绝对连续分布抽取均有相应零测结论。不能对不可数多障碍物对同时取交，亦不能从离散性推出空集。一个孤立匹配方向可通过所有这些检验。

**D6 · T. Liimatainen, Y.-H. Lin, P. Ola (2026)，[A Schiffer-type inverse obstacle problem for the planar Schrödinger equation with a single measurement](https://arxiv.org/pdf/2610.12206#page=4)，Thm 1.2、Remark 1.4 页 4，定，抽读 Thm 4.1 页 13。** 光滑有界平面域，可容许内障碍，实 \(C^{1,\alpha}\) 势且零非 Dirichlet 本征值。每个给定对可选非零外边值 \(f\) 使一次 DN 比较足够，构造可依赖两件的复几何光学解。可迁移“选见证函数”到对偶测试一侧。若把试探函数当成新物理输入，就丢掉固定点质量。非局部层也可区别其他输入而保留指定输入。

**D7 · S. Wang, J. Liu (2026)，[Equivalent-Medium Approach to Inverse Obstacle Scattering with a Single Incident Wave](https://arxiv.org/pdf/2612.07683#page=7)，Lemma 3.1、Thm 3.1 页 7–9，证，仅此两处。** 二维介质对比度的填充支撑与障碍物，同一非平凡远场要求相交。加强到逐个分支时还要求公共外域连通、相应入射为非零整解，声软分支上 \(k^2\) 非 Dirichlet 谱值。由分离时拼接整出射解或在遗漏分支形成内本征函数反证。可复用填充顺序，不能以此排除重谱或把介质实现替换为另一真壁。[有限秩模型](operators.md)保留相交仍同测。这次核查把共轴文献表中仅摘要级的一项推进到正文，未核验该文全部介质存在性。

**D8 · H. Diao, H. Liu, L. Tao (2026)，[Stably Determining a Generalised Impedance Obstacle from a Single Far-Field Pattern](https://arxiv.org/pdf/2604.12835#page=6)，摘及页 6 讨论。** 多胞体、广义阻抗、公开平片上的人造测试域与首项。只作线索，未核全定理常数。曲壁弯曲误差及首项能否非零是额外任务，不能据引言宣称稳定性已经迁移。

## 二　争议链，按实际推理分类

**R0 · A. G. Ramm (2005)，[Uniqueness of the solution to inverse obstacle scattering problem](https://www.math.ksu.edu/~ramm/papers/487.pdf#page=2)，Thm 1 文件页 2，证。** 定理另假设严格凸、\(C^2\) 且边界不是解析集。利用嵌套时外壁是内场零集及接触分析。文中 Case 2.2 从非严格包含到有公共弧不由凸性推出，内切球已说明这一几何步骤不够。即使要例子有非解析处也可在两球远离切点处分别作小光滑紧支撑凸性保持扰动。它们并非同测例。这里用[独立接触复核](../../audit-20261212/high2.md)的光滑有限消失阶论证，不把该文提升到一般定理。

**R1 · 同作者 (2016)，[Uniqueness of the solution to inverse obstacle scattering with non-over-determined data](https://math.k-state.edu/~ramm/papers/661j.pdf#page=3)，Thm 1 印页 82、Lemma 4 页 83–84。R2 · (2024)，[Inverse obstacle scattering with non-overdetermined data](https://www.technoskypub.com/wp-content/uploads/2024/09/5-P5-DOI-V7N3-Inverse-obstacle-scattering-1.pdf#page=2)，Thm 1 印页 265，[DOI](https://doi.org/10.62072/acm.2024.070305)。审，限提升步骤。** 两文声称一次即足够。R1 的所有入射版本能在源变量上用 Rellich，固定入射那段不能作为其特例。R2 的 (2.2)–(2.3) 到 (2.4) 同样缺整球控制。更强的单步反检如下，令 \(\Phi=e^{ik|x|}/(4\pi|x|)\)，
\[
              H(x,y)=\partial_1\Phi(x)\,\partial_1\Phi(y).
\]
这是外球外对称、两变量各自出射且解析的核。对 \(y=-te_3+\eta\) 而 \(\eta\) 在固定有界集有 \(O(t^{-2})\)，源远幅在其他方向可非零。即使增加核的对称性也救不了这个推断。它不代表两个实体 Green 核之差。修补需要从**真实边界**把这一列提升为其他方向，单靠双变量解析性没有这种延拓。

**R3 · (2018)，[A uniqueness theorem for inverse scattering problem with non-over-determined data](https://www.math.ksu.edu/~ramm/papers/680j.pdf#page=3)，Thm 1 页 2、(5)–(9) 页 3–4。R4 · [Uniqueness theorem for inverse obstacle scattering](https://www.math.ksu.edu/~ramm/papers/697.pdf#page=2)，作者稿，年份未核，Thm 1 页 1、式 (4) 后页 2。审，限跨壁步骤。** 两种写法同样把外壁单层势的外支延拓同它的内支相认。真实延拓的量 \(u_0-u_I\) 在夹层可定义，直接积分所得内支为 \(u_0\)，跳跃恰由法导给出。独立反检，令 \(f=j_0(k|x|)\)，半径 \(\pi/k,2\pi/k\) 的球上均取零。由 Green 公式各球的 \(S^+\partial_\nu f\) 球内是 \(f\)，球外为零，外部相等的两层势进入夹层后不同。这是精确的平滑 Herglotz 入射模型。它否定仅由单层表示和解析性推出的跨壁恒等，未否定行波原命题。要补证的正是外法导能否同时成为夹层与外域的真迹。

**W · Genqian Liu (2016，2021 v8)，[Uniqueness of scatterer in inverse acoustic obstacle scattering with a single incident plane wave](https://arxiv.org/abs/1610.03237)，撤稿声明。** 只核作者明示证明有缺口及版本状态，未取得可据以恢复的更正定理。与 D5 的作者和命题均不同。上述 R1–R4 是本项目对具体步骤的分析，不是对期刊撤稿状态的推断。

## 三　基线

**D0 · D. Colton, R. Kress (2009)，[Inverse scattering](https://num.math.uni-goettingen.de/bibi/preprintserie/preprints/kress/colton-kress-2009.pdf#page=20)，Thm 3.1 文件页 20，证。** 固定波数，声软外问题，所有入射的远幅相等能判同，利用整族数据可比较点源。页 21 另述单方向已知容器球 \(kR<4.49\)，勿将它的结论接到无尺度输入。D4 用共同群作用生成无限独立输入，R1 的固定入射并无这一步。

**补充索引。** 定理名 Schiffer 在这里指声软逆障碍问题。有关内部常边值及零法导的 Schiffer 问题见[分岔地图 §3](bifurcation.md)，将其导数当成匹配模态时必须另验该文 §1。
