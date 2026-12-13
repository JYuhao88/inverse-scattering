# 第六十轮　允许任意小球内结构及弯曲长臂的单波唯一性

[第 59 轮径向能量](round-fifty-nine-phase.md) · [第 52 轮稀疏直管](round-fifty-two-tube.md) · [第 45 轮单体容量](round-forty-five-optical.md)

## 1　结果及证据边界

取任意 \(k>0\)、实单位向量 \(d\)。两体 \(D,O\) 是三维非空有界连通光滑域，各自外域连通。同一 \(e^{ikd\cdot x}\) 入射下，外域总场满足 Helmholtz 方程、零 Dirichlet 迹，散射部分满足 Sommerfeld 出射条件。匹配指全部观察方向的复散射远场相等。平移共同原点并除去入射的共同常相位，以 \(k\) 乘物理长度，下文均用波数一的坐标。

球面面积平均记为 \(\langle\cdot\rangle\)。对正 Lipschitz 径向图 \(R(u)\)，定义
\[
 J_d(R)=\left\langle R+4|\nabla_S\sqrt R|^2+
   R|\nabla_S((1-d\cdot u)R)|^2\right\rangle,\qquad
 \tau=2^{1/3}\pi.                                                       \tag{1}
\]

**定理 A。** 令 \(0<a<a_0\)，假设
\[
       F=\bar D\cup\overline B_a(0)=\{ru:0\le r\le R(u),\ u\in S^2\}
\]
有上述正 Lipschitz 径向图。若存在不同匹配体，则
\[
                              J_d(R)\ge\tau-C\sqrt a .                   \tag{2}
\]
常数 \(a_0>0,C<\infty\) 均为绝对常数，与最大半径、Lipschitz 常数、壁曲率、拓扑及比较体无关。小球中不再约束 \(D\) 的壁形状，原点甚至无需属于 \(D\)。检验只需一方，另一方可以相交、相切或严格包围。式 (2) 在固定正裕量下给出排除，本文没有把绝对常数优化为数值阈值。

**定理 B。** 允许先在几何上拉回参考体。设 \(x=T(y)\) 是全空间光滑微分同胚，\(|y|\ge4\) 时 \(T(y)=y\)，且
\[
     \|DT^{\mathsf T}DT-I\|+|y|\,\|D^2T\|\le\epsilon.
\]
假设 \(\overline{T^{-1}D}\cup\overline B_a(0)\) 有正 Lipschitz 径向图 \(R\)。当 \(a,\epsilon\) 足够小时，不同匹配仍强制
\[
                        J_d(R)\ge\tau-C(\sqrt a+\epsilon).              \tag{3}
\]
这是物理散射估计的稳定性。Helmholtz 方程始终在原来的 \(x\) 空间使用。条件不要求 \(DT\) 在全部尺度一致逼近单位阵。

**几何后果。** 第 7 节给出完全没有星心、边界属可任意指定、包含半径 \(0.7\) 球且最小包围圆柱半径可任意大的例子。每个实入射方向各自一束即可对全部允许比较体唯一。这里的无统一尺寸上界是指没有统一的最大距离限制。式 (1) 仍有整体能量门槛，尤其会控制伸长部分的角宽和体积。

**审查状态。** 定理 A 的[自足英文稿](../../experiments/danus/signed-runs/round60-physical/proposal.json)有[本地文字判定](../../experiments/danus/signed-runs/round60-physical/gateway-error/verification.json) `correct`。原生核验进程随后记录了提示被标记的错误，[网关回执](../../experiments/danus/signed-runs/round60-physical/gateway-error/receipt.json)为 HTTP 500，无有效事实编号。定理 B 和例子为本文的独立纸笔推论。三者均未作 Lean 内核核验，也未列为 Danus 已接受事实。

## 2　再查第 59 轮的容量比较

记 \(X=\mathbb R^3\setminus\bar D\)，\(p=e^{id\cdot x}\)，参考总场 \(U=p+s\)。令 \(G\) 是两体公共外域的无界分量，\(K=\mathbb R^3\setminus G\)。容量用球容量等于其半径的归一，等价于 Dirichlet 能量除以 \(4\pi\)。若两体不同且匹配，则
\[
                              \operatorname{cap}(K)>\tau .             \tag{4}
\]
这里不需要某一张实体墙完全暴露。Rellich 引理和连通延拓只给出两总场在 \(G\) 相同。由连续性，它们在 \(\partial G\) 都为零。至少一方 \(I\) 有非空 \(Q=\operatorname{int}K\setminus\bar I\)。其总场的两个实相在 \(Q\) 任一开片独立，否则由 \(I\) 的连通外域延拓到无穷远，入射实相便被衰减场完全抵消。取一个非零且在 \(Q\) 上均值零的实组合。正负两部分在各自严格符号开集上属于 \(H^1_0\)，因为向零截断至高度 \(\epsilon\) 时有紧支撑，并在 \(H^1\) 中收敛。测试方程给两者的 Dirichlet 商都是一。Faber–Krahn 给两开集各至少有半径 \(\pi\) 球的体积。再计入 \(|I|>0\)，等容容量不等式给 (4)。这一严格性不依赖任何裂缝处的正则边界定理。

另行复算上一轮的相位符号。在正光滑径向图的外域取 \(w=r e^{-ir}s\)。有
\[
 \partial_r(r|w_r|^2-r^{-1}|\nabla_Sw|^2)
 +\operatorname{div}_S(2r^{-1}\Re(\bar w_r\nabla_S w))
 =|w_r|^2+r^{-2}|\nabla_S w|^2 .
\]
变下限 \(R(u)\) 带来的角导项为正号，配合边界 \(w=-R e^{-i(1-d\cdot u)R}\) 得
\[
 \frac1{4\pi}\int_X |\nabla(e^{-ir}s)|^2+
 \left\langle\left(R+\frac{|\nabla_S R|^2}{R}\right)|w_r(R,u)|^2\right\rangle
 =J_d(R).
\]
只把 \(|s|\) 从 \(G\) 延为 \(K\) 内的一，才能由此控制填充体容量。直接把 \(e^{-ir}s\) 延为常值通常会有跳跃。另一个核查点是当上述径向图仅属于填球后的 \(F\) 时，原始散射场并不在新加的球面满足声软迹。以下从实际物理壁重新推导，避免该问题。

## 3　角积分与截断入射

证明定理 A 时可假定 \(J_d(R)\le\tau\)。先在填充图 \(F\) 上记
\[
 r=|x|,\quad u=x/r,\quad \rho_0=x\cdot\nu,\quad \delta_0=r-d\cdot x,\qquad
 T_0=\frac{1+\delta_0^2}{\rho_0}+2\delta_0 d\cdot\nu .
\]
\(\nu\) 始终指实体外法向。第 59 轮的几何式可直接复算为
\[
 \int_{\partial F} T_0\,dS=4\pi J_d(R),\qquad
 \int_{\partial F}\left(1+\frac{1+\delta_0^2}{\rho_0}\right)dS\le C.    \tag{5}
\]
事实上 \(dS/\rho_0=(R+|\nabla_S R|^2/R)dS_u\)，而第二项的积分由散度定理等于 \(-2\int_F(1-d\cdot u)\)。由 (1) 展开，交叉项为
\(-\tfrac23(1-z)\nabla_S(R^3)\cdot\nabla_S z,\ z=d\cdot u\)。用 \(\Delta_S z=-2z,\ |\nabla_Sz|^2=1-z^2\) 积分分部，恰好得到前式。计算只需 Lipschitz 径向图。对 \(\sqrt R\) 使用 \(S^2\) 的 \(H^1\hookrightarrow L^6\)，得 \(|F|\le C\)。于是 \(\int(1+\delta_0^2)/\rho_0\le C\)，再用 \(\int\rho_0=3|F|\) 和 Cauchy 控制面积。这里没有用 \(\max R\) 控制体积或面积。

在 \(r>a\) 处 \(F\) 与真实体的壁一致，且 \(\rho_0>0\)。若光滑壁上有径向切向量，径向投影的微分会沿该向量消失，违背 Lipschitz 图给出的局部逆 Lipschitz 估计。

取固定光滑非降函数 \(\theta\)，在 \([0,2]\) 为零，在 \([4,\infty)\) 为一。令
\[
 h(r)=\int_0^r\left[1-\theta(t/a)+\theta(t/a)\frac at\right]dt,\qquad
 \chi(r)=1-\zeta(r)h(r)/r ,
\]
其中 \(\zeta\) 是固定光滑非增截断，在半径 \(1/2\) 内为一，在半径一外为零。原点附近 \(\chi=0\)。由于 \(h'\) 非增，\(\chi\) 非降。对 \(2a\le r\le1/2\)，有
\[
              0\le\chi\le H:=\chi+(r-a)\chi'
                  \le\chi+r\chi'=1-h'\le1-a/r .                       \tag{6}
\]
在 \(2a\le r\le1\) 上直接微分得
\[
             1-\chi+r|\chi'|+r^2|\chi''|
                 \le C\,a(1+\log(r/a))/r .
\]
因此
\[
       \|\nabla\chi\|_2+\|r(\Delta+1)(\chi p)\|_2\le C\sqrt a .          \tag{7}
\]
平方后用球坐标，右侧来自
\(\int_{2a}^1 a^2(1+\log(r/a))^2 r^{-2}dr=O(a)\)。权 \(r\) 很关键，不可直接断言无权体源也小。

## 4　不读取小球内的法导

取
\[
 \begin{split}
 v&=U-\chi p,\qquad g=(\Delta+1)v,\\
 Y&=(r-a)_+u,\qquad
 \psi'(r)=\begin{cases}0&r\le2a,\\
                   \sqrt{1-4a^2/r^2}&r>2a .
                \end{cases}
 \end{split}
\]
以 \(\psi=r-a+o(1)\) 在无穷远归一，由积分知 \(|\psi-r|\le C a\)。考虑
\[
 Z=2\Re\big[(Y\cdot\nabla\bar v+\bar v+i\psi\bar v)\nabla v\big]
       -Y(|\nabla v|^2-|v|^2).
\]
记
\(A=2\operatorname{sym}DY+(2-\operatorname{div}Y)I,\ B=\operatorname{div}Y-2\)，则
\[
 \begin{split}
 \operatorname{div} Z={}&(\nabla v)^*A\nabla v
 +B|v|^2-2\nabla\psi\cdot\Im(\bar v\nabla v)\\
 &+2\Re\big[(Y\cdot\nabla\bar v+\bar v+i\psi\bar v)g\big].              \tag{8}
 \end{split}
\]
在 \(r<a\) 有 \(A=2I,\ B=-2\)。在 \(r>a\)，\(A\) 的径向本征值为 \(1+2a/r\)，切向本征值为一，\(B=1-2a/r\)。写 \(b=A^{-1}\nabla\psi\)，有 \(|b|\le1\)。第一行即
\[
 (\nabla v-ibv)^*A(\nabla v-ibv)+(B-\nabla\psi\cdot b)|v|^2 .
\]
后一系数在 \(r\ge2a\) 精确为零，在各处至少为 \(-2\)。记第一平方项在 \(X\) 中的积分为 \(E\)。它至少控制 \(\int_X|\nabla|v||^2\)。无穷远 \(v=s,\ b=(1+O(a/r))u\)，故由出射展开知其有限。

半径足够大的球面上，
\[
 Z\cdot u=(r-a)(|\partial_rs-is|^2-|\nabla_{\tan}s|^2)
       +2\Re(\bar s\,\partial_rs)+2(r-a-\psi)\Im(\bar s\partial_rs).
\]
球积分趋零。实际壁上 \(|v|=\chi\)，把模向 \(D\) 内补为 \(\chi\)。全空间 Hardy 不等式与 (7) 给
\[
       \|v/r\|_{2,X}\le 2(\sqrt E+C\sqrt a).
\]
这可先乘大球截断再取极限，远端误差由 \(O(1/r)\) 衰减控制。因此
\[
 \|v\|_{2,X\cap B_{2a}}\le Ca(\sqrt E+\sqrt a),\qquad
 \|\nabla v\|_{2,X\cap B_1}\le C(\sqrt E+\sqrt a).
\]
将 (7) 中的 \(rg\) 与除以 \(r\) 的乘子配对。因 \(|Y|\le r\) 且 \(\psi\) 在体源支集有界，结合 (8) 得
\[
 E\le-\int_{\partial D} Z\cdot\nu
       +Ca^2(E+a)+C\sqrt a(\sqrt E+\sqrt a).                            \tag{9}
\]
外域截断中的内边界方向为 \(-\nu\)。乘子局部 Lipschitz，跨过 \(r=a,2a\) 无额外跳跃通量。

## 5　不在虚构球面上假设零迹

实际壁 \(r\le2a\) 部分，\(v=0\)，所以
\(Z\cdot\nu=(Y\cdot\nu)|\partial_\nu U|^2\ge0\)。这里 \(r\le a\) 时 \(Y=0\)，不需要知道法向、面积或曲率。\(a<r\le2a\) 时使用径向图的正横截性。

在 \(r>2a\) 的实际壁上设
\[
 \rho=Y\cdot\nu=(1-a/r)\rho_0,\quad
 \delta=\psi-Y\cdot d,\quad \alpha=\bar p\partial_\nu U .
\]
代入 \(v=-\chi p,\ \nabla v=p(\nu\alpha-\nabla\chi-i\chi d)\)，关于复数 \(\alpha\) 配方，得
\[
 -Z\cdot\nu\ \le\
 \frac{H^2+\chi^2\delta^2}{\rho}
       +\rho|\nabla\chi|^2-2H\partial_\nu\chi
       +2\chi^2\delta\,d\cdot\nu .                                     \tag{10}
\]
被舍去的非正项为 \(-\rho|\alpha-(H-i\chi\delta)/\rho|^2\)。中间两项之和非正，因为
\(\rho=(r-a)u\cdot\nu\) 且 \(H\ge(r-a)\chi'\ge0\)。在 \(r\le1/2\) 的这一段，式 (6) 给
\[
          H^2/(1-a/r),\ \chi^2/(1-a/r)\ \le1 .
\]
在 \(r\ge1/2\) 时则均至多为 \(1+Ca(1+|\log a|)\)。还有
\[
 |\delta-\delta_0|\le Ca,\qquad
 |(1-\chi^2)\delta_0|\le Ca(1+|\log a|).
\]
故 (10) 的右端至多为
\[
           T_0+Ca(1+|\log a|)\left(\frac{1+\delta_0^2}{\rho_0}+1\right).
\]
填充图壁中被略去的 \(r\le2a\) 部分上 \(T_0\ge1/r-4r\ge0\)。由 (5)、(9) 先吸收得到 \(E\le C\)，再代回得
\[
                             E\le4\pi J_d(R)+C\sqrt a .                \tag{11}
\]

最后在 \(G\) 上取 \(W=|v|+1-\chi\)，在 \(K\) 上补为一。这个函数在 \(\partial G\) 上连续，因为实际总场在那里为零。局部 Lipschitz 性可由物理壁附近光滑延拓和比较线段首次撞边点得到。由 (7) 及模的梯度估计，\(\|\nabla W\|_2\le\sqrt E+C\sqrt a\)。先远端截断、乘 \(1+\eta\) 并在足够小尺度平滑，使试验在 \(K\) 邻域至少为一，再令 \(\eta\downarrow0\)。得到
\[
                       4\pi\operatorname{cap}(K)\le4\pi J_d(R)+C\sqrt a .
\]
与 (4) 合并即证定理 A。若参考体本来就是正光滑径向图，取 \(a\downarrow0\) 小于其最小半径，\(F\) 恒定，便得 \(\operatorname{cap}(K)\le J_d(R)\)。这还原了第 59 轮在等号处的严格结论。

**两个容易误用的地方。** 本证只在 \(G\) 上对两总场用一致性。补入的量 \(1-\chi\) 要覆盖整个过渡区。只把 \(|v|\) 与半径 \(2a\) 球的平衡势取最大值，通常仍不足以使过渡区内的 \(\partial G\) 值为一。

## 6　小失真变形的稳定性

现在 \(x=T(y)\)，令 \(r=|y|,\ u=y/r,\ P=DT(y)\)。下标 \(0\) 表示在 \(y\) 坐标采用第 3 至 5 节的乘子与径向图，\(\nu_0\) 为拉回壁的法向。为避免与 (5) 混用，记
\[
 \rho_* = y\cdot\nu_0,\quad \delta_* = r-y\cdot d,\qquad
 \rho_A=Y_0\cdot\nu_0,\quad\delta_A=\psi_0-Y_0\cdot d .
\]
(5) 的两个界在 \(y\) 空间仍成立。这里 \(\rho_*,\delta_*\) 分别充当 (5) 的 \(\rho_0,\delta_0\)。

在物理空间取推前向量与拉回的两个标量
\[
       Y(Ty)=P Y_0(y),\qquad \chi(Ty)=\chi_0(r),\qquad
       \psi(Ty)=\psi_0(r).
\]
用 \(v=U-\chi p\) 及 (8) 在物理空间作散度。记 \(V=v\circ T\)，\(g=(\Delta_x+1)v\)。这里 \(V\) 并未被当作自由空间 Helmholtz 解。\(P,P^{-1}\) 有界，\(\det P=1+O(\epsilon)>0\)，且 \(D^2 T^{-1}(Ty)=O(\epsilon/r)\)。因此
\[
              \|r(g\circ T)\|_{2}\le C\sqrt a .
\]
具体地，\(|\Delta_x \chi|\) 受 \(C(|\chi_0''|+|\chi_0'|/r)\) 控制，再用 (7) 的同一个径向积分。

定义 \(A_0,B_0,b_0\) 为第 4 节从 \(Y_0,\psi_0\) 得到的量，令
\[
 E=\int_{T^{-1}X}(\nabla V-i b_0V)^*A_0(\nabla V-i b_0V)\,dy .
\]
利用
\[
        \nabla_x v=P^{-\mathsf T}\nabla_y V,\qquad
        (D_xY)\circ T=P(D_yY_0)P^{-1}+O(\epsilon),
\]
可知 (8) 第一行连同雅可比换元后的密度与
\[
    (\nabla V)^*A_0\nabla V+B_0|V|^2-2\nabla\psi_0\cdot\Im(\bar V\nabla V)
\]
之差在 \(r\le4\) 至多为 \(C\epsilon(|\nabla V|^2+|V|^2)\)，在 \(r>4\) 为零。确实，向量的附加项来自 \(D^2T\,Y_0\)，用 \(|Y_0|\le r\)。对称部变换用 \(P^{-1}P^{-\mathsf T}=I+O(\epsilon)\)，取迹也只差 \(O(\epsilon)\)。因此只需要度量接近，不必在所有点逐个假定 \(P\) 接近 \(I\)。

在 \(y\) 空间将 \(|V|\) 向 \(T^{-1}D\) 补为 \(\chi_0\)，Hardy 仍给
\[
 \|V/r\|_{2,T^{-1}X}+\|\nabla V\|_{2,T^{-1}X\cap B_4}
                          \le C(\sqrt E+\sqrt a).
\]
于是上述体积差只花 \(C\epsilon(E+a)\)。\(g\) 项按第 4 节处理。外球通量不变，得到
\[
 E\le-\int_{\partial D} Z\cdot\nu+
 C(\epsilon+a^2)(E+a)+C\sqrt a(\sqrt E+\sqrt a).                         \tag{12}
\]

核查物理壁的法向和面积变化。令 \(B=(\det P)P^{-\mathsf T}\)，则
\[
    \nu\,dS_x=B\nu_0\,dS_y,\qquad
    \rho=Y\cdot\nu=\frac{\det P}{|B\nu_0|}\rho_A .
\]
故 \(r\le2a\) 部分仍有利。在 \(r>2a\) 上，\(Y\cdot\nabla_x\chi=(r-a)\chi'_0\)，所以 (10) 仍成立，\(H=\chi_0+(r-a)\chi'_0\)，其中 \(\delta=\psi_0-Y(Ty)\cdot d\)。以下逐项与未变形的 (10) 比较，**每一项均包含面积雅可比**。

* 第一个分式的几何因子变为 \(|B\nu_0|^2/((\det P)\rho_A)\)，与 \(1/\rho_A\) 只差相对 \(O(\epsilon)\)。径向积分给 \(\|P-I\|\le\epsilon\log(4/r)\) 于 \(0<r\le4\)。因此
\(|\delta-\delta_A|\le\epsilon r\log(4/r)\le C\epsilon\)。由 \(\rho_A\ge\rho_*/2\) 及 \(|\delta_A-\delta_*|\le Ca\)，这一项的误差至多 \(C\epsilon(1+\delta_*^2)/\rho_*\)。
* 两个含截断梯度的项在变形后不能直接按原符号舍弃。使用 \(\rho\,dS_x=(\det P)\rho_A dS_y\) 以及
\[
  \partial_\nu\chi\,dS_x
   =(\det P)\nabla\chi_0\cdot(P^{-1}P^{-\mathsf T})\nu_0\,dS_y
\]
逐项相减。由 \(|\chi_0'|\le C/r\) 得误差至多 \(C\epsilon/r\le C\epsilon/\rho_*\)。
* 最后一项的误差至多 \(C\epsilon\)。这里用 \(|\delta_A|\le Cr\) 于 \(r>2a\)，使 \(\|B-I\|\le C\epsilon(1+\log(4/r))\) 的对数被 \(r\) 抵消。

以上误差在 \(r>4\) 都为零。由 (5) 和 (12) 先吸收小系数得到 \(E\le C\)，再代回得 \(E\le4\pi J_d(R)+C(\sqrt a+\epsilon)\)。物理填充体的容量试验仍取 \(G\) 上的 \(|v|+1-\chi\)，梯度范数经换元至多为 \((1+C\epsilon)(\sqrt E+C\sqrt a)\)。应用 (4) 证明定理 B。

## 7　没有星心、带孔道、直径不受限的实际几何

固定任意非负整数 \(g\)，取 \(L\to\infty\)、\(a=L^{-2}\)。先在 \(y\) 坐标以半径 \(3/2\) 的球为底。取七个不同的角半径 \(L^{-2}\) 球冠，中心为六个带正负号的坐标轴方向和 \(m=(1,1,1)/\sqrt3\)。在每个球冠上设
\[
 f_j=\Theta\!\left(\frac{\log(L^{-2}/\rho)}{L^4}\right),
\]
其中 \(\rho\) 为与该中心的球面距离，\(\Theta\) 光滑非降，在零左侧为零，在一右侧为一，中心补一。直接极坐标积分给 \(\int|\nabla_S f_j|^2=O(L^{-4})\)。

在各坐标轴球冠上取实际半径
\[
 R_{\rm raw}^{3/2}=(3/2)^{3/2}+L^{3/2} f_j ,
\]
在 \(m\) 球冠上取
\[
 \sqrt{R_{\rm raw}}=\sqrt{3/2}(1-f_j)+\frac{\sqrt a}{2} f_j .
\]
球冠外不变。实际体光滑，填充后用 \(R=\max(R_{\rm raw},a)\)，这一步确实使用 Lipschitz 图。高球冠上的 \(\int R^3+\int|\nabla_S(R^{3/2})|^2=O(L^{-1})\)，且半径有正下界。低球冠半径一致有界，\(\sqrt R\) 的角梯度平方积分趋零，截断不增大这一积分。因此
\[
        \sup_{d\in S^2}\left|J_d(R)-\frac{15}{4}\right|\longrightarrow0,
 \qquad \frac{15}{4}=\frac32+\frac23\left(\frac32\right)^3<\tau .
\]

低球冠中心附近有一片半径恰为 \(a/4\) 的小球面，选一张闭包完全在 \(B_a\) 内的边界半球图。在图中作 \(g\) 条互不相交的细孔道。具体地，取 \(g\) 条在端点正交接壁、其余部分全在体内的互不相交小半圆弧，去掉它们的充分细管状邻域，交圈处在图内磨圆。每次手术把壁上两个小盘换成一个圆环。实体仍连通，因为绕过细管可沿管侧改道，孔道与原外域接通，外域也仍连通。于是得到指定属 \(g\)，而填充图不变。以 \(-0.75m\) 为中心、半径 \(0.7\) 的闭球与低球冠及手术区分离，仍在体内。

最后令 \(T\) 保持半径，绕第三坐标轴旋转角度 \(L^{-1}\xi(r)\)。其中 \(\xi\) 为固定非负光滑函数，最大值一，支于 \(2<r<4\)，且 \(\xi(3)=1\)。这是光滑微分同胚，满足 \(\epsilon=O(1/L)\)。用 \(T\) 推前实际未填球的实体。所得物理参考体仍含上述闭球。六个相反坐标方向均达到半径 \(L\)，故任意包围圆柱的半径至少 \(L\sqrt{2/3}\)。

**无星心。** 若某点为星心，从第一轴两个带符号的方向中取 \(e\)，使该点的 \(e\) 分量非正。由 \(Le\) 到该点的线段，若留在实体闭包内，必先进入半径 \(3/2\) 的球。因为在此球外，实体位于六条彼此分离的扭转球冠内，起始球冠全部在正 \(e\) 半空间。线段首次入球前，在半径 \(4,2\) 的两个点都与 \(e\) 的夹角至多 \(L^{-2}\)，两端连接的线段也在这个凸圆锥内。但半径 \(3\) 的允许球冠中心距 \(e\) 的角度为 \(L^{-1}\)，当 \(L\) 足够大时不相交，矛盾。这连闭包的星心也排除了。

式 (3) 与统一的严格裕量遂保证这些体对每个实方向都可用同方向一束平面波区别于任意不同的允许比较体。无须把多次入射的数据拼合。

## 8　尚不能推出的结论

本篇没有得到对任意固定光滑体的全频唯一性。小球内确实不限制几何，但球的物理半径乘 \(k\) 必须小。球外还需要径向几何或受控变形，式 (5) 控制的体积代价也真实存在。极长臂的角宽随长度缩小，不可据此推断任意粗长体也通过。对任意尺度、无这些角积分限制的 \(m=2,r=1\) 双壁，本篇没有证明不存在实际匹配，也没有给出严格反例。
