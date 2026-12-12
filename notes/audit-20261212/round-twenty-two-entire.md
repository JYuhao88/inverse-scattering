# 第二十二轮　排除所有整场，进而排除任意重数的非零微分稳定核

[本轮报告](round-twenty-two.md) · [全方位接触](round-twenty-two-access.md) · [无增长时的掠切](round-twenty-two-width.md) · [早期微分稳定核](differential-core.md)

[修订事实 bc2673f9df49b3ea](../../experiments/danus/signed-runs/round22-entire/bc2673f9df49b3ea.md) · [审稿 5b02cd57a5541aec](../../experiments/danus/signed-runs/round22-entire/verification.json) · [首稿退回 d1d10454a3bcebbd](../../experiments/danus/signed-runs/round22-entire/original/verification.json)

首稿未在命题内定义维数，修订稿已补齐，且把第 4 节的截断分解纳入审稿。以下结论为纸笔推导及独立 AI 核查，未作完整 Lean 形式化。

## 1　量词

令 \(k>0\)。设 \(I,O\) 是三维有界非空连通光滑开体，外域各自连通，\(\bar I\subset O\)，夹层 \(Q=O\setminus\bar I\) 连通。作以下几何假设。

1. \(O\) 凸，\(\partial O\subset S=\{D=0\}\)，其中
   \[
   D(Z)=a(Z\cdot Z)^2+(\ell\cdot Z)(Z\cdot Z)+D_2(Z),\qquad
   \deg D_2\le2
   \]
   是实系数多项式。\(D<0\) 于 \(O\)，实 Hessian 在 \(\bar O\) 上正定，**整个仿射复零面**上 \(\nabla D\ne0\)。
2. \(\partial I\) 不含任何非空的实解析开片。

取 \(V\) 为夹层在 \(k^2\) 处的全部复 Dirichlet 本征空间，不限维数。令
\[
 E=\{S^+_{\partial O}\partial_\nu w|_O:w\in V\},\qquad
 E_0=E,\quad E_{j+1}=\{f\in E_j:\partial_i f\in E_j,\ i=1,2,3\}.
\]
其中 \(\partial_\nu w\) 在外壁取夹层侧迹，法向指向 \(O\) 外。核为 \(e^{ik|x-y|}/(4\pi|x-y|)\)。称 \(\mathcal H_k\) 为定义在全实空间 \(\mathbb R^3\) 的复值 Helmholtz 解，无任何增长限制。则
\[
 \boxed{\quad E\cap\{P|_O:P\in\mathcal H_k\}=\{0\},\qquad
              E_\infty=\bigcap_{j\ge0}E_j=\{0\}.\quad}
\]
写 \(m=\dim_{\mathbb C} V,\ r=\dim_{\mathbb C} E_\infty\)。因此在这组几何下，连 \(m=2,r=1\) 的前提也无法成立。若直接用校准式推出四维非零，将掩盖更早就出现的矛盾。上述结论没有排除一般光滑几何中的 \(r=1\)。

## 2　为什么实方向并非这一步的必需假设

先排除一个非零 \(U\)，它在 \(X_I=\mathbb R^3\setminus\bar I\) 解 Helmholtz 方程，光滑至 \(\partial I\)，在两壁都为零，并在充分远处是 \(P\in\mathcal H_k\) 加出射修正。这里没有调用此前依赖实方向的增长、传播锥或远场相位论证。

在 \(I\) 的支撑点 \(p\) 用法向 \(n\)，取
\[
 T=\{Z:n\cdot(\Re Z-p)>|\operatorname{proj}_{n^\perp}\Im Z|\}.
\]
先证 \(U\) 可从真实上半空间单值全纯延拓到 \(T\)。

* \(P\) 在任意以零为心的复球上都延拓。取半径超过该复球半径两倍的实球面，用 Green 公式的两种边界层势表示 \(P\)。平方距离的实部严格正，各层势全纯。不同球的表示在真实内球上相等，从而相合。
* 任取 \(\eta>0\)，把 \(U\) 在 \(\bar I\) 附近截断成零，在 \(\eta/2\) 邻域外保留原场。所得函数减 \(P\) 为光滑出射场，其 Helmholtz 源支撑于该邻域。用出射基本解卷积这个源，由全空间出射唯一性得到原修正。在 \(T\) 中两边高度差大于 \(\eta\) 的部分，整个特征圆盘都与源分离，逐源取主根。各 \(\eta\) 的表示在实半空间上一致，因此拼成所需 \(F\)。置 \(G(Z)=\overline{F(\bar Z)}\)。

取 \(\partial I\) 中唯一严格椭圆支撑且 \(D_n(p)>0\) 的开集。由[极值点论证](round-twenty-two-access.md)，此集非空。对其中每个 \(p\)，从实出口出发的[共轭根图](round-twenty-two-access.md)只使用 \(T\) 的全纯性和实零片。中间根的高度余量正是 \(s>0\)，所以结论仍给出每个单位切向 \(t\) 的可达根 \(Z=p+c(n+i t)\)，\(\Re c>0\)。根所在的复分支包含实零面开片。

端点相对于 \(\bar I\) 都是普通单触。由[复曲线投影](round-twenty-two-reflect.md)的纯几何部分，所有复特征端点的低端投影均落在可数条光滑实曲线像上。没有用到管域边界处的真实场极限。去掉这些点后，每个方位上都有一个非特征端点，且沿空方向的接触阶数至多二，因为 \(D(p)<0\)。

在每个这样的端点，管域定义函数限制到复零面的微分不为零。两场在该面的局部管域侧为零。横截时用[移位半球](round-twenty-two-carrier.md)，二阶掠切时用[按 \(1,3,2\) 缩放再分别归一](round-twenty-two-width.md)。这两个局部步骤只要求管域全纯解和已知解析零面，均未用到载体最小性。因此 \(F\) 在每个方位均有可去点。按[三圆传递和整圈均值](round-twenty-two-carrier.md)取相同小正半径，\(U\) 在 \(p\) 实解析延拓。该延拓先在支撑上半球相合，随后在连通局部外侧相合。

例外曲线像的二维面积为零。非零解不能在低壁开片上同时有零 Dirichlet 及 Neumann 迹。故可取上述已延拓点使 \(\partial_\nu U\ne0\)，以适当实相作隐函数，即得 \(\partial I\) 的解析开片，矛盾。

## 3　回到完整本征空间

若 \(P|_O=S^+q\) 于 \(O\) 内，其中 \(q=\partial_\nu w,\ w\in V\)，在 \(Q\) 用 \(w\)，在外域用 \(P-S^+q\)。两侧值迹都是零。沿相同外法向，单层势内减外的法导跳跃为 \(q\)，故外侧法导
\[
 \partial_\nu P-\partial_\nu^+ S^+q
 =\partial_\nu^-S^+q-\partial_\nu^+S^+q
 =q
\]
恰等于夹层侧法导。由分部积分与椭圆正则性，拼成 \(X_I\) 内光滑解，并由实内壁的光滑 Dirichlet 正则性光滑至壁。第 2 节给出该解为零，故 \(w=0,\ P|_O=0\)。

\(E\) 有限维，递减链一次相等就不再改变。若稳定空间非零，三个相互交换的复偏导在其中有共同特征向量，可逐次取非零特征空间。于是某个非零 \(f\) 满足 \(\nabla f=\lambda f\)。在连通 \(O\) 上它等于常数倍 \(e^{\lambda\cdot x}\)，且 \(\lambda\cdot\lambda=-k^2\)。这个函数是整场，矛盾。[既有 Lean 模块](../../InverseScattering/DifferentialCore.lean)覆盖抽象交换算子的共同特征向量及 Helmholtz 特征值关系。没有形式化本篇的全纯延拓和跳跃传递。

**有限阶推论。** 若 \(N=\dim_{\mathbb C}E>0\)，则 \(N\le m\)，且链在到达零以前每步都严格降维，故 \(E_N=0\)。任选 \(B\Subset O\) 为非空开球，\(E|_B\) 是 \(L^2(B)\) 中的有限维闭空间，记正交投影为 \(\Pi_B\)。则对该固定几何与频率存在 \(c_B>0\)，使每个 \(f\in E\) 满足
\[
 \sum_{1\le|\alpha|\le N}
 \|(1-\Pi_B)(\partial^\alpha f|_B)\|_{L^2(B)}^2
       \ \ge\ c_B\|f\|_{L^2(B)}^2 .
\]
确实，左边为零则每阶导数在 \(B\) 上与 \(E\) 的某个元素相等，由 Helmholtz 唯一延拓在 \(O\) 上也相等。递归定义给 \(f\in E_N\)，故单位球面上无零点。有限维紧性给正下界。这里的 \(c_B\) 随整个几何和频率变化，并非校准四维型的最大值。此推论是核心为零后的直接应用，未单独送审。

原题的等远场若发生，\(U_I\) 在 \(\partial O\) 的零迹由 Rellich 和外域延拓得到。它在无穷远有指定平面波及出射修正，且不恒为零，已由第 2 节直接排除。

## 4　补充　外域分解本身也可去掉

修订稿将以下截断分解一并纳入审稿。任取光滑至壁的外域 Helmholtz 解 \(U\)，不预设它在无穷远的分解。取光滑截断使 \(X\) 在 \(\bar I\) 邻域为零，远处同 \(U\)。于是 \(g=-(\Delta+k^2)X\) 是光滑紧支撑源。用出射基本解 \(\Phi^+\)，令
\[
                 P=X-\Phi^+*g .
\]
由 \(-(\Delta+k^2)\Phi^+=\delta_0\)，\(P\) 是全空间解。远处 \(U=P+\Phi^+*g\)，卷积项出射。故第 2 节没有引入实质的无穷远限制。此推论仍保留第 1 节几何及完整外域解的要求。单个夹层本征函数未必能穿过外壁继续到整个无界外域。

以下为另附观察。这里的夹层连通也可从几何恢复。凸外体内有沿整个外壁的连通薄领圈，与内体闭包分离。对任意夹层点，在内体的连通外域中取一条通往外体之外的路径，沿路到首次离开外体之前必先遇到这个领圈。因此所有夹层点都能在夹层内到达同一领圈。
