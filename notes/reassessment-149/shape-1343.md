# 第 1343 轮　退化仿射乘子的紧支修正、任意亏格俘获体与平面拓扑限制

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [649 平面管及高频界](shadow-649.md) · [早期乘子核算](../large-ring-high-frequency.md) · [1342 直线族的球面拓扑限制](kerr-1342.md)

**纸笔结论，待独立复核。** 这里只处理本轮实向量场判据的几何前提。对原题中的一个实体 I，外法向为 \(\nu\)。所求为实 Lipschitz 紧支 Y，使
\[
 X(x)=x-Y(x),\qquad g=\operatorname{div}Y\le1,\qquad
 (1+g)\operatorname{Id}-2\operatorname{sym}DY\succeq0,\qquad
 X\cdot\nu\ge0\quad\text{于 }\partial I .                               \tag{1}
\]
微分不等式须在全空间几乎处处满足，\(\operatorname{sym}D=(D+D^t)/2\)。以下不给另一件或远幅另加解释，若应用的散射判据对另一件或支撑半径有条件，仍须逐项满足。

* 若有常矩阵 \(M=M^t\succeq0,\ M\ne0,\ W=-W^t\) 及常向量 b，使
\[
                     ((M+W)x+b)\cdot\nu\ge0,                          \tag{2}
\]
  则存在满足 (1) 的 Y。允许 M 只有秩一。特别是 \(\bar I\subset B_a\) 且 \(z\nu_z\ge0\) 时，可取 \(\operatorname{supp}Y\subset B_{23a}\)。该半径与柄数、薄处厚度和曲率无关。
* (1) 容许任意亏格、任意多个有周期俘获的平面孔。另有一族光滑实心环，只有加上转动后才满足 (2)，所有仿射对称半正定选择同时失败。
* 反过来，若 (1) 成立，实体和外域的基本群都必须是自由群。亏格为 p 时，必有一个平面，其与闭实体的交集在该平面中至少围出 p 个有界孔。若 \(p\ge2\)，可取这 p 个孔的闭包全在 X 的同一片平面凸零集上。此限制针对全空间判据 (1)，未推给只在外域有号的乘子。

## 一　秩一乘子的全空间延拓

给 \(a>0\)，要求在 \(\rho=\sqrt{x_1^2+x_2^2}\le a,\ |z|=|x_3|\le a\) 上精确有 \(X=2z e_3\)。取 \(L=4a\)。柱坐标中令
\[
                   Y=H(z)G(\rho)e_\rho-K(z)J(\rho)e_3 .
\]
H 偶、K 奇。对 \(z\ge0\) 定义
\[
 (H,K)=
 \begin{cases}
 (1,z) & 0\le z\le a,\\
 (\cos^2 u,\ a+\tfrac L2\sin(2u)),\quad u=(z-a)/L
                    & a\le z\le a+\pi L/2,\\
 (0,2a+\pi L/2-z)   & a+\pi L/2\le z\le 2a+\pi L/2,\\
 (0,0) & z\ge 2a+\pi L/2 .
 \end{cases}
\]
在整个有效高度 \(|z|<2a+\pi L/2\) 内
\[
 K'=2H-1,\qquad K_0=-L^2H'/2,\qquad
 K_0^2=L^2H(1-H),\qquad |K-K_0|\le a .                              \tag{3}
\]
令 \(b_0=a+\pi L/(2\sqrt2),\ G_0=a+L/\sqrt2\)，取
\[
 (G,J)=
 \begin{cases}
   (\rho,1) & 0\le\rho\le a,\\
   (a+\tfrac L{\sqrt2}\sin v,\ \cos v),\quad
       v=\sqrt2(\rho-a)/L & a\le\rho\le b_0,\\
   ((G_0-(\rho-b_0)/4)_+,0) & \rho\ge b_0 .
 \end{cases}
\]
这些连续分段光滑函数给出全局 Lipschitz 场，近轴的 \(G e_\rho\) 恰为横向位置向量。支撑满足
\[
         |z|\le (2+2\pi)a,\qquad
         \rho\le b_0+4G_0=(5+\sqrt2\pi+8\sqrt2)a ,
\]
故在 \(B_{23a}\) 中。中央圆柱内即所需的 \(Y=(x_1,x_2,-z)\)。

下面验算 \(D=(1+g)\operatorname{Id}/2-\operatorname{sym}DY\)。超过有效高度时显然成立。记 \(F=G/\rho\)，在 \(0<\rho<b_0\) 有
\[
 G'=J,\qquad 0\le J\le F\le1,\qquad
 J'=-2(G-\min(\rho,a))/L^2 .
\]
第二式用 J 非增且 F 是其初段平均。按 \((\rho,\theta,z)\) 正交标架，
\[
 \begin{split}
 g&=H(F+J)-(2H-1)J=HF+(1-H)J\le1,\\
 D_\theta&=(1+g)/2-HF,\quad
 D_\rho=(1+g)/2-HJ,\quad D_z=(1+g)/2+(2H-1)J,\\
 D_{\rho z}&=(-H'G+KJ')/2\\
   &=\big[K_0\min(\rho,a)-(K-K_0)(G-\min(\rho,a))\big]/L^2 .
 \end{split}                                                         \tag{4}
\]
其余混合项为零。固定 F、J 时对角元关于 H 仿射。取 \(H=0,1\) 两端即得
\[
 D_\theta\ge0,\qquad
 2D_\rho\ge1-HJ,\qquad 2D_z\ge1-(1-H)J .
\]
于是 \(4D_\rho D_z\ge 1-J+H(1-H)J^2\)。右边同时不小于 \(1-J\) 和 \(H(1-H)\)，后者用 \((1-J)[1-(1+J)H(1-H)]\ge0\)。又
\[
 (G-\min(\rho,a))^2/L^2\le 1-J,\qquad
 |D_{\rho z}|\le \frac aL\big(\sqrt{H(1-H)}+\sqrt{1-J}\big)
                       \le\sqrt{D_\rho D_z}.
\]
这一步使用了 (4) 中两项的精确消去。

最后 \(\rho>b_0\) 时 \(J=0,\ -1/4\le G'\le0,\ F\le G_0/b_0<3/4\)。有 \(g=H(F+G')\le1\)，\(2D_\theta=1+H(G'-F)\ge0\)，且
\[
 2D_\rho=1+H(F-G')\ge1,\qquad 2D_z=1+H(F+G')\ge3/4,
\]
\[
 4D_\rho D_z=(1+HF)^2-H^2(G')^2\ge15/16,\qquad
 4D_{\rho z}^2=(H'G)^2\le (1/4+1/\sqrt2)^2<15/16 .
\]
故 (1) 的体条件处处按几乎处处意义成立。[649](shadow-649.md) 曾在 \(z\nu_z\ge0\) 下使用高频多项式估计。这里在内区取两倍竖向场，直接保持 (1) 的矩阵条件和散度上界至紧支截断完成。

## 二　一般仿射场

把 (2) 的左侧场乘 \(2/\operatorname{tr}M>0\) 后仍记为 \((M+W)x+b\)，从而 \(\operatorname{tr} M=2\)。谱分解把 M 表示成 \(2e\otimes e\) 的凸组合，e 为单位向量。对每个方向旋转第一节的构造。取相同的 \(a\) 使 \(\bar I\subset B_a\)，对 Y 作相应凸组合。微分条件关于 Y 仿射，保留不等式，所得 \(X_0\) 在 \(B_a\) 内为 \(Mx\)，在 \(B_{23a}\) 外为 x。

欲加 \(Wx+b\)，令 \(R=23a,\ r=|x|,\ N=4(1+\|W\|+|b|/R)\)。取
\[
         \chi(r)=\big(1-N^{-1}\max(0,\log(r/R))\big)_+,\qquad
         X=X_0+\chi(r)(Wx+b)
\]
并取 \(\chi(0)=1\)。在 \(B_R\) 内增加部分的对称导数和散度均为零。在截断区 Y 的导数除反对称矩阵外是一秩至多一矩阵，范数和迹的绝对值均至多 \((\|W\|+|b|/R)/N\le1/4\)。于是 \(g\le1\)，且 (1) 的矩阵下界为 \((1-1/4-2/4)\operatorname{Id}\)。支撑在 \(\bar B_{Re^N}\) 内。至此 (2) 的充分性得证。

## 三　任意柄数及不能去掉转动的实例

取有 p 个孔的有界连通光滑平面域 D，取光滑定义函数 f，使 \(D=\{f>0\}\)，在边界有 \(df\ne0\)，其余外部严格负。定义
\[
                  I=\{(y,z): z^2<f(y)\},\qquad y\in\mathbb R^2 .
\]
壁光滑，\(z\nu_z\ge0\)。沿竖线缩到 D 给实体连通，两侧外部各可竖直远离平面再绕过有界实体相接。壁由两份 \(\bar D\) 沿全边界合并，亏格 p。可令每个孔为圆盘，赤道上的孔壁法向均在平面内，孔内任一直径给外域中的周期反射射线。只须保持孔为圆，无须外轮廓或 f 具有转动对称。

再取 \(R_0>2\)，用柱坐标写
\[
 \begin{split}
 m(\theta,z)&=\epsilon\,\psi(z)\cos\big(\theta-(\omega/2)\log z\big)
                                  \quad(z>0),\\
 F(\rho,\theta,z)&=(\rho-R_0-m)^2+z^2-1,\qquad I=\{F<0\}.
 \end{split}
\]
其中 \(\psi\in C^\infty_c((1/4,3/4))\) 在 \(1/2\) 附近恒为一，非正 z 令 \(m=0\)。取固定充分小的 \(\epsilon>0\)。该体是圆截面实心环的光滑径向移动，远离轴。具体可在原环邻域取 \(\rho\mapsto\rho+m\)，用固定径向截断在轴附近及远端取恒等，径向导数仍正，因而给全空间微分同胚。实体、外域都连通，赤道直径俘获仍在。

取 \(X_*=2z\partial_z+\omega\partial_\theta\)，对应 (2) 的常矩阵。令 \(s=\rho-R_0-m\)，在壁上
\[
 X_* F=4z^2-4s z\epsilon\psi'(z)
                         \cos\big(\theta-(\omega/2)\log z\big)\ge0 .
\]
第二项只在正 z 的支撑带使用，符号对任意 \(\omega\) 成立，因为 \(|s|\le1\)，可取 \(\epsilon\|\psi'\|_\infty<1/4\)。但取 \(z=1/2,\ s=\sqrt3/2\)，相位正弦等于一时，
\[
                 z\partial_z F=2z^2-s\epsilon\omega<0
\]
对充分大的正 \(\omega\) 成立。

实际上任何 \(M=M^t\succeq0\) 和 b 若满足 \((Mx+b)\cdot\nu\ge0\)，在内赤道 \(x=((R_0-1)e,0),\ \nu=(-e,0)\) 对各水平单位向量 e 及其相反向量相加，得到 M 的水平块为零。由半正定性混合块也为零，再得 b 水平分量为零。未扰动的赤道邻域有正、负 z 两侧，\(\nu_z=z\) 迫使 \(b_z=0\)。上式失败点遂迫使 \(M=0\)。因此该例不能通过平移、转轴或改变正权来去掉 (2) 中的转动。

## 四　全空间符号引出的平面极限

设 (1) 成立，记 \(M_0=\bar I\)。换成 X 后体条件正是
\[
       \operatorname{div}X\ge2,\qquad
       2\operatorname{sym}DX\succeq(\operatorname{div}X-2)\operatorname{Id}.
                                                                         \tag{5}
\]
故 X 单调，即 \((X(x)-X(y))\cdot(x-y)\ge0\)，可先卷积后沿线段积分，再一致取极限。令 \(\phi_t\) 为 \(-X\) 的全空间流。它是双 Lipschitz 同胚，且 \(t\ge0\) 时不扩大两点间距离。由壁上符号 \(\phi_t(M_0)\subset M_0\)，这也可由壁外带符号距离的正部满足 \(s'_+\le C s_+\) 得到。

取包含 \(M_0\cup\operatorname{supp}Y\) 于内部的闭大球 B。其像随时间递减，令
\[
               A=\bigcap_{t\ge0}\phi_t(B),\qquad
               C=\bigcap_{t\ge0}\phi_t(M_0).
\]
二者皆非空紧连通，且 \(\phi_t(A)=A,\ \phi_t(C)=C\)。又
\[
                  |\phi_t(B)|\le e^{-2t}|B| .
\]
确实光滑卷积 X 保持散度下界，光滑流用 Jacobian 公式。固定 t 时逆流在紧集上一致收敛，\(\phi_t(\operatorname{int}B)\) 的点最终都在逼近流的 B 像内，边界像零测，故由 Fatou 得上界。

现取 \(t_j\to\infty\) 使 \(\phi_{t_j}|_A\) 一致趋于恒等。为见存在，由等度连续性取正整数 \(n_j\) 使 \(\phi_{n_j}|_A\) 一致收敛且 \(n_{j+1}-n_j\to\infty\)。利用 \(\phi_{n_j}(A)=A\)，取差 \(t_j=n_{j+1}-n_j\) 即可。再抽子列使 \(\phi_{t_j}\) 在 B 上一致收敛至 P。于是
\[
 P(B)=A,\qquad P|_A=\operatorname{id},\qquad
 P(M_0)=C=A\cap M_0.                                                     \tag{6}
\]
像的包含用递减紧集，反包含用 A 上恒等。P 不扩距，故 A 中两点的中点也固定，因为两个以半距离为半径的闭球仅相交于中点。于是 A 凸，由零体积知其包含在某平面 \(\Pi\) 中。

## 五　两侧基本群和同一平面的孔

写 \(E=\mathbb R^3\setminus M_0\)。开集 \(E_t=\phi_t(E)\) 随 t 递增，取整数 t 的并即 \(\mathbb R^3\setminus C\)。当 \(s<t\) 时，包含 \(E_s\hookrightarrow E_t\) 是同伦等价，其同伦逆为 \(\phi_{t-s}\)，两个复合都用时间从 0 到 \(t-s\) 的流作同伦。环与同伦像紧，故
\[
               \pi_1(E)\cong\pi_1(\mathbb R^3\setminus C).             \tag{7}
\]
在 \(\Pi\) 上取坐标 y，法向坐标 u。用 \(u>-\operatorname{dist}(y,C)\) 和 \(u<\operatorname{dist}(y,C)\) 两开集覆盖右侧空间。各自可缩到 \(u=1,-1\) 的平面，交集缩到 \(\Pi\setminus C\)。故右侧基本群为自由群，秩为 \(\Pi\setminus C\) 的有界分量数。具体地，在交集每一分量选基点，用多基点 van Kampen 定理，两侧各自任意两基点间只有一个道路类，交集内的回路到两侧全平凡。得到两个顶点间每分量一条边的图的基本群。

对实体，先取 \(M_0\) 的一个开邻域 U 和连续回缩 \(q:U\to M_0\)，可由外管状领得到。由 (6)，\(P|_{M_0}\) 作为到自身的映射与恒等同伦。确实先沿流至充分大的 \(t_j\)，再将 \(\phi_{t_j}\) 与 P 在 U 内直线插值并复合 q。因此 \(M_0\) 与 C 同伦等价。在 \(U\cap\Pi\) 中可取包含 C 的紧连通光滑平面邻域 D，例如取支撑在其中且在 C 附近恒为一的光滑函数的正则超水平集，再取含 C 的分量。\(P\circ q\) 把 D 回缩到 C，故 \(\pi_1(C)\) 嵌入平面域的自由基本群，也为自由群（取对应的图覆盖）。

为校核秩，将外域加边界及无穷远点，所得紧三维流形与 E 有相同的一阶同调，加点不改变这一维同调，边界有领。对 \(S^3\) 中内外分解用 Mayer–Vietoris，连通性给出共同边界连通，三维基本类映到边界基本类，故两侧二阶同调为零。每侧 Euler 示性数是边界的一半，可由加倍所得闭定向三维流形的 Euler 示性数为零看出。于是边界亏格 p 正是两侧一阶同调的秩。由 (7)，\(\Pi\setminus C\) 有 p 个有界分量。

每个这样的分量 V 满足 \(\bar V\subset\operatorname{conv}(\partial V)\subset A\)，第一步可沿任一直线向两端走到首次出 V。由 (6)，V 与 \(M_0\) 不交而其边界在 \(M_0\) 中。于是 V 同时是 \(\Pi\setminus M_0\) 的有界分量。

若 \(p>0\)，则 A 在平面内有内点。流在 A 上等距，因为两点距离随时间不增且沿 \(t_j\) 回归。由三个不共线点，流在 A 上是平面刚体运动的限制，连续依时并保持 A 的面积重心。故或者全恒等，或者所有绕该重心的转动均出现。后一情形中 C 紧连通且对所有转动不变，只能是圆盘、闭圆环或其退化集，平面补集至多一个有界分量。因此 \(p\ge2\) 时 X 必在整个 A 上为零。此处不要求 I 为转动体，也没有把流的平面极限当成原来的实体。
