# 第 1254 轮　同一束散射场及其一阶导数组成的向量流与端点代价

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1251 标量流](route-1251.md) · [1252 导数流](limits-1252.md) · [1069 可达相切](front-1069.md)

**结论性质。** 对一对固定的不同同测体，以下给出一族只用两件真壁法导、几何和公共远幅的必要不等式。允许把散射场及一阶导数作任意常复矩阵组合。端点代价只需求解一个实数方程。标量情形恢复整数相位约束，向量情形保留两端法向与复法导的信息。没有证明每一对不同几何都违反这些约束。

## 一　定理和可检验量

取 \(k>0,\ d\in S^2\) 实，\(z=d\cdot x,\ p=e^{ikz}\)。两件 \(D_i\) 均为三维有界连通 \(C^\infty\) 域，外域 \(X_i=\mathbb R^3\setminus\overline{D_i}\) 连通。总场 \(U_i=p+V_i\) 满足外域 Helmholtz 方程、齐次 Dirichlet 条件，\(V_i\) 满足 Sommerfeld 出射条件。假定两件不同且 \(V_i\) 的 \(e^{ikr}/r\) 系数同为 \(A(\omega)\)。令 \(G\) 为 \(X_1\cap X_2\) 的无界分量。Rellich 定理和唯一延拓只先给 \(U_1=U_2\) 于 \(G\)。

令 \(\mathcal D=\nabla-ikd,\ W_i=\mathcal D U_i=\mathcal D V_i\)。固定 \(m\ge1\) 和不全为零的常矩阵 \(C\in\mathbb C^{m\times1}, B\in\mathbb C^{m\times3}\)。定义
\[
 H_i=CV_i+BW_i,\qquad (J_{H_i})_a=\Im(H_i^*\partial_aH_i),\qquad
 P_H=k\int_{S^2}|C+ikB(\omega-d)|^2 |A(\omega)|^2\,d\omega .        \tag{1}
\]
星号为共轭转置，向量用欧氏范数，梯度用各分量平方和。每个 \(H_i\) 都是出射的 Helmholtz 向量解。以 \(\nu_j\) 指向本件流体，\(q_j=\partial_{\nu_j}U_j,\ \kappa_j=\operatorname{div}_{\partial D_j}\nu_j\)，记下列真壁数据
\[
 \begin{aligned}
 h_j&=-Cp+B\nu_j q_j,\\
 b_j&=C(q_j-ik(d\cdot\nu_j)p)
      +B(\nabla_{\partial D_j}q_j-\kappa_j\nu_j q_j-ikd q_j),\\
 g_j&=\Im(h_j^* b_j).
 \end{aligned}                                                       \tag{2}
\]
这里 \(B\nu_j q_j=(B\nu_j)q_j\)。这些量依次是 \(H_j\)、它的法导和 \(J_{H_j}\cdot\nu_j\)。每张整壁上 \(\int g_j\,dS=P_H>0\)。

对 \(j\ne i\) 取非空的
\[
 \Omega=X_i\setminus\bar G,\qquad
 E_j=\partial G\cap X_i,\qquad T_i=\partial\Omega\cap\partial D_i .
\]
本侧始终使用 \(U=U_i,V=V_i,W=W_i,H=H_i\)。第二节将证 \(\partial\Omega\) 除零面积接缝外由两类光滑壁片组成。按 \(\Omega\) 的外法向 \(\nu\) 记 \(q=\partial_\nu U,\ g=J_H\cdot\nu\)。

|壁片| \(\nu\) | \(q\) | \(H\) | \(\partial_\nu H\) | \(g\) |
|---|---|---|---|---|---|
| \(E_j\) | \(\nu_j\) | \(q_j\) | \(h_j\) | \(b_j\) | \(g_j\) |
| \(T_i\) | \(-\nu_i\) | \(-q_i\) | \(h_i\) | \(-b_i\) | \(-g_i\) |

用 \(t_+=\max(t,0)\)。取边界上的所有正配对测度 \(\mu\)，第一边缘为 \((-g)_+dS\)，第二边缘为 \(g_+dS\)，包括同壁起讫。对边缘几乎处处的点 \(x,y\)，有 \(H(x),H(y)\ne0,\ x\ne y\)，因为两边缘集中在相反的严格符号集。置
\[
 n=H/|H|,\quad c=n(x)^*n(y),\quad s=k d\cdot(y-x),\quad
 l=k|y-x|,\quad A_c(r)=\arccos\Re(e^{-ir}c)\in[0,\pi].
\]
也可用 \(k\) 乘以两点间在 \(\bar\Omega\) 中的路径长度的任一可测下界作 \(l\)，要求有限且不小于弦长乘 \(k\)。以唯一正根定义费用
\[
 R=\sqrt{l^2+A_c(R)^2},\qquad \mathcal C_H(x,y)=2(R-s)\ \ge0 .      \tag{3}
\]
在不用的端点上可将费用置零。

**定理。** 对每一组 \(C,B\) 和每个非空侧 \(\Omega\)，有
\[
 \boxed{\quad \mathcal E_H:=\int_\Omega |\mathcal D H|^2
                  >\inf_{\mu}\int\mathcal C_H\,d\mu .\quad}          \tag{4}
\]
左边可全部由真壁计算，公式见第五节。实际首达配对本身就满足严格不等式。还可要求
\[
 \mu(T_i\mathbin{\to} E_j)-\mu(E_j\mathbin{\to} T_i)=\int_{E_j}g_j .
                                                                    \tag{5}
\]
该式由边缘已强制。包含情形 N 必为严格包含，取内件为 \(i\)、外件为 \(j\)，右端为 \(P_H\)。在互不包含的 X 上，两侧的右端相加为 \(P_H\)，至少一侧达到 \(P_H/2\)。这一侧可依赖矩阵。因费用非负，可在相应侧只保留从 \(T_i\) 到 \(E_j\) 的质量 \(P_H\) 或 \(P_H/2\)，以对应边缘为上界求下确界，得到较弱检验。

## 二　真壁通量和差室的边界

由于 \(U_j=0\) 在壁上，\(\nabla U_j=\nu_j q_j\)。Hessian 的混合切法项是切向微分 \(q_j\)，法法项由方程得 \(-\kappa_j q_j\)。这给 (2)。分量方程给 \(\operatorname{div} J_{H_j}=0\)。由外球 Green 表示对出射展开求导，\(H_j\) 的远幅为 \((C+ikB(\omega-d))A(\omega)\)。大球散度公式即给 (1) 的整壁通量。\(A\) 不恒零，否则出射场为零，与壁上 \(|p|=1\) 矛盾。若 \(P_H=0\)，仿射函数 \(C+ikB(\omega-d)\) 在球面非空开片为零，必有 \(B=C=0\)。

以下复述排除公开相切的理由，以说明为何可以只对一侧作分部。两壁公共点若在 \(\bar G\) 且相切，取该点为原点、共同切面为水平面，用局部坐标 \((y,t)\) 写壁为 \(t=f(y),t=h(y)\)，两者均为二阶小量。同向时公共上帽在小盒内连通至稍大盒的顶层，故全属 \(G\)。若两图不局部重合，交换编号后有 \(h>f\) 的开集趋于原点。下壁的真场在两图间有定义，在上图由上帽等场取零。反向时，从 \(G\) 趋于原点的点给出同样的开缝，投影到的每条开竖段都在 \(G\) 中。

取下壁真场的一份非平凡实相 \(u\)，光滑延出局部闭流体以书写 Taylor 展开。它在原点具有有限消失阶。可用 [Kenig–Zhao 定理 1.1](https://arxiv.org/pdf/2107.06324#page=2) 于四维调和函数 \(e^{k\xi}u(y,t)\) 与乘积域。光滑局部图满足 Dini 条件，壁迹为零，固定充分小尺度的修正频率有限，因该非零调和函数在截球面上的加权平方积分不为零（若为零，由球冠内的零边值唯一性即矛盾）。因此原三维最低次项 \(P_N\) 非零，由方程为齐次调和式，且 \(P_N(y,0)=0\)。然而
\[
 \int_0^1 \partial_t u(y,f(y)+a(h(y)-f(y)))\,da
\]
在开缝投影上为零，故在原点所有导数皆零。其 \(N-1\) 次项为 \(\partial_tP_N(y,0)\)，与调和多项式不能同时在平面上有零 Cauchy 数据矛盾。仅余同向局部重合。可达同向重合点在第一壁上既开又闭，闭性由闭包点重用上帽论证。实体和外域均连通，闭曲面分离定理给每件壁连通，故局部重合会给同一件。于是不同同测体在 \(\bar G\) 上只可横交。包含对的任何接触均可达，故只能严格嵌套。

\(E_j\) 处局部是单张 \(j\) 壁，\(U_i\) 跨壁光滑，从 \(G\) 取极限给表中的各阶数据。在 \(\partial\Omega\setminus\bar G\) 处局部只有 \(i\) 壁限制 \(\Omega\)，即使另有隐藏接触也如此。若 \(T_i\) 的点在 \(\bar G\) 而不在 \(j\) 壁，则小外半盒全属于 \(G\)，矛盾。余下的公开横交点附近，两壁的定义函数可作两个局部坐标，公共外楔连通且遇 \(G\)，故 \(\Omega\) 局部为相邻一楔。这给有界分片光滑 Lipschitz 边界，接缝面积为零。对 \(G\) 与大球之交作散度公式，公共场的通量给 \(\int_{E_1}g_1+\int_{E_2}g_2=P_H\)。有界公共口袋的两份场全程各自使用。

## 三　首达配对与向量端点证明

按 \(\dot x=J_H\) 从入流处出发，直到首次再遇边界。光滑延出物理闭外域仅用于壁附近的流坐标。在每个横截入口图上，从入口点和时间到室内的映射，在首达之前由常微分方程唯一性为单射。其体积 Jacobian 相对于入口面积和时间正是 \(|g|\)，因为流在室内无散。故停留时间对入流测度的积分不超过 \(|\Omega|\)。切触点和接缝在有界时间内扫过的集合为三维零测。对切触点用流映射在壁面与时间上的 Jacobian 为零，对接缝用维数即可。取可数张图和整数时间界，排除这些例外。正测度的入口集在首次碰壁前必扫过正体积，所以几乎每个入口有限时间横截出流。反向同理。横截图之间的流映射保持法通量测度，由同一 Jacobian 公式比较两端的短时间流管即得。于是实际配对具有第一节所列两边缘，(5) 随即成立。没有从入口扫到的滞留区可保留在非负能量余项里。

对一条这样的路径用 \(\rho=|H|,\ n=H/\rho\)，令
\[
 v=J_H/\rho^2,\quad d\lambda=\rho^2\,dt,\qquad
 Z_a=\partial_a n-i v_a n .
\]
沿路径 \(J_H\) 始终非零，因为零点是平衡点，故 \(\rho>0\)。由 \(n^*\partial_a n=i v_a\) 得 \(n^*Z_a=0\)，以及
\[
 \frac{dx}{d\lambda}=v,\qquad
 |\mathcal D H|^2=|\nabla\rho|^2+\rho^2\big(|v-kd|^2+|Z|^2\big).   \tag{6}
\]
所有路径积分以下用 \(\lambda\)。记 \(\theta' = |v|^2\)，起值零，终值 \(\tau>0\)。长度和 Cauchy 不等式给
\[
 \int |v-kd|^2\,d\lambda\ \ge\ \tau-2s+l^2/\tau .
\]
对任意实 \(r\)，单位球面上的曲线 \(m_r=e^{-ir\theta/\tau}n\) 两端球面距离恰为 \(A_c(r)\)，这里把 \(\mathbb C^m\) 看作实欧氏空间。沿路
\[
 m_r'=e^{-ir\theta/\tau}
       \left(\sum_a v_a Z_a+i(1-r/\tau)|v|^2 n\right).
\]
括号内两项正交。因此
\[
 A_c(r)^2 \ \le\
 \left(\int |m_r'|\,d\lambda\right)^2
 \ \le\ \tau\int \frac{|m_r'|^2}{|v|^2}\,d\lambda
 \ \le\ \tau\int|Z|^2\,d\lambda+(\tau-r)^2 .
\]
合并得到
\[
 \int (|v-kd|^2+|Z|^2)\,d\lambda
 \ \ge\ 2r-2s+\frac{l^2+A_c(r)^2-r^2}{\tau}.                       \tag{7}
\]
\(A_c(r)\) 是固定点到以单位速旋转的端点的球面距离，故为 1-Lipschitz。右映射 \(r\mapsto\sqrt{l^2+A_c(r)^2}\) 的 Lipschitz 常数不超过 \(\pi/\sqrt{l^2+\pi^2}<1\)，其值在 \([l,\sqrt{l^2+\pi^2}]\) 内。由压缩迭代有唯一根 \(R\) 且依端点可测。令 \(r=R\) 即消去 (7) 的末项。

用首达 Jacobian 将 (7) 对实际入流积分，再用 (6)，得费用积分至多 \(\mathcal E_H-\int_\Omega|\nabla\rho|^2\)。在零集上 \(\rho\) 的弱梯度几乎处处为零。最后扣除项严格正。否则 \(|H|^2\) 在某开球为常数，由实解析性在整个连通外域 \(X_i\) 为常数。出射衰减使该常数为零，违反 \(P_H>0\)。这证明 (4)。

## 四　标量整数和导数流

当 \(|c|=1\) 时，令 \(a\) 遍历 \(\arg c+2\pi\mathbb Z\)，则
\(A_c(r)=\min_a|r-a|\)。由 (3)，
\[
 2R=\min_{a>0}\big(a+l^2/a\big).
\]
确实 \(l^2=\max_a(2Ra-a^2)\)，最大者必有 \(a>0\)。特别 \(H=V\) 时两端 \(V=-p\) 给 \(\arg c=s\bmod 2\pi\)，恢复 [1251 式 (1)](route-1251.md)。取单个导数分量时，端点相位由 \(\nu_a q\) 决定。

取 \(H=W\) 时，
\[
 g=-k(d\cdot\nu)|q|^2,\qquad
 c=\frac{\bar q(x)q(y)}{|q(x)q(y)|}\,\nu(x)\cdot\nu(y) .
\]
例如两端法向正交时 \(R=\sqrt{l^2+\pi^2/4}\)。一般情形 \(A_c(r)\ge\arccos|c|\)，故 \(R\ge\sqrt{l^2+\arccos^2|c|}\)。对 \(H=(\alpha V,\beta W)\) 的直和，\(c\) 的分子为
\[
 |\alpha|^2 e^{is}
   +|\beta|^2\,\bar q(x)q(y)\,\nu(x)\cdot\nu(y),
\]
分母为两端各自 \((|\alpha|^2+|\beta|^2|q|^2)^{1/2}\) 的乘积。这里在**同一条**向量流上使用两种壁值，不把两类流线视为同一路径。

## 五　消去体积分

以下 \(\int_\partial\) 指 \(\Omega\) 整个边界，\(q,\nu\) 用第一节的侧别。记
\[
 M=\int_\Omega|U|^2,\qquad
 T_{ab}=\frac12\int_\partial x_a\nu_b |q|^2 .
\]
由零迹和方程，\(\int_\Omega|\nabla U|^2=k^2M\)。乘以 \(2x_a\partial_b\bar U\) 取实部分部，得到 \(T_{ab}=\Re\int_\Omega\partial_a\bar U\,\partial_b U\)。右侧原复积分对 \(a,b\) 对称，因为再分部时 \(U=0\)，故其虚部为零。特别
\[
 M=\operatorname{tr}(T)/k^2,\qquad
 \int_\Omega\bar V W=-ikd M,\qquad
 \int_\Omega\bar W_a W_b=T_{ab}+k^2d_a d_b M .                      \tag{8}
\]
中式用 \(\int_\Omega\bar p W=\int_\Omega\nabla(\bar p U)=0\) 及 \(\int_\Omega\bar U\nabla U=0\)。后者实部由零迹给出，虚部由无散的 \(J_U\) 对各坐标作分部且壁上流为零给出。末式按定义展开即可，另有 \(\mathcal E_V=\int_\Omega|W|^2=2k^2M\)。

对任一光滑到壁的 Helmholtz 向量 \(F\)，写
\[
 L(F)=\int_\partial\left(\Re(F^*\partial_\nu F)-2kz\,J_F\cdot\nu\right).
\]
由 Green 公式及 \(\int_\Omega d\cdot J_F=\int_\partial z J_F\cdot\nu\)，
\(\mathcal E_F=L(F)+2k^2\int_\Omega |F|^2\)。从 \(H\) 的式子减去 \(|C|^2\) 倍 \(V\) 的式子得
\[
 \boxed{
 \begin{aligned}
 \mathcal E_H
 &=2k^2 |C|^2M+ L(H)-|C|^2 L(V)\\
 &\quad+2k^2\left(
   2\Re[-ikM C^*B d]
       +\sum_{a,b}(B^*B)_{ab}(T_{ab}+k^2 d_a d_b M)
             \right).
 \end{aligned}}                                                       \tag{9}
\]
\(L(H)\) 只用表中两组迹，\(L(V)\) 取 \(C=1,B=0\)。故不需在隐藏区域实际重建夹层模。

对纯导数流，(8) 给出 [1252 式 (2)](limits-1252.md) 和一个能量核对式。写 \(\kappa=\operatorname{div}_{\partial\Omega}\nu\) 于各光滑片，则
\[
 \int d\cdot(y-x)\,d\mu =\int_\partial z g=-2k\,d^TTd<0,\qquad
 \mathcal E_W=4k^4 M-\int_\partial\kappa |q|^2+4k^2d^TTd .
\]
若 \(d^TTd=0\)，则 \(\partial_d U=0\) 于 \(\Omega\)，延拓到无穷远与行波矛盾。这里负位移针对所有出入配对，允许同壁返回贡献全部负位移。

## 六　强度与限制

在 \(H=W\) 时，穿越质量来自单壁的 \(k^3\int|\omega-d|^2|A|^2\)，能检出 [1252 球壳模型](limits-1252.md) 的零动量错误。式 (3) 另给出任意配对必须支付的法向和复相位代价，例如平行法向不能自动替代端相位信息。各矩阵选择的配对可不同，不能把分别取得的穿越质量直接相加到一条流上。

端点估计及消元大部来自无散性和零迹。若仅有一份任意夹层模，仍可做室内推导，单壁的 (1) 和式 (4) 的严格扣除需要另行核验。这里未从完整的矩阵族推出普遍矛盾，也没有产生一对精确同测的连通实体。本文为纸笔推导，未作整体形式化或外审。
