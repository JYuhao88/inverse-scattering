# 第 88 轮　差室的 Bessel 首零界及等号刚性

[第 78 轮](round-seventy-eight-geometry.md)的径向比较在球面范数上升时有效。一旦范数下降，该轮的单调量可能失去符号。本轮用两个相互控制的差值越过下降段，直到第一次球面范数为零。全室结论用到真实场在无穷远不衰减，等号也被排除。

## 1　物理结论

保留原题的固定 \(k>0\)、实单位入射方向 \(d\)、同一束 \(e^{ikd\cdot x}\)、零 Dirichlet 总场迹、散射场出射及全方向复远场相等。设两光滑有界非空连通障碍物 \(D_1,D_2\) 各自外域连通，且互不包含。记 \(G\) 为公共外域的无界分量，\(C\) 为任意一侧
\[
 Q_i=\operatorname{int}(\mathbb R^3\setminus G)\setminus\overline{D_i}
\]
的一个连通分量。取公开交点 \(p\in\partial C\cap\partial D_1\cap\partial D_2\cap\overline G\)。以 \(\nu_C\) 表示差室外法向，\(R_p=\max_{\overline C}|x-p|\)，\(j_{s,1}\) 表示普通 Bessel 函数 \(J_s\) 的首个正零点。两原障碍物外法向夹角为 \(\pi a/b\)，\(0<a<b\)，分数既约。则有
\[
 \boxed{\ (x-p)\cdot\nu_C(x)\ge0\quad\text{在 }\partial C\text{ 上几乎处处}
 \quad\Longrightarrow\quad kR_p>j_{b+3/2,1}.\ }                     \tag{1}
\]
凸差室自动满足左边。此处只对所选差室和所选中心要求法向符号。波数、入射方向和几何均不作扰动，也不限制谱重数。

在同一法向条件下，第 78 轮只给出 \(kR_p\ge\sqrt{(b+1)(b+4)}\)。两个阈值之间有严格间隔，见第 5 节。这缩小了单独半径判据允许的范围。尚未证明新排除区间内存在同时通过其余全部必要条件的几何。严格嵌套室没有这种公开交点，一般弯折的差室也未必有可用中心。

### 物理场为何满足比较所需的假设

沿用[第 6 轮的公开横交几何](../../experiments/danus/signed-runs/round6-edge/ca0fab4b1afd114f.md)。在同测非包含分支，公开交线由有限条光滑闭曲线组成，室为有界 Lipschitz 域，原壁的光滑面片在公开交线处横截。在以 \(s_i>0\) 表示第 \(i\) 个外域的坐标中，交线附近 \(G\) 是 \(s_1,s_2>0\) 的扇区，\(Q_i\) 是 \(s_i>0,s_{3-i}<0\) 的扇区。隐蔽空腔已计入填充体，论证不在空腔内认同两场。下文的全室积分只需整个室 Lipschitz，且中心附近为有限光滑面片。

取本侧物理总场 \(U_i\)。在本侧原壁有零迹，在另一壁的公开面片从 \(G\) 取迹也为零，因为同测经 Rellich 引理及唯一延拓给出两场在 \(G\) 相同。连续性给出棱边零值。总场在本侧外域解析且光滑至自己的光滑壁，因而在 \(\overline C\) 附近有光滑函数延拓。这里光滑延拓只用于求导，未断言延拓后在实体内仍解方程。每个实相
\[
 u=A\operatorname{Re}U_i+B\operatorname{Im}U_i,\qquad
 (A,B)\in\mathbb R^2\setminus\{0\},
\]
在整个本侧连通外域解析，沿 \(d\) 的远端是 \(A\cos(kr)+B\sin(kr)+O(1/r)\)，不趋于零。因此实相在任意室内独立，任一非零组合也不可能局部恒零。第 2 节会在所需的法向条件下直接排除无限阶消失。

回顾[角点计数](../../experiments/danus/signed-runs/round6-edge/frequency/212087e03406c919.md)。任一实相的首个非零齐次 Taylor 项 \(H_\ell\) 调和，并在两张切平面上消失。后一点由两侧面片的开扇形切向极限及多项式唯一性得到。沿交线切向取坐标 \(y\)，法截面坐标为 \(w\)。按 \(y\) 的次数从高至低消元，最高项 \(y^j P_{\ell-j}(w)\) 的系数须为二维调和多项式，在两条交线截痕上为零。正弦余弦展开迫使 \(\ell-j\) 为正整数，且 \((\ell-j)a/b\) 为整数。若原角度除以 \(\pi\) 是无理数，则根本没有非零首项。对既约角度，每个可用横向次数至多给一维，所以第 \(\ell\) 阶首项空间维数至多 \(\lfloor\ell/b\rfloor\)。

因此所有实相至少消失到 \(b\) 阶，取一非零实组合再消去 \(b\) 阶即可令 \(\ell\ge L=b+1\)。以下证明任意这种实相满足 \(kR_p>j_{L+1/2,1}\)。没有对一般弱角域本征函数假定 Taylor 光滑性。

## 2　带壁通量的径向系统

先平移令 \(p=0\)。设 \(C\) 是有界连通 Lipschitz 域，\(0\in\partial C\)，原点附近的壁由有限张经过原点的 \(C^2\) 曲面片组成，\(u\) 是光滑至闭室的非零实零迹解。主定理取 \(\Delta u+k^2u=0\)。为便于第 5 节使用，同步允许在所考察球中
\[
 \Delta u+V(x)u=0,\qquad
 r=|x|,\quad t=\log r,\quad K(t,\omega)=r^2V(r\omega).
\]
\(V\) 光滑，点号表示 \(t\) 导数。取正的径向上界 \(K_*(t)\)，满足
\[
 K\le K_*,\quad\dot K\le\dot K_*,\quad
 \dot K_*\ge2K_*,\qquad K_*,\dot K_*=O(r^2)\quad(r\downarrow0).
\]
在普通坐标中 \(K=K_*=k^2r^2\)。只在考察区域内要求 \(x\cdot\nu_C\ge0\) 几乎处处。设
\[
 v(t,\omega)=\sqrt r\,u(r\omega)\mathbf1_C(r\omega),\qquad
 a(t)=\|v(t,\cdot)\|_{L^2(S^2)} .
\]
下文球面一律用单位球面积元，记
\[
 \begin{split}
 E&=\int_{S^2}\left(|\nabla_S v|^2+\tfrac14 v^2-|\dot v|^2-Kv^2\right),\\
 F(t)&=\int_{\partial C\cap\{|x|\le r\}}
             (x\cdot\nu_C)|\partial_{\nu_C}u|^2\,dS .
 \end{split}
\]
令 \(F\) 右连续，故 \(dF\ge0\) 可以有原子。

**切球和不规则壁。** 在紧 \(t\) 区间，\(v\) 的补零函数有局部有界弱一阶导数，\(v^2\) 有局部有界弱二阶导数。对 Lipschitz 室分部积分，第一次边界项因零迹而消失，对平方再分部一次时一阶导数的迹也为零。故 \(a^2\) 局部 \(C^{1,1}\)。在室内 \(\ddot v+\Delta_Sv+(K-1/4)v=0\)。对平方的方程作球面积分，得到几乎处处的恒等式
\[
 \tfrac12(a^2)^{\cdot\cdot}=E+2\|\dot v\|_2^2 .                    \tag{2}
\]
另取
\[
 Z=2(x\cdot\nabla u)\nabla u-x(|\nabla u|^2-Vu^2)+u\nabla u .
\]
直接计算 \(\operatorname{div}Z=(2V+x\cdot\nabla V)u^2\)。其壁上外通量密度为 \((x\cdot\nu_C)|\partial_{\nu_C}u|^2\)，半径 \(r\) 的球面外通量积分为 \(-E\)。在 \(C\) 上用光滑径向截断乘 \(Z\) 作散度定理，截断向球指示函数逼近。余面积公式与一维 Lebesgue 微分给出几乎处处的等式，故取如下右连续局部有界变差代表
\[
 E=F-\int_{C\cap B_r}(2V+x\cdot\nabla V)u^2\,dx,\qquad
 dE=dF-\left(\int_{S^2}\dot K v^2\right)dt .                         \tag{3}
\]
这样即使某中间球面整片与壁重合，也保留了壁通量跳跃。没有对任意截出的 \(C\cap B_r\) 使用 Lipschitz 假设。局部变换时可在坐标邻域内取紧支径向截断，同一证明只涉及原壁。

在 \(a>0\) 的开区间上置
\[
 n=v/a,\quad e=\|\dot n\|_2^2,\quad \mu=\dot a/a,\quad
 P=E/a^2+K_*,\quad M=P+\mu^2,\quad
 H=\dot K_*-\int_{S^2}\dot K n^2\ge0 .
\]
\(\mu\) 局部 Lipschitz，\(n\) 在 \(L^2\) 中局部绝对连续且 \(\langle n,\dot n\rangle=0\) 几乎处处。由 (2)、(3) 得
\[
 \dot\mu=P-K_*+2e,\qquad
 dP=\frac{dF}{a^2}+\big[H-2\mu(P-K_*)\big]dt,\qquad
 dM=\frac{dF}{a^2}+(H+4\mu e)dt .                                   \tag{4}
\]

**起点与有限阶。** 实相在任意小邻域内非平凡。小半径时 \(K_*<1/4\)，(2) 给出 \((a^2)^{\cdot\cdot}/2\ge(1/4-K_*)a^2\)。光滑性给出 \((a^2)^{\cdot}\to0\) 于 \(t\to-\infty\)，故在这一小半径区间 \(a,\dot a>0\)。由 (3) 及 \(a\) 递增，
\[
 E(t)\ge-\int_{-\infty}^t\dot K_*(\tau)a(\tau)^2\,d\tau
       \ge-K_*(t)a(t)^2 .
\]
于是对固定的足够小半径 \(e^{t_0}\)，有 \(0<\mu(t)^2\le M(t)\le M(t_0)\) 于 \(t<t_0\)。积分给出 \(a(t)\ge a(t_0)\exp(\sqrt{M(t_0)}(t-t_0))\)，排除无限阶消失。

令 \(\ell\) 为消失阶。Lipschitz 图在原点内侧包含一截开实锥，非零首项在其中某个角帽上有正的模下界。结合 Taylor 上界给出 \(a\asymp r^{\ell+1/2}\)。域内有 \(\dot v=(\ell+1/2)v+O(r^{\ell+3/2})\)，从而 \(\mu\to\ell+1/2\)。经过原点的各面片满足 \(x\cdot\nu_C=O(r^2)\)，在球内面积 \(O(r^2)\)，故 \(F=O(r^{2\ell+2})\)，(3) 的体积分为 \(O(r^{2\ell+3})\)。结果为
\[
 \lim_{t\to-\infty}P=0,\qquad
 \lim_{t\to-\infty}M=(\ell+1/2)^2.                                \tag{5}
\]

## 3　跨越下降段的首零比较

令 \(1\le L\le\ell,\ s=L+1/2\)。取径向正则解
\[
 \ddot q=(s^2-K_*)q,\qquad q/r^s\longrightarrow1 .
\]
普通坐标下 \(q\) 是 \(J_s(kr)\) 的正常数倍，具体为 \(r^s\sum_{j\ge0}c_j(kr)^{2j}\)，\(c_0=1,\ c_j=-c_{j-1}/(4j(j+s))\)。此级数处处收敛。若 \(q\) 始终为正，则最终 \(\ddot q\le-q\) 迫使 \(\dot q\) 转负、\(q\) 在有限时间内过零。由常微分方程唯一性首零简单。一般上界时写 \(q=r^s w\)，取
\[
 w(r)=1-\frac1{2s}\int_0^r
     [1-(y/r)^{2s}]K_*(\log y)w(y)\,\frac{dy}{y}.
\]
右端在足够小区间的连续函数空间上为压缩映射，得 \(w=1+O(r^2)\)、\(\dot w=O(r^2)\)，随后按方程延拓。以 \(r_*\) 记所考察坐标范围内首次过零的半径，若无零则记 \(+\infty\)。

在 \(q>0\) 的初始段，令 \(B=\dot q/q\)。则
\[
 \dot B=s^2-K_*-B^2,\qquad
 (q^2\dot B)^{\cdot}=-q^2\dot K_*<0 .
\]
左侧原函数在负无穷趋于零，故 \(\dot B<0\)，并且 \(B\to s\) 于负无穷。

从负无穷开始，先在 \(a,q,\mu>0\) 的初始段比较。由 (4)、(5)，\(M\ge s^2\)。于是
\[
 z=\mu-B,\qquad \dot z+(\mu+B)z=M-s^2+2e\ge0 .
\]
乘以 \(aq\) 并用 \(aqz\to0\) 可得 \(z\ge0\)。关键是接下来改用
\[
 D=P-(s^2-B^2),\qquad W=a^2D .
\]
由 (4) 严格相消得
\[
 \boxed{\quad \dot z=W/a^2+2e,\qquad
           dW=dF+a^2\big(H-2\dot B z\big)dt .\quad}                 \tag{6}
\]
因 \(W\to0\) 于负无穷，初始段上 \(W\ge0\)。此后只要求 \(a,q>0\)。在始于 \(z,W\ge0\) 的任一这样的紧区间 \([t_1,t_2]\)，负部满足
\[
 z_-(t)\le\int_{t_1}^t W_-/a^2,\qquad
 W_-(t)\le\int_{t_1}^t(-2a^2\dot B)z_- .
\]
系数有界，\(dF\) 的跳跃只能增大 \(W\)。用积分型 Gronwall 不等式可得两负部全零。由此在共同首次过零之前 \(W,z\) 均非负且非减，特别有
\[
 ( \log(a/q))^{\cdot}=z\ge0 .                                      \tag{7}
\]
即使 \(\mu<0\)，(6) 仍有正确符号。由于在任意小固定半径上 \(a/q>0\)，由连续性 \(a\) 不可能先于 \(q\) 过零。若 \(R=\max_{\overline C}|x|\) 在所考察坐标内，则 \(a(\log R)=0\)，所以 \(r_*\le R\)。普通坐标下即为 \(kR\ge j_{s,1}\)。

## 4　端点刚性与严格性

假设 \(R=r_*\)。球内任一点沿射线向外走，到第一次离室时所经长度至多 \(R-r\)。室内梯度有界且离室处零迹，故 \(a\le C_0(R-r)\) 于末端。这里无需假定射线上不存在别的分段。由 \(q\) 的简单零点，\(a/q\) 有界。

倘若 \(W\) 在某个 \(r<R\) 取正值，则此后 \(W\ge c>0\)。于是 (6) 给出 \(\dot z\ge c'/ (R-r)^2\)。由于 \(dt=dr/r\)，在足够靠近末端处积分得到 \(z\ge c''/(R-r)\)，再次积分使 \(\log(a/q)\to+\infty\)，矛盾。故在 \(r<R\) 上 \(W\equiv0\)。端点 \(R\) 本身可以有壁通量原子，这里没有把该原子也置零。

由 (6) 各项同号且 \(\dot B<0\)，有 \(H=0\) 几乎处处、\(z\equiv0\)，进而 \(e=0\) 几乎处处。故 \(n\) 作为 \(L^2(S^2)\) 值函数恒定，\(a\) 是 \(q\) 的正常数倍，\(\ell=L\)。在第 2 节的内锥角帽上取 Taylor 极限，可得
\[
 u(r\omega)=r^{-1/2}q(\log r)\,H_L(\omega)
\]
在一块开锥内成立。这里 \(H_L\) 是首项齐次多项式在单位球上的限制，已用 \(q/r^s\to1\) 归一化。等式先在角帽上按 \(L^2\) 成立，再由连续性逐点成立。

普通坐标下，右端在 \(\mathbb R^3\setminus\{0\}\) 实解析，并且在无穷远一致为 \(O(1/r)\)。实际上 \(T(r)=\sqrt r\,q(\log r)\) 满足
\[
 T''+k^2T=(s^2-1/4)T/r^2,\qquad
 |(T'^2+k^2T^2)'|\le C r^{-2}(T'^2+k^2T^2).
\]
故 \(T\) 在 \(r\ge1\) 有界。若 \(u\) 是某连通无界开集 \(X\supset C,\ 0\notin X\) 上不趋于零的实解析函数的限制，解析恒等原理立即矛盾。本侧真实外域满足这些条件，得 (1)。

**抽象等号可达。** 给定 \(L\ge1\)，取 \(R=j_{L+1/2,1}/k\)，令 \(C\) 是球内方位角 \(0<\varphi<\pi/L\) 的扇域，\(H_L(x)=\operatorname{Im}(x_1+i x_2)^L\)。上式的分离解在此室非零、在壁上为零，级数表明其可在原点光滑延拓。平壁上 \(x\cdot\nu=0\)，球壁上为正。故单个抽象零迹模态仅凭消失阶及法向符号不能把首零阈值提高。此解在无穷远衰减，未实现物理单平面波，也未断言 (1) 在真实几何中最优。

## 5　球变换及多球 Robin 版本

以下为同一计算的推广。沿用[第 78 轮第 2 节](round-seventy-eight-geometry.md)的球变换，写作
\[
 x=T(y)=p+\frac{y+c|y|^2}{D_c},\quad
 D_c=1+2c\cdot y+|c|^2|y|^2,\quad \lambda=D_c^{-1},\quad
 \alpha=|c|,\quad r=|y|,\quad \alpha r<1 .
\]
变换由两次反演及一次平移组成。对变换后的室用 \(g(y)=\lambda^{1/2}u(T(y))\) 替换上文的 \(u\)。三维 Kelvin 恒等式给出 \(V=k^2\lambda^2\)。原点导数为恒等，消失阶不变。以 \(N\) 表示变换后原壁的外法向，要求在考察球内 \(y\cdot N\ge0\)。这在足够小球内可由同时局部凸化实现，较大球须核查。具体地，对室内为负、在 \(p\) 有单位外梯度 \(\nu\) 的局部定义函数 \(\psi\)，\(D_c\psi(T(y))\) 的 Hessian 在零点增加 \(2(c\cdot\nu)I\)。取两非对径外法向之和的充分大正倍数即可。

此时
\[
 K=\frac{k^2r^2}{D_c^2},\quad
 \dot K=\frac{2k^2r^2(1-\alpha^2 r^2)}{D_c^3},\quad
 K_*=\frac{k^2r^2}{(1-\alpha r)^4},\quad
 \dot K_*=\frac{2k^2r^2(1+\alpha r)}{(1-\alpha r)^5}.
\]
第 2 节的上界均成立。若 \(\alpha>0\)，每个半径上 \(\dot K<\dot K_*\) 除了单一方向。因此 \(a>0\) 时 \(H>0\)，第 4 节的等号条件不可能成立。若整个闭室落在这张坐标图的 \(\alpha r<1\) 范围内，取 \(R=\max_{\overline C}|T^{-1}(x)|\)，且法向条件在全室成立，则
\[
 r_*<R,\qquad \frac{kR}{(1-\alpha R)^2}>j_{s,1}.                    \tag{8}
\]
这里 \(\alpha=0\) 时严格性仍需真实场不衰减。第二式可取 \(\kappa=k/(1-\alpha R)^2\) 并比较 \(q\) 与正则解 \(q_0\propto J_s(\kappa r)\)。二者同取首项 \(r^s\)。在共同正区间上
\[
 (q_0\dot q-q\dot q_0)^{\cdot}
   =(\kappa^2r^2-K_*) q q_0\ge0 .
\]
初值为零，故 \(q/q_0\) 非减，\(r_*\ge j_{s,1}/\kappa\)。这次放大只用于一维比较。直接以 \(\kappa^2 r^2\) 代入 (6) 可能失去 \(\dot K\) 的上界。

**局部切球。** 保留第 78 轮关于各闭截球互不相交、末端球面与各原面及交线横截、消失阶和维数扣除的条件。对每个球单独求 \(q,B,r_*\)。把旧阈值替换为
\[
 \alpha R<1,\qquad
 \frac{1+\alpha R}{2(1-\alpha R)}\le\beta<s,\qquad
 R<r_*,\qquad B(\log R)>\beta .                                   \tag{9}
\]
令 \(A=T(B_R)\)，\(\Sigma=C\cap\partial A\)，\(\nu_A\) 指向球外，\(\rho(Ty)=[\beta D_c-(1-\alpha^2R^2)/2]/R\ge0\)。由保角尺度及 (7)，
\[
 \int_\Sigma(u\partial_{\nu_A}u-\rho u^2)\,dS
       =a^2(\mu-\beta)\ \ge\ a^2(B-\beta)>0 .
\]
此处 \(a,\mu,B\) 在 \(\log R\) 求值。通量公式来自 \(dS_x=(R\lambda)^2d\omega\) 和
\(\dot v=[(1-\alpha^2R^2)/(2D_c)]v+(R\lambda)^{3/2}\partial_{\nu_A}u\)。
末端横截保证切面计算及余域的迹定理适用。一般的中间球面仍按 (3) 处理。

在各交点取 \(L_i\)，扣去 \(d_i=\sum_{\ell<L_i}\lfloor\ell/b_i\rfloor\) 维。光滑面点取 \(L_i=1,d_i=0\)。由第 1 节的逐阶线性消元，至少保留 \(h=2-\sum_i d_i\) 个独立实相，要求 \(h\ge1\)。余室 \(W_0=C\setminus\bigcup_i\overline A_i\) 的二次型
\[
 \int_{W_0}(|\nabla u|^2-k^2u^2)\,dx+
        \sum_i\int_{\Sigma_i}\rho_i u^2\,dS
\]
在这些实相的非零组合上严格为负。因为总室能量差为零，逐球由 Green 公式减去的正是上述正通量差。故余室非空，限制映射单射，原面零迹、切面 Robin 的余室谱至少有 \(h\) 项严格小于 \(k^2\)。

**阈值改进是严格的。** 记 \(K_0=(s-\beta)(s+\beta+2)\)，\(\gamma=1/(s+\beta+2)\)，\(B_0=s-\gamma K_*\)。当 \(K_*\le K_0\) 时
\[
 \dot B_0+B_0^2-(s^2-K_*)\le
       \gamma^2 K_*(K_*-K_0)\le0 .
\]
在更早的半径严格为负。对 \(B-B_0\) 乘正积分因子 \(q\exp(\int B_0\,dt)\)，该因子在负无穷趋于零，故 \(B>B_0\ge\beta>0\)，从而 \(q\) 不会在该区间过零。即使在旧阈值 \(K_*=K_0\) 也满足 (9)，并由连续性延伸一段。特别取普通坐标和 \(\beta=1/2\)，得 \(j_{L+1/2,1}^2>L(L+3)\)。局部 Robin 检验仍须 \(B>\beta\)，不能只要求半径在首零之前。

## 6　闭交棱上的相位限制

设 \(\Gamma\) 是与 \(C\) 相邻的一条公开闭交棱。交角连续且恒取有理倍 \(\pi\)，故沿 \(\Gamma\) 恒定。以下论证假设每个 \(p\in\Gamma\) 都满足 (1) 的法向条件。沿棱边用弧长 \(\sigma\) 参数化。以本侧外法向和另一侧外法向在其正交补中的归一化投影作为光滑周期法截面标架，坐标记 \(w_1,w_2\)，沿棱切向为 \(y\)。第 \(b\) 阶复齐次项可写作
\[
 H_{b,p}(y,w)=h(\sigma)P_b(w),\qquad
 P_b(w)=\operatorname{Im}(w_2+iw_1)^b .
\]
确实 \(P_b\) 在两切面上消失，且第 1 节给出至多一维。允许 \(h=0\)。

若某点 \(\operatorname{Im}(\overline h h')=0\)，则有同一个非零实线性泛函 \(\Lambda:\mathbb C\to\mathbb R\) 使 \(\Lambda h=\Lambda h'=0\) 于该点。实相 \(\Lambda U_i\) 的 \(b\) 阶张量在该点为零，沿交棱求导也为零。这里对移动标架的求导项带因子 \(\Lambda h\)，故消失。沿曲线对环境的 \(b\) 阶导数求导，正是把 \(b+1\) 阶导数的一槽代入单位棱切向。因此实相的 \(b+1\) 阶齐次项不含 \(y\)。它必须调和且在两切平面上消失，而 \(b\ge2\) 不整除 \(b+1\)，故该项也为零。用 \(L=b+2\) 得
\[
 \operatorname{Im}(\overline h h')=0\quad\Longrightarrow\quad
 kR_p>j_{b+5/2,1}.                                                    \tag{10}
\]

若整条交棱都满足 \(kR_p\le j_{b+5/2,1}\)，则 \(h\) 无零，\(\operatorname{Im}(\overline h h')/|h|^2\) 连续且严格同号。其沿一周的积分是非零的 \(2\pi\) 整数倍。取法截面中固定的单位方向 \(w_*\) 严格指向差室扇区内部，避开 \(P_b\) 的有限条零线。利用标架把此方向沿棱移动并将棱线向室内推入距离 \(\epsilon\)。由横截、紧性和 Taylor 余项一致性，这条闭路在小 \(\epsilon>0\) 时位于 \(C\)，其上总场为
\[
 \epsilon^b\big(h(\sigma)P_b(w_*)+O(\epsilon)\big).
\]
故总场在该闭路上也有非零绕数。任意跨越它的室内连续圆盘都必须遇到总场零点，否则归一化相位延拓到圆盘会使边界绕数为零。

这样的圆盘确实存在。固定棱上一点作为原点。对任意非负光滑紧支函数 \(\phi\)，由 Lipschitz 域散度定理，
\[
 \frac{d}{dt}\int_{\mathbb R^3}\phi(x)\mathbf1_C(e^t x)\,dx
   =-e^{-3t}\int_{\partial C}\phi(e^{-t}y)y\cdot\nu_C(y)\,dS_y\le0 .
\]
故对于每个 \(0<\eta<1\)，有 \(\mathbf1_C(\eta x)\ge\mathbf1_C(x)\) 几乎处处。因此 \(\eta C\subset\overline C\)，由开性及 Lipschitz 图的内外侧分离，\(\eta C\subset C\)。把闭路沿此缩放同伦缩进原点的任意小横截坐标盒内。在该盒中 \(C\) 对应两个坐标的严格符号限制，因而可在其中把小闭路收缩为一点。

这给出从半径上限到室内相位缺陷的必要条件。真实场并无已知的一般无涡旋保证，故此步不产生普遍矛盾。下一项可检验的问题是，能否由同一对实相在室内的共同零集、整壁法导及外域出射条件，限制这里强制出现的绕数。不得仅凭差室可缩就断言非零场在其中处处存在连续辐角。

## 7　验证边界

[Danus 事实 5eb1931c41e4f95a](../../experiments/danus/signed-runs/round88-bessel/5eb1931c41e4f95a.md)及其[独立文字审查](../../experiments/danus/signed-runs/round88-bessel/verification.json)覆盖有限消失阶前提下，普通坐标的抽象首零界与不衰减蕴含的严格性。[入图回执](../../experiments/danus/signed-runs/round88-bessel/receipt.json)与[校验清单](../../experiments/danus/signed-runs/round88-bessel/SHA256SUMS)随附。第 1 节的物理应用还依赖此前交棱几何。第 2 节的直接有限阶证明、第 4 节等号模型、第 5 节推广和第 6 节绕数推论属于本稿书面推导，未由上述独立文字审查覆盖。这里没有 Lean 内核验证，也未获得一般唯一性或物理反例。
