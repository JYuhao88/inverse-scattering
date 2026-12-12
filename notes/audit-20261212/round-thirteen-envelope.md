# 第十三轮　允许参考面变形、开口内形状任意的近球定理

[总报告](round-thirteen.md) · [复方向约束](../../experiments/danus/signed-runs/round13-complex/891fb1447b1c59d7.md) · [实方向与变域约束](../../experiments/danus/signed-runs/round13-moving/bed66ea7a45331c0.md) · [全角区间证书](round-thirteen-annulus.md)

## 1　结论与边界

存在有限整数 \(m_0\ge2\) 和 \(\varepsilon>0\)。以某点为中心，取 \(R>0\) 为长度单位。令 \(\Omega\) 为包含原点的光滑径向图所围成的域，在归一化坐标中写成
\[
 \Gamma=\partial\Omega=\{(1+u(\theta))\theta:\theta\in S^2\},\qquad
                  \|u\|_{C^{m_0}(S^2)}<\varepsilon .
\]
设原题一侧 \(D\subset\Omega\)，存在 \(y\in\Gamma\) 使
\[
      \Gamma\setminus B_\varepsilon(y)\subset\partial D .
\]
这里球半径换回物理单位即 \(\varepsilon R\)。对 \(0<kR\le\pi+\varepsilon\)，**任意指定实单位方向的一束平面波的完整复远场在原题全部竞争体中唯一确定 \(D\)**。也允许用满足 \(z\cdot z=1,\ |\Im z|\le\varepsilon\) 的同一个辅助指数波比较两体。所有物理实验仍只用实方向。两体均为非空有界连通光滑三维声软域，外域各自连通。对手 \(E\) 可任意放置，允许严格包含、相切、横交和高重数共振。所有散射修正均满足 Sommerfeld 条件。

这里有**真实的几何限制**。指定的是一个可变的光滑外包面，要求实际壁覆盖除一个小球外的整张外包面。窗口内及深处的形状、厚度、曲率、拓扑和体积不加统一界。结论包含几乎封闭而体积趋零的壳。仅有 Hausdorff 接近、只知道 \(D\) 落在球内、存在多个相互远离的开口均不足以直接应用。常数由反证法给出，没有计算其可用数值。本证明包含有限区间运算，形式化范围见第 6 节。

## 2　取反例列，先控制远处

平移只给入射乘一个共同非零常数，缩放只改变波数与远场归一化。归一化到 \(R=1\)。若结论不成立，取 \(m_j=j+2,\ \varepsilon_j=1/j\) 的不同匹配对。于是 \(\Gamma_j\to S^2\) 光滑收敛，抽取 \(k_j\to k\le\pi,\ y_j\to y\in S^2,\ z_j=X_j+iY_j\to d\in S^2\)。[第十二轮的复方向界](round-twelve-gap.md)排除 \(k<2\)。选略大于单位球的固定同心球 \(V\Subset W\)，使晚期 \(\overline{\Omega_j}\subset V,\ \lambda_2(W)>\pi^2\)。只用严格第二谱隙。

[真实外域估计](round-thirteen-large.md)对这里的复入射也有效，须补两点。

1. 若 \(N_j=\int_{\partial V}|U_j|\to\infty\)，由固定外域估计，归一化散射修正 \(s_j/N_j\) 在固定外球附近有界。总场和整入射穿球的虚通量各为零，混合项 \(O(N_j)\)，纯散射通量为 \(k_j\|A_j\|^2\)。故归一化远场趋零。这里不在复方向上代入实光学定理。Rellich、平均迹测试和单个实相的正负两部给出两个截断试验函数，与第二间隙矛盾，完全同前。故 \(|s_j|\le C/|x|\) 在固定远区一致成立，补零场适当旋转后的虚部及实部负部在 \(H^1(W)\) 中一致有界。
2. 取固定大半径 \(L\)，使远区修正小于 \(1/3\)。在 \(|x|=L\) 上，入射模至少 \(e^{-k_j |Y_j|L}>1/2\)。沿 \(-Y_j/|Y_j|\) 外射线入射模至少为一，若 \(Y_j=0\) 就取任意方向。先由射线最后交点，再沿球面由第一次接触，得到整个球面不交 \(\bar E_j\)，因为这些点由公共无界外域可达，接触会使 \(U_j\) 为零。若 \(\bar E_j\) 完全在球外，球内去掉 \(\bar D_j\) 的每一点都可沿该体外域行至首次出球，再走球面和自由射线去无穷远。竞争体的总场于是零迹于 \(\partial D_j\)，且在 \(D_j\) 内正则。其实虚部在该域内独立，因任何实关系可延拓至无穷远，沿 \(X_j/|X_j|\) 入射模一且振荡，散射修正衰减。这给 \(W\) 内两个低模态，矛盾。由连通性 \(\bar E_j\) 均在固定大球内。

## 3　最远半径为何至少趋到 2

任取 \(1<b<2\)。若有子列 \(E_j\subset B_b\) 且最远半径小于 \(b\)，记 \(G_j\) 为无界公共外域，\(K_j=\mathbb R^3\setminus G_j\)。则
\[
 Q_j=\operatorname{int}(K_j)\setminus\overline D_j
\]
非空。否则 \(E_j\subset D_j\)，在 \(W\) 中交换大小体重复以下两实相构造立即违反 \(\lambda_2(W)>k_j^2\)。总场 \(U_j\) 在 \(Q_j\) 边界连续为零，按两侧的物理壁和 \(G_j\) 上的等场分别检查即可。每个实相先按 \(\operatorname{sgn}(v)(|v|-\delta)_+\) 截断再磨光，在 \(H^1\) 中收敛，因此属于 \(H^1_0(Q_j)\)。独立性仍由自由射线振荡得到。

对这两实相作 \(L^2\) 正交归一并零延拓到 \(B_b\)，得梯度 Gram 阵为 \(k_j^2 I_2\) 的一对实函数。抽取弱 \(H^1\)、强 \(L^2\) 极限。拉回 \(\Gamma_j\) 上的迹与单位球迹的平方距离，按径向 Cauchy–Schwarz 至多为 \(C\|u_j\|_\infty\) 乘统一梯度能量。固定单位球的迹算子到 \(L^2\) 紧，移动迹支于缩小窗口，故极限在单位球上零迹。极限二维空间的最大 Rayleigh 商不超过 \(\pi^2\)，但它属于
\[
 H^1_0(B_1)\ \oplus\ H^1_0(B_b\setminus\overline B_1).
\]
第一项只有一个简单基态可用。第二项沿半径乘 \(r\) 后用一维 Poincaré，最低商至少为 \(\pi^2/(b-1)^2>\pi^2\)。矛盾。这样得到
\[
         2\le\liminf_j\max_{\bar E_j}|x|\le\limsup_j\max_{\bar E_j}|x|<\infty .
\]
这比仅将两体放入一个第二特征值有间隙的球更强。用到了实际壁的整圈零迹和开口缩小。

## 4　变域极限只允许一列点源

记 \(f_j\) 为 \(D_j\) 的补零物理场在 \(\Gamma_j\) 的迹。与[固定参考面证明](round-thirteen-window.md)相同，适当相位旋转后虚部与实部负部的 \(L^1\) 范数趋零。正部质量由非零的一列远场核和远场一致界控制。下面解释为什么常数可统一。

* 外球处用精确出射 DtN，近壁用光滑径向截断微分同胚拉回固定球壳。体积项按算子范数收敛。外球半径 \(L\) 上的 DtN 乘子为 \(-(l+1)/L+O(1/l)\)，在正紧频带一致，有限阶由实 Wronskian 连续。故 \(H^{1/2}\) 到 \(H^{-1/2}\) 范数连续。极限问题由 Gårding 不等式、紧扰动及出射唯一性可逆，Neumann 级数给出一致逆。椭圆正则性给光滑数据的逐阶局部收敛，含移动壁上的外法向导数。
* 远场差为 \(\int f_j(z)\partial_\nu U_{\Omega_j}(z,-\omega)\,dS/(4\pi)\)。核在窗口趋于球的 \(H(\omega)\)，选一点 \(H\ne0\) 吸收误差即可控制正部。这里 \(-\omega\) 是表示核的变量。取 \(\int f_j\to c\)。对离开 \(y\) 的紧支 \(L^2\) 测试源，令 \(v_j\) 解零迹出射的非齐次问题，在移动壁的窗口附近 \(\partial_\nu v_j\) 的 \(C^1\) 范数受测试源 \(L^2\) 范数控制。双线性 Green 公式将场差配对变为 \(\int f_j\partial_\nu v_j\)。故场差局部 \(L^2\) 有界，对固定外部测试源趋于 \(c\,\partial_\nu v(y)\)，对应极限 \(cP_y\)。离窗边界处用光滑零迹局部估计再升阶。这不要求对开口内几何做任何一致估计。
* 若 \(k<\pi\)，改取 \(\lambda_1(W)>k^2\) 的略大球。用等于一于 \(\bar V\) 附近、在 \(W\) 内紧支的截断 \(\chi\) 测试方程，得到
\[
 \int_W |\nabla(\chi U_j)|^2-k_j^2|\chi U_j|^2
              =\int_W|\nabla\chi|^2|U_j|^2=O(1).
\]
  此时全场 \(H^1(W)\) 有界，故 \(c=0\)。

因此极限总场为球总场 \(F\) 加 \(cP_y\)。由 \(\Gamma_j\) 上虚通量和出射差的通量得
\[
            kM |c|^2=\Im(c\bar q),\qquad
 M=\|P_y^\infty\|_2^2,\quad q=\partial_\nu U_B(y,d).
\]
这个等式只在极限使用实方向。

## 5　两个独立角或极轴的分流

在最远点 \(x_j\in\partial E_j\) 沿外射线可达，附近一个光滑片也可达。由 Rellich 与唯一延拓，\(U_j\) 在该片为零。抽取 \(x_j\to x_*\)，有 \(|x_*|\ge2\)。[复准备和结式](round-thirteen-waves.md)保证极限场及其反射共轭有共同复超曲面芽，实片无需统一大小。球本身在球外没有这种芽，故 \(c\ne0,\ k=\pi\)。

若 \(d\ne\pm y\)，按[有限映射](round-thirteen-window.md)把超曲面移到 \((r,d\cdot x/r,y\cdot x/r)\) 的三个独立复变量，再取固定实半径截面。由[复角延拓](round-thirteen-latitude.md)，角方程的共同曲线不可能延至 Poisson 核的第一个奇点，矛盾。

若 \(d=\sigma y\)，极限最远点满足
\[
 S(r,\eta)=\pi M |F|^2-\Im(\bar F P_y q)=0,\quad
 r\ge2,\quad \eta=y\cdot x/r\in[-1,1].
\]
[全角证书](round-thirteen-annulus.md)在这一闭区域、两种符号上给 \(S>1/10\)。因此两种情形都被排除。这一拼接免除了辅助面在开口处的解析性，也不需要所有方向的测量。[轴向绕行](round-thirteen-poles.md)是另一条针对有解析补孔的参考面的思路，不作为这一证明的输入。

## 6　四维差项与核验边界

设 \(D=I\Subset O=E\)，夹层连通，全部实 Dirichlet 模态恰二维，单层势像的微分稳定子空间恰一维。使用[第三轮校准](round-three-gap.md)和[稳定线与匹配的关系](round-twelve-gap.md)。由上面同一个 \(\varepsilon\) 的复方向排除，生成指数 \(z=X+iY\) 满足 \(|Y|>\varepsilon\)，因而
\[
 \boxed{G_*>2|\tau|(1+\varepsilon^2)\varepsilon^2
        \frac{s_{\min}(M_{\rm cal})^2}{\|M_{\rm cal}\|_F^2}>0.}
\]
\(M_{\rm cal}\) 是第三轮的校准矩阵，与上文的 \(M\) 标量分开。四维半正定型恰为秩一，\(\mathcal J\) 不恒零。这里消掉了未知复方向，尚未给出可算的 \(\varepsilon\)。这一步没有从通量正性重新假设跨壁方差严格。若 \(\Omega,D\) 不满足第 1 节的几何条件，本论证没有推出同样排除。

[Lean 验证](../../InverseScattering/ResponseCircleTest.lean)涵盖圆上消元、配平方和单位相位的统一下界。[覆盖验证](../../InverseScattering/DyadicFluxCover.lean)另在给定函数值包围的前提下验证了拼接，并对[848 个叶子](../../experiments/devcloud/20261212T103939Z-4c89ccb1/FluxTables.lean)的整数检查做了内核归约。[主数值回执](../../experiments/devcloud/20261212T103339Z-6d85aa89/run.log)是使用带严格余项的区间算术的独立计算证据。变域 PDE、紧性和所有区间盒尚未在 Lean 里端到端验证。
