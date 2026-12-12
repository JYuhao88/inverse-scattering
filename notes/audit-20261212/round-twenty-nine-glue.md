# 第二十九轮　真实重叠、封闭空腔和多体共同交集

[上一轮单体界](round-twenty-eight-balanced.md) · [上轮逐点势](round-twenty-eight-screen.md) · [本轮报告](round-twenty-nine.md)

## 1　主定理和几何集合

设 \(D_i\) 是有限个三维非空有界连通光滑域，每个 \(X_i=\mathbb R^3\setminus\bar D_i\) 连通。固定 \(k>0\)、实单位 \(d\)，入射 \(e^{ikd\cdot x}\)，各体声软总场 \(u_i\) 在壁上为零，散射修正出射。假定全观测方向的复远场相同，且至少有两个不同的实体。以下采用缩放坐标 \(x\mapsto kx\)，因此波数一，容量为原牛顿容量乘 \(k\)，球容量等于半径。

- \(G\) 为全部闭实体之外的无界连通分支，\(H=\mathbb R^3\setminus G\) 是填充体。
- 对每一对 \(X_i,X_j\)，取 \(X_i\cap X_j\) 的全部有界连通分支，将所有这些开集并起来记为 \(P\)。已经知道该对两场在某分支上相等时，可从待取并列表中删去该分支。删除不是必需的。
- 定义 \(K=(\bigcap_i\bar D_i)\cup\bar P\)，\(c=\operatorname{cap} K\)，\(R=(3|P|/(4\pi))^{1/3}\)。\(K\) 与 \(H\) 一般不同。

有下列严格界
\[
          c>12/25,\qquad
          P=\varnothing\ \Longrightarrow\ c>27/50.                      \tag{1}
\]
当 \(R<\sqrt2\) 时还有
\[
 \frac1c < 1.4551+\frac{1.7438}{3.958}+
    1.29\,\frac{R^3/(3\cdot3.958)+R^2/2}{1-R^2/2}.                       \tag{2}
\]

所以任意两个凸体即使各自非常大，也须使实际闭交集的无量纲容量超过 \(27/50\) 才可能同测。事实上在两闭凸体外一点分别作严格分离，沿同时垂直于两分离法向的一条射线到无穷远即可。一般光滑非凸体仍需计算 \(P\)。[既有反模型](../pocket-capacity-unbounded-ratio.md)说明不能仅由裸交集容量控制空腔容量。旧的[无空腔结果](../matched-intersection-capacity.md)给 \(1/4\)，[任意空腔结果](../arbitrary-pocket-capacity-gap.md)给两体 \(1/10\)。本轮允许所有相对几何、任意谱重数和任意有限多体，(2) 中没有乘上局部分支数。

[两体完整证明 9d64e543f9821633](../../experiments/danus/signed-runs/round29-glue/9d64e543f9821633.md) · [核验 884228995cfed53b](../../experiments/danus/signed-runs/round29-glue/verification.json) · [多体及局部势 7eca3fedcb77add3](../../experiments/danus/signed-runs/round29-many/7eca3fedcb77add3.md) · [核验 02bf0163ce8ebfa1](../../experiments/danus/signed-runs/round29-many/verification.json)

## 2　怎样补零才能保住正性

只看两体且保留全部空腔时，设 \(\widetilde u_i\) 为物理场向实体内补零，\(u_G\) 为公共场向 \(G\) 外补零。取
\[
   U=\widetilde u_1+\widetilde u_2-u_G,\qquad
   f=|\widetilde u_1|+|\widetilde u_2|-|u_G| .
\]
在空腔里 \(f\) 是两个模的和，可能严格大于 \(|U|\)。若直接对 \(|U|\) 做 Kato 估计，在某个空腔壁上可能只有一场为零，法导跳跃对另一场的投影没有所需符号。

多体统一定义如下。在点 \(x\)，只取 \(x\in X_i\) 的各个解。把在 \(x\) 附近相等的解算作同一支，每支各取一次，\(U\) 是值的和，\(f\) 是模的和。仅在一点取相同值不能合并。所有支缺席时取零。由 Rellich 和延拓，\(G\) 中只有一支，\(P\) 外至多一支。因此 \(f\ge|U|\) 且在 \(P\) 外有等号。趋向 \(\partial H\) 时至少一张壁达到零，所有仍然有定义的场由公共外域延拓取到同一极限。故 \(U=f=0\) 于 \(\partial H\)。

两函数局部 Lipschitz。在任一点取小球，使已有指标在球内始终存在。它们的分组不变，由解析延拓可知。新出现的任何指标在原点处均在其自身闭实体上，其解的模至多为到原点距离乘局部梯度界。若并入已有组，则不产生额外项。由有限性得各紧集上一致的逐点上斜率界，沿线段用一维右上导数比较即得 Lipschitz 界。

记 \(\mathcal L=\Delta+1\)。核心是对每个单位复数 \(\gamma\)
\[
              \mathcal L(f+\Re(\gamma U))\ge0                            \tag{3}
\]
在全空间分布意义成立。

1. 每个单解 \(w\) 的 \(p_\gamma(w)=|w|+\Re(\gamma w)\) 是非负次解。模项可用 \(\sqrt{|w|^2+\epsilon^2}-\epsilon\) 作光滑逼近。
2. 连续非负次解在某开集外连续延零后仍是次解。取在 \(\epsilon\) 以下为零、斜率介于零和一、在 \(2\epsilon\) 以上斜率一的光滑凸截断。先在内部局部做卷积，链式法则给新次解误差至多 \(2\epsilon\)。截断在新增各点的邻域恒零，令 \(\epsilon\downarrow0\) 即证。无须对接缝赋予光滑结构。
3. 在有固定常驻指标的开球上扣掉它们各不同支的贡献。对尚未列为常驻的指标数归纳。只要有额外指标存在，就取更小开球使该指标也常驻。原余项在小球内等于该新增贡献和归纳余项之和，若与已有支相同则新增贡献取零。其余点的原余项为零，应用第 2 步。初始常驻列表为空，即得 (3)。

由相反相位得到 \(\rho=\mathcal LU\) 为复测度，再取可数稠密相位比较 Radon–Nikodym 导数得 \(|\rho|\le\mathcal L f\)。在 \(K\) 外每一点都有一个物理解在小球内代表 \(U\)，故 \(\rho\) 支于 \(K\)。置 \(\mu=|\rho|/(4\pi),S=\mu(\mathbb R^3),N(x)=|x|^{-1},Q=N*\mu\)。以半径 \(r\) 球上为一的光滑截断测试 (3)，梯度有界给 \(\mu(B_r)=O(r^2)\) 一致成立。二分环估计即得牛顿势连续且能量有限。

## 3　空腔的代价按总体积控制

令 \(\alpha=d\rho/d|\rho|\)。由出射唯一性
\[
 U(x)=e^{id\cdot x}-\int \frac{e^{i|x-z|}}{|x-z|}\alpha(z)\,d\mu(z).
\]
所以 \(F=1+Q\ge|U|\)，并有 \(Q\ge1\) 于 \(\partial H\) 及整个 \(H\)。选任一非空的 \(\operatorname{int}H\setminus\bar D_i\)。其上物理场 \(u_i\) 的实虚部独立，取适合的旋转实部使其变号，分别用正负域 Faber–Krahn 界。按[上轮第 1 节](round-twenty-eight-balanced.md)以内逼近及等容量不等式得 \(S\ge 2^{1/3}\pi>3.958\)。此处的体积下界用的是实际物理场，不能将 \(U\) 在空腔里当成它。设 \(\nu=\mu/S\)，则 \(1/c\le\mathbb E_{\nu\times\nu}N(y-z)<\infty\)。

定义
\[
        Tw(x)=\frac1{4\pi}\int_P \frac{w(y)}{|x-y|}\,dy .
\]
有 \(f\le F+Tf\)。在 \(P\) 外这来自 \(f=|U|\)。在 \(P\) 内 \(\Delta(f-F-Tf)\ge0\)，边界值非正，应用次调和最大值原理。对任意 \(z\)，核在 \(P\) 上的积分至多为半径 \(R\) 球的中心值 \(2\pi R^2\)。积分换序得
\[
 \int_P f\le |P|+2\pi R^2 S+\frac{R^2}{2}\int_P f .
\]
因此误差与空腔内的不同解支数无关。

在[配平径向核](round-twenty-eight-balanced.md)中取 \(b=1/\sqrt2,\theta=L/\sqrt2\in(0,\pi/\sqrt2)\)，\(m=\theta/\sin\theta,\ a=2m-1\)，
\[
 g(r)=\mathbf 1_{r<L}\frac{\sin(\theta-br)}{r\sin\theta},\qquad
 \eta=\frac{g\,dx}{8\pi}+m\sigma_L ,
\]
其中 \(\sigma_L\) 是半径 \(L\) 球面的概率测度。用 \(\mathcal Lf\ge4\pi\mu\) 及 \(f\le1+Q+Tf\) 得
\[
        f+g*\mu\le \eta*f,\qquad
        f+Q\le a+2m B_L Q+\eta*Tf,                                    \tag{4}
\]
\(B_L\) 是平移球面平均。取 \(\theta=4/3\)，牛顿球壳公式给
\[
         \sup N*\eta=2m/L-b\cot\theta<1.29 .
\]
式 (4) 对 \(\nu\) 平均并除以 \(S\)，左边丢去 \(f\)，右边用 \(B_LQ\le S/L\)。故
\[
      1/c\le 2m/L+a/S+1.29\,\frac{\int_P f}{4\pi S}.
\]
得 (2)。因 \(R\le c\)，若 \(c\le12/25\)，右侧以 \(R=12/25\) 代入小于 \(25/12\)，矛盾。若 \(P\) 为空，则 (4) 第一式右侧直接用 \(|U|\)，恢复上轮同一概率的点对相位损失，给 \(27/50\)。没有要求载体 \(K\) 有规则边界。

## 4　不限制总容量的局部必要条件

若某个非零正有限紧支测度的牛顿势 \(W\) 在 \(K\) 满足
\[
                W\ge a+2m B_LW+\eta*TW ,
\]
则 \(W\ge1\) 于**整个** \(H\)。令 \(M=\max_K(f+Q)/W\)，分母无穷处取零。下半连续性保证最大值存在。若 \(M>1\)，因 \(Q\) 在 \(K\) 外调和，势比较得 \(Q\le MW\) 于全空间。在 \(P\) 上 \(f\le MW\)，所以 (4) 在最大点推出 \(MW\le a+M(W-a)<MW\)。故 \(M\le1\)，证毕。

亦可取牛顿势 \(V\ge1\) 于 \(K\)，令
\[
 J=\sup B_L V,\qquad \gamma=\sup_x\frac1{4\pi}\int_P(N*\eta)(x-y)\,dy.
\]
则同测要求
\[
                   \left(2m+a\frac{L+\sin L}{2\sin L}\right)J+\gamma\ge1 .
\]
确实 \(D=\max_K(f+Q),B=\sup B_L Q\) 满足 \(B\le DJ,\ D\le a+2mB+\gamma D\)。[球面比例论证](round-twenty-eight-screen.md)在真实差异域中给 \(B\ge 2\sin L/(L+\sin L)\)，消元即得。这里若 \(\gamma\ge1\) 条件自动成立。仅当给定候选的几何或外部资料能违反这些不等式时才产生排除。

[Lean 标量部分](../../InverseScattering/PocketNodalCost.lean)核对了 \(12/25\) 和局部消元。整个解支归纳、PDE、容量及几何比较尚未形式化。
