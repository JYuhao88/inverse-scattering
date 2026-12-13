# 第七十五轮　用有限个法导积分检验任意相位增益

[本轮报告](round-seventy-five.md) · [薄层正传递](round-seventy-four-travel.md) · [同一开口的多入口检验](round-seventy-five-multi.md) · [Lean 余量](../../InverseScattering/PortPhaseSeparation.lean)

## 1　测量和未知量

固定三维非空有界连通光滑域 \(D\)，其外域连通，壁为 \(\Gamma\)。用外正有号距离 \(r\) 和管内最近点投影 \(\pi\)。固定 \(0<k_0\le k\le K\)，实单位入射方向 \(d\) 任意。令

\[
 \{r>\delta\}\subset E\subset\{r>-\delta\},\qquad
 \{r<-\delta\}\subset Q\subset\{r<\delta\}.
\]

\(E\) 是连通 Lipschitz 外域，除有限条光滑弧或曲线外壁面光滑。\(Q\) 是与 \(E\) 不交的有界开集。\(P\) 是二者位于相反侧的光滑公共开壁。法向 \(\nu\) 指入 \(E\)。记 \(q_E\) 为 \(E\) 中 \(e^{ikd\cdot x}\) 入射的真实声软总场法导，\(m\) 为零壁值、无穷远趋一的 \((-\Delta+1)w=1\) 解的法导，\(dM=m\,dS\)。

取 \(t=\sqrt\delta\)。在 \(Q\cap\{r>-t\}\) 的内面 \(x-t\nu_D(x)\) 给数据 \(\eta(x)\)，其余壁给零，解同频 Helmholtz 方程，\(T_y\eta\) 为该解在 \(y\in P\) 的负外法导。由[薄层估计](../../experiments/danus/signed-runs/round74-kernel/8c3ec38fd0644b5f.md)，它是非负测度。记
\[
      W(A)=\int_A T_y(1)\,dS_y,\qquad
      R_{A,\psi}(v)=\int_A\psi(\pi y)(q_E-\partial_\nu v)\,dS_y .
\]
\(v\in H^1_0(Q;\mathbb C)\) 是任意 \(k^2\) 室模态，允许零。对双体令 \(E\) 为公共外域无界分支，\(Q=\mathbb R^3\setminus(\bar E\cup\overline X_i)\)，\(P\subset\partial E\setminus\overline X_i\)。同测时 \(U_i|_Q\) 是这样一个 \(v\)，所有残差精确为零。因此下列两个判据均给严格排除。开口和 \(T_y\) 来自候选几何，读数无须另发射平面波，亦不能替换为有限个远场采样。

## 2　一个开口主要接收同一个方向的传递时

[Danus 事实 9d744a3712fe24ed](../../experiments/danus/signed-runs/round75-moments/9d744a3712fe24ed.md) · [独立审稿](../../experiments/danus/signed-runs/round75-moments/verification.json)

固定 \(a,\beta>0\)。有一组预先固定的有限个光滑实检验 \(0\le\psi_l\le1\)（含常数一）和 \(c,\epsilon,\delta_0>0\)，只依赖 \(D,k_0,K,a,\beta\)。对 \(0<\delta<\delta_0\)，选任意非空有限组可测 \(A_j\subset P\)，\(M(A_j)\ge a,\ 0<W(A_j)<\infty\)，允许重叠。对 \(D\) 中各个频带内特征值的**完整复特征空间**，假设每个 \(L^2\) 单位模态 \(u\) 都有某个 \(j\) 和 \(|b|\ge\beta\) 使

\[
 \int_{A_j}\big|T_y(\partial_{\nu_D}u)-bT_y(1)\big|\,dS_y
                         \le\epsilon W(A_j).                              \tag{1}
\]
则对所有 \(d,v\)，
\[
       \max_{j,l}|R_{A_j,\psi_l}(v)|\ge c\big(1+t\min_j W(A_j)\|v\|_2\big).
                                                                         \tag{2}
\]
不需要 \(W\) 有正的统一下界。一个充分条件是有入口点 \(p_j\in\Gamma\) 能使每个上述 \(u\) 满足 \(\max_j|\partial_{\nu_D}u(p_j)|\ge\beta\)，且
\(\int_{A_j}T_y(|x-p_j|)dS_y/W(A_j)\) 都足够小。由于只涉及固定有限个参考特征空间，此时 (1) 由统一 Lipschitz 界得到。开口片到入口点的距离可以很大。

**外部总场的两个实相可统一检出。** 对任意 \(M(A)\ge a,\ |z|=1\) 有
\[
 \max_l\left|\Re\left(z\int_A(\psi_l\circ\pi)q_E\,dS\right)\right|\ge\eta,
 \qquad \int|q_E|\,dS\le C .                                              \tag{3}
\]
否则用越来越多的光滑 \([0,1]\) 检验穷尽连续检验的可数稠密集，取 \(\delta\to0\) 的失败列。抽取 \(k,d,z\) 和 \(\pi_*(M|_A)\) 的收敛子列。[上轮压力极限](../../experiments/danus/signed-runs/round74-pressure/95bc9592cc13d788.md)使极限子测度被 \(m_DdS\) 控制，质量至少 \(a\)，而 \(\Re(zq_D/m_D)\) 对这个测度几乎处处为零。一个实相不可能在整个外域为零。由[法导有限阶证明](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)和密度点定理，其法导零集为面积零集，矛盾。

**内侧的误差与实际传递量成比例。** 沿失败列将非零室模态除以 \(N=\|v\|_2\)。抽列后零延拓在 \(L^2\) 强收敛到 \(D\) 的单位模态 \(u\)。由[内面值证明](round-seventy-four-travel.md)第 5 节，
\[
       \partial_\nu v(y)=Nt(T_y(\partial_{\nu_D}u)+e_y),\quad
                       |e_y|\le o(1) T_y(1).                               \tag{4}
\]
对非物理的试模态，在任意开集上也可作同样的比较。平方次调和提升给一致上界，指数屏障控制深度 \(2\delta\) 的迹，正差受模态绝对值控制，截断后是容许的零迹检验。平行域 Poisson 分解给
\(v(x-t\nu_D(x))/(Nt)=-\partial_{\nu_D}u(x)+o(1)\) 一致成立。正传递给 (4)。即使入口数随列增长或传递量超指数小，误差估计仍可用。

在满足 (1) 的那组 \(j\)，试模态的全部读数都在同一条实直线附近。记 \(A_*=NtW(A_j)\)，\(R_*=\max |R_{A_j,\psi_l}(v)|\)，\(e=\epsilon+o(1)\)。常数检验及取 \(\Re(zb)=0\) 的检验分别给
\[
 \beta A_*\le C+R_*+e A_*,\qquad \eta\le R_*+e A_* .
\]
[Lean 所证余量](../../InverseScattering/PortPhaseSeparation.lean)为
\[
       ((\beta-e)\eta-eC)(1+A_*)\le(\beta+\eta+C)R_*.
\]
取足够小的 \(\epsilon\)，左端首因子有正下界，得到 (2)。\(v=0\) 时直接用 (3)。两项内核结论见[公理报告](../../experiments/devcloud/20261213T224110Z-167284e1/lean-target-axioms.log)。PDE 输入和检验的存在性仍为纸笔论证。

## 3　快慢差异可使入口少检一维

[Danus 事实 16dffa8230bac034](../../experiments/danus/signed-runs/round75-gap/16dffa8230bac034.md) · [独立审稿](../../experiments/danus/signed-runs/round75-gap/verification.json) · [初稿退回](../../experiments/danus/signed-runs/round75-unequal/verification.json)

改选 \(M(B)\ge a\) 的集合 \(B\)，\(W(B)<\infty\)。对另一组 \(0<W(A_j)<\infty\) 的开口集合，不再给 \(M(A_j)\) 下界。记
\[
        L_j(u)=\int_{A_j} T_y(\partial_{\nu_D}u)\,dS_y/W(A_j),\qquad
        r_j=W(B)/W(A_j).
\]
在每个频带内特征值的完整实特征空间里，每个二维子空间至少有一个单位向量 \(u\) 满足 \(\max_j|L_j(u)|\ge\beta\)。因此允许有一维完全检不出。要求每个 \(j\) 都有
\[
       (1+M(A_j))r_j\le\epsilon,\qquad\text{或}\qquad
       M(A_j)\le\epsilon,\ r_j\le1 .
\]
则存在统一正下界
\[
   \max\{\max_l |R_{B,\psi_l}(v)|,\max_j |R_{A_j,1}(v)|\}\ge c.          \tag{5}
\]

否则令残差、\(\epsilon,\delta\) 趋零。(3) 迫使 \(v\) 两实相独立。在它们张成的平面取实正交规范基，同时提取极限。式 (4) 对基的所有实单位组合一致。对极限平面选择上述 \(u,j\)，对应的室内单位组合作为 \(\Re(zv)/N\)，\(|z|=1\)，允许 \(N\) 随方向和几何任意变化。于是在同一实相上得到
\[
       \eta/2\le C'NtW(B),\qquad
       (\beta-o(1))NtW(A_j)\le\int_{A_j}|q_E|\,dS+o(1).
\]
第一种情形使第二式左端无界，第二种情形使右端趋零而左端有正下界。两者均矛盾。不需要把不同的 \(N\) 相除。初稿因省略了前驱中几何假设的复述而退回，已将条件完整写入命题并重审。

**按单位静态通量收费的加强，未另送审。** 若只要求 \(r_jM(A_j)\le\epsilon\)，(5) 仍可将第二组残差换为 \(r_j |R_{A_j,1}|\) 而保持正下界。因为 \(|q_E|\le C m\) 逐点成立，见[逐点压力定理](round-seventy-five-pressure.md)。也可用 \(|U_E|\) 的统一局部上界，对 \(\Re(zU_E)\) 与 \(Cw\) 作 \(-\Delta+1\) 比较，再在光滑壁点求导。将上面的第二个不等式乘 \(r_j\)，右边改成 \(C r_jM(A_j)+o(1)\)，左边仍有固定正下界。若 \(W(B)=0\)，单用 (3) 即矛盾。加权结论允许 \(r_j\) 很大，此时对未加权误差不声称同一正下界。

## 4　检验能否识别强近似构造

在[四个入口的两侧构造](round-seventy-five-multi.md)取只包含球第二特征值的频带。第一个非径向球模态的法导形式为 \(c_0 u\cdot x\)，单位复系数 \(u\in\mathbb C^3\)。对同纬度四点 \(p_j\)，若极角 \(0<\theta<\pi/2\)，则
\[
      \sum_j |u\cdot p_j|^2
       =2\sin^2\theta(|u_1|^2+|u_2|^2)+4\cos^2\theta |u_3|^2 .
\]
所以四点可检出整个三维复空间。四个固定子盘各有正 \(M\) 质量，在各盘上归一传递一致趋于相应点质量，满足 (1)。式 (2) 排除了**任何**精确室模态对这些法导矩的同时逼近，包括重新调整两相之后的模态。实际投影和真实场仍可在体内 \(H^1\) 任意接近。几何退化时，从这一体范数到所选薄层上的法导读数缺乏一致控制。此应用未单独送审。

这里检出的相位失配具有严格余量。若各出口都混合多个入口、权重随壁点连续变化且快慢比较也不成立，仍缺少排除两相匹配的论证。
