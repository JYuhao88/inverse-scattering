# 6 与 8　复分析、微局部、插值与代数方法

[地图](README.md) · [方向测度的新迁移](../filters.md) · [弱模型](../models.md)

## 6　从观测到解析性的距离

**H1 · A. Fernández-Bertolin, K. Gröchenig, P. Jaming (2017，v2 2019)，[From Heisenberg uniqueness pairs to properties of the Helmholtz and Laplace equations](https://arxiv.org/pdf/1711.05520#page=4)，Thm 2.1 页 4，证。** 取 Dirichlet 子情形，维数至少二，原点内邻域内的同一 Helmholtz 解在过原点的两超平面皆零，角不是 \(\pi\) 的有理倍时解全零。两次奇反射生成稠密转动。迁到光滑横交的齐次调和首项，得到有理角必要条件。不能将反射施于只定义在单侧的场，也不能排合理角的 \(\Im(x+iy)^n\) 首项。若 \(k>0\)，乘 \(e^{ikz}\) 就有实际局部例。须另加出射远幅的全局约束。

**H2 · M. Ikehata (2011)，[Inverse obstacle scattering problems with a single incident wave and the logarithmic differential of the indicator function in the Enclosure Method](https://arxiv.org/pdf/1104.0463#page=3)，Thm 1.1 页 3，证，§2 起页 6。** 二维声硬多边形，方向 \(\omega\) 的支撑点 \(x_0\) 唯一。用给定总场与指数增大的复解组成边界积分，指标最终非零，\(I'/I\to h_D(\omega)+i x_0\cdot\omega^\perp\)。角点展开提供非抵消的首项。可借对数导数消去未知系数，但光滑壁复相驻点不在实支撑点。特别取球面上的常密度，其复 Fourier 变换限制在 \(\zeta\cdot\zeta=k^2\) 上恒为 \(4\pi R^2 j_0(kR)\)，看不见 \(e^{R|\Im\zeta|}\) 的大小。须证明实际法导破坏这类抵消。

**H3 · A. Rüland, M. Salo (2017 预印)，[Quantitative Runge Approximation and Inverse Problems](https://arxiv.org/pdf/1708.06307#page=2)，Thms 2–3 页 2，证。** 有界 Lipschitz \(D_1\Subset D_2\)，夹层连通，实对称一致椭圆散度型算子、系数按页 1 且外域问题零非 Dirichlet 谱值，边控在非空开片。内解误差 \(\epsilon\|h\|_{H^1(D_1)}\) 对应 \(H^{1/2}\) 边控代价至多 \(Ce^{C\epsilon^{-\mu}}\|h\|_{L^2(D_1)}\)，在固定稍大域可延拓时换为多项式和延拓范数。用奇异值截断及对偶定量延拓。可用于构造消去有限个夹层模的测试，不能随意逼近封闭口袋中的独立解，也没有约束新边控等于原平面波。R60–61 的逃逸与 R147 的有限匹配要求另证统一代价和极限域。

**H4 · A. Homan, H. Zhou (2015 预印)，[Injectivity and stability for a generic class of generalized Radon transforms](https://arxiv.org/pdf/1502.06510#page=2)，Thm 1 页 2，定及证明入口。** 解析广义 Radon 变换，Bolker 条件及非零解析权，紧支分布在某一超曲面附近整族变换为零则其解析波前避开该曲面的余法丛。用 Sjöstrand 的复驻相。若能从两件零迹产生一族局部化积分，才可尝试由可见奇性推支撑。单壳 Fourier 核在实有限参数上光滑，缺少径向频率和对应正则关系。因此暂不将此列为主线。

**H5 · [MIT 18.155 Problem Set 4，Paley–Wiener–Schwartz](https://math.mit.edu/~rbm/Problems4.pdf#page=1)，页 1 (1)，题面，无署年。** 对紧支分布，整个 Fourier 变换有指数型及多项式界。这一方向在此可直接由紧支分布的有限阶估计推出。给定 \(\phi\in C_c^\infty\)，非零源 \((\Delta+k^2)\phi\) 的整个变换在整张复特征二次曲面恒零。即使知道复壳也没有恢复源的径向导数。对真壁，补零总场差本身就是这种紧支广义解，不能把紧支性当矛盾。需用两张面荷与外侧法导的**同时**实现。

**H6 · A. Albicker (2023) 博士论文，[Monotonicity methods for inverse scattering problems](https://doi.org/10.5445/IR/1000160690)，[全文入口](https://publikationen.bibliothek.kit.edu/1000160690/151035122)，摘。** 核到摘要、目录，声学混合边界的局部化波见 §§2.3.2、2.4.2 印页 23、42 起，正文定位失败，未核定理。补查目标为同时局部化的有限余维条件是否允许限定奇异入射。当前只用[算子地图 O2](operators.md)的已核版本。

## 8　从其他数学问题借来的三种检验

**A1 · S. Kunis, H. M. Möller, U. von der Ohe (2016，2019 刊)，[Prony’s method on the sphere](https://arxiv.org/pdf/1603.02020#page=4)，[DOI](https://doi.org/10.5802/smai-jcm.53)，Thm 3.3 页 4，证。** 对域上的非空有限点集 \(\Lambda\)，次数 \(n\) 的评价满射则 \(\Lambda=V(I_{n+1}(\Lambda))\)，\(I_j\) 是至多 \(j\) 次的消失多项式。用分次相容项序和标准单项式。反向利用插值秩可先迫使任意测度的支撑有限，再逐点处理。[本轮证明](../filters.md)不要求先知有限支撑，且用出射时间反演补圆截面的秩。换成抽象有限维核，圆上三角多项式使后一步失效。留下的真原子仍须从局部方程排除。

**A2 · J. Ax (1971)，[On Schanuel’s conjectures](https://doi.org/10.2307/1970774)，取 J. Tsimerman [Ax-Schanuel and o-minimality](https://www.math.toronto.edu/~jacobt/ASsketch.pdf#page=1) Thm 1.1 页 1，讲义年份未核。原刊核题录，讲义定，所需特例有[仓库独立证明](../../audit-20261212/round-thirteen-waves.md) §2。** 形式幂级数 \(f_j\) 模常数有理独立，\(f_j,\exp f_j\) 的联合超越次数至少为项数加雅可比秩。对非平面共同零片上的线性相位，微分独立性与域迹留数使指数间至多一个独立关系，得到共同 Laurent 因子。可检验多个匹配方向经时间反演重叠时的无散射入射。限制是有限指数和，普通出射场的连续谱无有限生成假设。镜像平面例使有理独立性失效。

**A3 · H. Cohn, A. Kumar, S. D. Miller, D. Radchenko, M. Viazovska (2019 预印)，[Universal optimality of the E8 and Leech lattices and interpolation formulas](https://arxiv.org/pdf/1902.05438#page=12)，Thm 1.7 页 12，定。** 维 8 或 24 的径向 Schwartz 函数，由自身、Fourier 变换及两者径向导数在 \(\sqrt{2n}\) 上的值决定，起始 \(n=1\) 或 2。模形式构造插值基，未审其整套构造。可借的是先确定真正独立的双侧采样量再寻正性证书。三维固定一壳缺径向采样，H5 已否定一般源的同类推断。候选替代是全空间壁上零迹加无穷远给定原子，以[有限权](../filters.md)检验。不得免费加入频率导数。
