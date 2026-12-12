# 第二十二轮　最小凸载体上的不可去方向与近球四次壁

[第十九轮实延拓载体](round-nineteen-density.md) · [第十九轮椭圆切片](round-nineteen-extension.md) · [第二十一轮低壁解析与载体剥离](round-twenty-one-pencil.md) · [第二十一轮单方半径定理](round-twenty-one-double.md)

**结论。** 保留一束实平面波、一个固定正频率、完整复远场。把重构的远区总场延拓到最小凸载体 \(K\) 外，不要求它在 \(\partial K\) 有任何边值或增长界。在每个暴露点，至少一个切向上的**整个径向右半平面**都不可能出现下文的非特征横截解析零面。若参考物是单位球的实特殊四次扰动，五项系数范数各不超过 \(\epsilon\le 1/1024\)，则 \(K\subset B_{8\sqrt\epsilon}\)，这个估计与 \(k,d\) 无关。对任意相对位置的同远场比较体，若伸出这个球，它本身在球外必有一张严格支撑的实解析开片。

这把“遇到解析片就把那里向内切一点”的局部做法换成一次全局极值检验。一般单值延拓载体可能有割面，两侧的实延拓可以不一致。凸性使相容性可证。代价是最小凸载体只反映从无穷远看到的障碍，不能当作任意真实障碍物的内核，也不能把载体边界当作声软壁。

后续的[谱宽检验](round-twenty-two-width.md)把第 4 节的常数从 8 改进到 25/16。这里保留原始证明及其审稿记录。

## 1　从远场定义最小凸载体

[Danus 事实 81cd4cba6bdabd31](../../experiments/danus/signed-runs/round22-carrier/81cd4cba6bdabd31.md) · [核验 d5ce96ef21bad55a](../../experiments/danus/signed-runs/round22-carrier/verification.json)

取非空有界连通光滑障碍物，外域连通。令 \(U=e^{ikd\cdot x}+U^s\) 为物理总场，其中 \(k>0\)，\(d\) 为实单位向量，壁上零 Dirichlet 迹，\(U^s\) 满足 Sommerfeld 出射条件。称紧凸集为一份凸载体，若在其补集上有单值 Helmholtz 解，在无穷远处与 \(U\) 一致。由 Rellich 引理，照明和全观测方向的复远场决定远区解。关于实分支的旧约束另见[口袋与散射支撑](../pocket-branch-scattering-support.md)。

障碍物闭凸包是一份载体。任意两份紧凸载体的并的补集连通。事实上，从并集外任一点对两份载体分别取严格分离法向，沿这两个法向共同垂直的方向走射线，一直留在补集并到达远球。故两份解在全部交叠区域一致。于是所有解可以粘在所有补集的并上，得到在所有载体交集 \(K\) 外的同一解 \(u\)。若 \(K\) 空，出射修正是整空间的出射解，必为零，违反单位模入射的零壁迹。故 \(K\) 非空，且是最小紧凸载体。

固定任一暴露点 \(p\in K\) 和暴露单位法向 \(n\)，即对 \(K\) 内所有 \(y\ne p\) 有 \(n\cdot(y-p)<0\)。**不存在**一个穿过 \(p\) 的实解析 Helmholtz 解，在实上半球 \(n\cdot(x-p)>0\) 上与 \(u\) 相合。

为证这一点，设半径 \(R\) 的球上有这种延拓。取 \(\eta>0\) 很小，使
\[
 H=\{x:n\cdot(x-p)>-\eta\},\qquad K\cap H\subset B_{R/4}(p).
\]
这由暴露性和紧性保证。在 \(B_R(p)\cap H\) 内去掉 \(K\)，余集连通。半径 \(R/3\) 至 \(R\) 的外层可在固定半径旋向 \(n\) 再径向移动，内层各点可沿垂直于 \(n\) 和某严格分离法向的直线走到外层。故延拓在整个交叠区相合，能把 \(K\) 改成严格较小的 \(K\setminus H\)，矛盾。这里用的是严格暴露，不要求 \(K\) 有内点或 \(\partial K\) 正则。

## 2　单个横截零面足以消除高端奇性

令
\[
 \mathcal T=\{Z=X+iV:\delta(Z)>0\},\qquad
 \delta(Z)=n\cdot(X-p)-|V-(V\cdot n)n|.
\]
这是凸域，几何意义是整个特征圆盘在支撑平面上方。\(u\) 的实上半空间分支唯一延为 \(\mathcal T\) 上的全纯 Helmholtz 解 \(F\)。

具体地，给任意 \(\eta>0\)，将 \(u-e^{ikd\cdot x}\) 乘一份在 \(K\) 邻近为零、在 \(K\) 的 \(\eta/2\) 邻域以外为一的截断，补零为光滑出射场。其紧源与出射基本解的卷积等于此场。在 \(\delta>\eta\) 处，对源点 \(y\) 采用 \((Z-y)^2\) 的主平方根。若平方落在非正实轴，则 \((X-y)\cdot V=0,\ |X-y|\le|V|\)，投影得 \(n\cdot(X-y)\le|V-(V\cdot n)n|\)，矛盾。故卷积加回入射给全纯延拓。不同截断和不同 \(\eta\) 的公式在交叠凸域由实开集的相合性一致。由此得到 \(F\)，另记 \(G(Z)=\overline{F(\bar Z)}\)。

对实单位切向 \(t\perp n\)，记
\[
 L=n+i t,\qquad Z_0=p+cL,\qquad \Re c>0.
\]
这里 \(\delta(Z_0)=0\) 且 \(d\delta=\Re(L\cdot dZ)\)。设 \(S\) 是穿过 \(Z_0\) 的光滑复解析超曲面芽，复法向 \(g\) 满足
\[
 g\cdot g\ne0,\qquad g\cdot L\ne0. \tag{1}
\]
若 \(F\) 在 \(S\cap\mathcal T\) 局部恒零，则 \(F\) 在 \(Z_0\) 有环境全纯延拓。这个命题对 \(G\) 同样成立。式 (1) 完全由给定的零面检验，没有预设 \(\nabla F(Z_0)\) 存在。

### 2.1　把第十九轮的切片向内平移

沿用 [6981f415601c226b](../../experiments/danus/signed-runs/round19-elliptic/6981f415601c226b.md) 的复正交变换。令
\[
 N=g/\sqrt{g\cdot g},\qquad \lambda=L\cdot N,\qquad
 \rho=1/\lambda,\qquad L=\lambda(N+iE).
\]
因 \(L^2=0\)，\(E,N\) 正交归一，用 \(B\) 补成复双线性正交基。取
\[
 Z=Z_0+\rho(Ez_1+Bz_2+Nz_3),\qquad S:\ z_3=h(z_1,z_2),\quad h(0)=dh(0)=0.
\]
在原点 \(d\delta=\Re(i\,dz_1+dz_3)\)。对实 \(x=(x_1,x_2), r\ge0\) 使用**平移后的**切片
\[
 z_1=x_1-iC|x|^2-i\varepsilon,\qquad z_2=x_2,\qquad
 z_3=h(z_1,z_2)+r. \tag{2}
\]
统一取小的 \(\varepsilon>0\)。先在 \(r=\varepsilon=0\) 选大 \(C\)，使净距的二次项为 \(C|x|^2\) 加一个与 \(C\) 无关的二次型，且总和严格大于 \(|x|^2\)（\(x\ne0\)）。由于 \(r,\varepsilon\) 两个方向的一阶导在原点都是一，收小固定半球即可保证
\[
 \delta\ge |x|^2+(r+\varepsilon)/2.
\]
于是每个移位闭半球都严格在 \(\mathcal T\) 内，底面在 \(S\) 上。式 (2) 复化时把 \(|x|^2\) 写成 \(x_1^2+x_2^2\)。所得坐标映射在共同小邻域一致局部可逆。

### 2.2　从外环取得统一界

记各移位切片的拉回为 \(w_\varepsilon\)。它有底部零迹。方程乘 \(\rho^2\) 后写成
\[
 \operatorname{div}(A_\varepsilon\nabla w_\varepsilon)
    +b_\varepsilon\cdot\nabla w_\varepsilon+c_\varepsilon w_\varepsilon=0 .
\]
未移位原点处主矩阵为恒等，故在共同小半球上一致强椭圆，系数允许复数，用配对的实部。各阶系数导数有统一的 \(M D^j j!\) 界。注意到此仍完全不知道中心附近 \(w_\varepsilon\) 随 \(\varepsilon\downarrow0\) 如何增长。

固定半球外环的像在 \(\varepsilon=0\) 仍紧含于 \(\mathcal T\)，所以外环上的场及其各固定阶导数一致有界。乘一个只在外环有导数、内层为一、近球冠为零的截断。所得函数在整个边界为零，方程右端由外环给出统一 \(L^2\) 界。用其共轭测试并取实部，利用小半球上的 Poincaré 常数与半径成正比，吸收一阶和零阶项。于是 \(w_\varepsilon\) 在固定内半球的 \(H^1\) 范数统一有界。与直接把场在中心处连续作为前提相比，这里只使用了零面和方程。

为明确后续估计的统一性，令 \(T_j(s)\) 为 \(j\) 阶切向导数在半径 \(s\) 半球上的最大 \(H^1\) 范数。切向微分保留底部零迹，用梯度界 \(O(1/\eta)\) 的截断做能量估计，与第十九轮相同，
\[
 T_j(s)\le C_1\left[\eta^{-1}T_{j-1}(s+\eta)+
 M\sum_{i=1}^j {j\choose i}D^i i!\,T_{j-i}(s+\eta)\right].
\]
固定 \(m\)，取 \(\eta=s_0/(m+1)\)，在 \(2s_0-j\eta\) 上递推，利用 \({j\choose i}i!\le m^i\)，得 \(T_j\le(C_2m)^jT_0(2s_0)\)。解出纯二阶法向导数，按法向阶 \(l\) 归纳，总阶 \(j\le m\) 的 \(L^2\) 界为常数乘 \((C_3m)^j C_4^l\)，因为方程右端每个场因子法向阶至多 \(l-1\)。取 \(m=j+2\)，三维 \(H^2\) 嵌入给出上确界阶乘界 \(C_5 C_6^j j!\)。

在底部中心展开 Taylor 级数，得共同复小多圆盘上的一致有界延拓。取 \(\varepsilon\downarrow0\) 的局部一致收敛子列，在未移位切片 \(r>0\) 的实开集上用内点连续性核对极限。逆变换后，由全实片唯一性及局部凸侧连通性，极限给出与 \(F\) 在 \(\mathcal T\) 内相合的环境延拓。

## 3　全方位检验与一整个不可去方向

从 [812d0797798a29ae](../../experiments/danus/signed-runs/round19-leaf/812d0797798a29ae.md) 还需两步。首先给定 \(t\)，若在某个 \(c\) 可去，则在整个 \(\Re c>0\) 都可去。沿其中一条紧路径取有限串半径 \(4r\) 的参数盘，将所有中心参数的场点移到 \(p+cL+\varepsilon n\)，其净距均为 \(\varepsilon\)。Taylor 系数 \(\partial^\beta F/\beta!\)，\(m=|\beta|\)，在各参数盘上全纯，Cauchy 估计给出
\[
 M_\varepsilon(b\varepsilon)^{-m}.
\]
这里 \(M_\varepsilon\) 可任意快增长，只要求每个固定 \(\varepsilon>0\) 有限。起始点的延拓给出 \(M_\varepsilon b_1^{-m}\) 的改进界，\(b_1>0\) 固定。相邻中心距离小于 \(r\)，在 \(r,2r,4r\) 三个半径使用三圆定理，经 \(j\) 步到终点的界为
\[
 M_\varepsilon\big[b_1^\theta(b\varepsilon)^{1-\theta}\big]^{-m},\qquad
 \theta=2^{-j}.
\]
先固定 \(\varepsilon\) 再看 Taylor 级数，前因子不影响收敛半径。括号内的半径除以 \(\varepsilon\) 趋于无穷，故一次足够小的正移位已足以越过终点，用凸域的一致性核对延拓。

其次若每个 \(t\) 都存在一处可去，传递到同一个小实半径 \(c>0\)，令 \(y=p+cn\)。此时 \(F\) 在紧盘 \(\{y+i a:a\perp n,\ |a|\le c\}\) 邻近全纯。内点原在 \(\mathcal T\)，缘点已可去，各延拓球的非空交集可在中心连段的盘内点核对。构造概率球面平均
\[
 M(z,s)=\operatorname{avg}_{(a,b)\in S^2\subset n^\perp\times\mathbb R}
             e^{iks b} F(z+i s a).
\]
在 \(z=y\) 及 \(s\in[0,c]\) 的联合邻域内全纯。对小 \(s\)，由球面偶矩和调和提升 \(e^{kw}u(x)\)，
\[
 M(z,s)=\sum_{j\ge0}\frac{s^{2j}\partial_n^{2j}F(z)}{(2j+1)!},
 \qquad u(z-sn)=\partial_s(sM(z,s))-s\partial_n M(z,s)
\]
其中后一式先对实 \(z\) 使用。在 \(y\) 略上方的实开集，两边都能沿整段延至 \(s=c\)。右边于是给出在 \(p\) 处与实上半球相合的解析解，违反第 1 节。

因此至少有一个 \(t\)，对其**所有** \(\Re c>0\)，不存在满足式 (1) 且在 \(\mathcal T\) 这侧为 \(F\) 零面的光滑复解析超曲面。对 \(F,G\) 的共同零面，由共轭交换 \(t,-t\) 及 \(c,\bar c\)，每个闭半圆中均有一个这样的坏方向。未证明该方向的每个端点都是同一类奇性，也未把离散例外角丢掉。

## 4　实特殊四次壁的显式载体上界

[Danus 事实 1f6267cdf5a4fe35](../../experiments/danus/signed-runs/round22-darboux/1f6267cdf5a4fe35.md) · [核验 0c1ebf1453a73fa8](../../experiments/danus/signed-runs/round22-darboux/verification.json)

设 \(0<\epsilon\le 1/1024\)，
\[
 D(z)=z^2-1+a(z^2)^2+(\ell\cdot z)z^2+z\cdot Jz+v\cdot z+q,
\quad
 |a|,\ |\ell|,\ \|J\|_{\mathrm{op}},\ |v|,\ |q|\le\epsilon
\]
其中系数均实，\(J\) 对称，\(z^2=z\cdot z\)。取
\[
 O=\{x\in\mathbb R^3:|x|<11/10,\ D(x)<0\}.
\]
对其任一实际实验，第 1 节的最小凸载体满足
\[
                         \boxed{K\subset B_{8\sqrt\epsilon}}. \tag{3}
\]
这是关于真实延拓的局部化，不要求频率落在某个频带内。球面一例可令 \(\epsilon\downarrow0\) 得 \(K=\{0\}\)。

### 4.1　实侧几何和初始载体

在半径 \(11/10\) 的闭球上直接微分，有
\[
 \begin{aligned}
 |D(x)-(x^2-1)|&\le7\epsilon,&
 |\nabla D(x)/2-x|&\le7\epsilon,\\
 \|\operatorname{Hess}D(x)/2-\mathrm{Id}\|&\le12\epsilon,&
 |\ell+4ax|&\le(11/2)\epsilon .
 \end{aligned}
\]
例如半径 \(s\) 上梯度与 Hessian 的半扰动分别不超过
\(\epsilon(2s^3+3s^2/2+s+1/2)\)、\(\epsilon(6s^2+3s+1)\)。
故 \(D\) 在此实球内严格凸，在原点负，在球面正。边界是正则严格凸实解析闭曲面。

由[解析 Dirichlet 壁的真实延拓](round-twenty-one-pencil.md)，\(U\) 穿过整张实壁。该步的机制是拉平实解析壁，在小半盒作局部切向平移，拉回算子系数对平移参数解析，Dirichlet 逆算子由强制性和 Neumann 级数给出切向解析估计。再用方程递推法向阶，和第 2.2 节一样得到全阶阶乘界。各片缩到法向管的乘积小盒，重叠处沿每条法向小线段从实外侧核对，能粘成完整的薄领。故 \(\bar O\) 关于原点向内作一次充分小的位似仍是一份载体，最小 \(K\subset O\)。在薄领和实外域，上述分支 \(u\) 与实际总场一致。

### 4.2　从 \(K\) 上的极值点到每一个方位

取 \(p\in K\) 最大化 \(D\)。反设 \(|p|\ge7\sqrt\epsilon\)，记
\[
 \begin{gathered}
 \delta_0=-D(p)>0,\quad g=\tfrac12|\nabla D(p)|,\quad
 n=\nabla D(p)/(2g),\quad
 R=\tfrac12\operatorname{Hess}D(p)-\mathrm{Id},\quad b=\ell+4ap.
 \end{gathered}
\]
则
\[
 \delta_0\le1.007,\qquad g\ge(7-7/32)\sqrt\epsilon,\qquad
 g^2/\delta_0>45\epsilon .
\]
严格凸性和 \(D(y)\le D(p)\) 使 \(n\) 严格暴露 \(p\)。

固定任一 \(t\perp n,\ |t|=1\)，对 \(0\le\sigma\le1\) 置 \(w=n+i\sigma t,\ m=1-\sigma^2\)。在 \(h\ne0\) 有精确公式
\[
 h^2D(p+w/h)=
 -\delta_0 h^2+2g h+m+w\cdot Rw+\frac{m(b\cdot w)}{h}+\frac{a m^2}{h^2}.
 \tag{4}
\]
前三项的正根 \(H=(g+\sqrt{g^2+\delta_0m})/\delta_0\)，另一根非正。在 \(|h-H|=H/2\)，前三项之模至少为 \(\delta_0H^2/4\ge g^2/\delta_0\)。因为 \(H\ge\sqrt{m/\delta_0}\)、\(|b\cdot w|\le |b|\) 且 \(w\) 的 Hermitian 模至多 \(\sqrt2\)，后三项模之和不超过
\[
 24\epsilon+11\epsilon\sqrt{\delta_0}+4\epsilon\delta_0 <40\epsilon .
\]
Rouché 定理给圆盘中恰好一个简单根 \(h(\sigma)\)，可沿参数连续选择，\(\Re h>H/2\ge g/\delta_0\)。

在 \(\sigma=0\) 时由共轭得实正根。它是最大的正根，因为 \(h\ge3H/2\) 时上面的主项下界和误差上界仍成立。因此 \(p+n/h(0)\) 是沿正法向的第一次出界，在 \(\partial O\) 上，不能误用四次式的另一实分支。

令 \(Z(\sigma)=p+w/h(\sigma)\)，取 \(c=1/h(\sigma)\)。实支撑高度为 \(\Re c\)，虚部的切向长度为 \(\sigma\Re c\)，故 \(\sigma<1\) 时沿整条路径位于第 2 节的 \(\mathcal T\)。实起点在 \(U\) 的真实零壁上，实开片复化后 \(F\) 在高端 \(D=0\) 的相对开集上恒零。式 (4) 根简单，故路径全程正则，由恒等定理沿途保持零迹。这一步并不需要整个仿射复曲面无奇点。

### 4.3　端点的两个检验

在 \(\sigma=1\)，简单根已给出 \(\nabla D(Z(1))\cdot L\ne0\)。再设
\[
 h=h(1),\quad \gamma=gh,\quad \chi=(b\cdot L)/h .
\]
利用 \(L^2=0\) 有
\[
 V=\tfrac h2\nabla D(p+L/h)=\gamma n+(1+\chi)L+RL,\qquad
 \Re\gamma>45\epsilon,\qquad |\chi|\le\tfrac{11}2\epsilon\delta_0/g<0.026.
\]
前两项的双线性平方之模为 \(|\gamma|\,|\gamma+2(1+\chi)|>1.94|\gamma|\)。加入 \(RL\) 引起的误差至多
\[
 2\sqrt2\,\|R\|\,|\gamma|+4\|R\|\,|1+\chi|+2\|R\|^2
 \le0.034|\gamma|+50\epsilon .
\]
这严格小于前一界，故 \(V^2\ne0\)。由于支撑净距的复法向 \(L\) 是空向量，它不能平行于高端法向。于是 \(\delta\) 限制到高端 \(D=0\) 是次浸没，其正侧局部连通。趋近路径上的开零芽延续到这个局部正侧。

任意 \(t\) 都得到了第 3 节不允许整圈都存在的解析零面，矛盾。故 \(|p|<7\sqrt\epsilon\)。由 \(D(y)\le D(p)\) 推出
\[
           |y|^2\le |p|^2+14\epsilon<63\epsilon<64\epsilon
                       \qquad(y\in K),
\]
得式 (3)。

## 5　对同数据比较体能得出什么

令 \(I\) 是另一非空有界连通光滑开体，外域连通，给出与 \(O\) 在上述一次实验完全相同的复远场。无论 \(I\) 和 \(O\) 是横交、相切或嵌套，均有以下推论。

* 若 \(\bar I\not\subset K\)，则 \(\partial I\) 在 \(K\) 外有一张严格支撑、实解析的开片。故物理壁处处没有实解析开片的 \(I\) 必须满足 \(\bar I\subset K\)。
* 若 \(\bar I\not\subset\overline B_{8\sqrt\epsilon}\)，则这样一张严格支撑、实解析的开片可取在闭球以外。

证明时分别取 \(K'=K\) 和 \(K'=\overline B_{8\sqrt\epsilon}\)。若 \(\bar I\) 有一点在 \(K'\) 外，严格分离给出一个开方向帽，其上 \(h_I(n)>h_{K'}(n)\)，\(h\) 表示支撑高度。在此帽内可同时选择唯一极大点和 Gauss 映射正则值。前者由支撑函数的局部 Lipschitz 性和 Rademacher 定理得到，在对应开锥中取可微方向，每个极大点都必须等于函数梯度。后者的异常方向由 Sard 定理知球面积为零。支撑处的 \(Dn\) 半正定又可逆，故正定。由 Gauss 局部逆和远离极大点处的紧分离性，附近仍为唯一严格支撑点，并保留对 \(K'\) 的统一高度差。

在这张开片的外侧小领内，每个点可以沿对应支撑射线直接走到无穷远，避开 \(\bar I\) 和 \(K'\)。Rellich 和唯一延拓给出此处 \(I\) 的真实总场等于 \(u\)。因为开片在 \(K\) 外，\(u\) 已在其整邻域实解析，并在片上取零迹。其法向导数不能在任何开子片上也恒零，否则零 Cauchy 数据和唯一延拓会消灭入射总场。在法向导数非零处，选取适当常相位的实分量并用实解析隐函数定理，得到所需实解析开片。

**这里的暴露专指比较体 \(I\) 自身。** 不要求该片属于两体的无界公共外域边界。特别在 \(I\) 被 \(O\) 严格包含时，从片上到无穷远的路径可以穿过 \(O\) 的实壁，核对的是最小凸载体外的延拓分支。不能在路径经过的整个区域使用 \(O\) 的原物理解。

**附加尺度推论。** 在 [b404ba17720b2f62](../../experiments/danus/signed-runs/round21-radius/b404ba17720b2f62.md) 第 5 步规定的整数检验通过的条件下，若
\[
 k\sqrt\epsilon\le5/16,
\]
任何不同的同远场体 \(I\) 都必须有第二项的球外解析支撑片。因为整个 \(I\) 落入闭球时 \(kR\le8k\sqrt\epsilon\le5/2\)，[第二十一轮半径定理](round-twenty-one-double.md) 已排除不同体。整数检验的实际执行由上一轮的独立记录支持，本节未重跑。式 (3) 和前两个支撑片结论均不使用这组整数检验。

## 6　仍不能怎样迭代

上一轮从几何上同时得到两处低壁解析时，可以向内缩小局部载体。但缩掉的部分不再是物理零迹边界。任意极大单值实延拓也可能在割面两侧给出不同的解析值。第 1 节只在凸载体的暴露帽上证明相容，第 2 节需要一个确实到达给定分支的横截解析零面。第 4 节的全角路径只对上述系数范围内的实参考壁建立，任意四次壁还需处理复杂分支和特征退化。即使式 (3) 给出很小的 \(K\)，同数据比较体仍可能伸出 \(K\) 并携带实解析开片。没有排除这类比较体，也没有得到一般唯一性或严格反例。

上述延拓、局部椭圆估计和四次式根选择均为书面推导，未做 Lean 内核验证。
