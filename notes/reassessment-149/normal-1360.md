# 第 1360 轮　在外壁两边配权，允许法向折回的单束压力判据

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1340 旋量矩](spin-1340.md) · [1340 单束与应力](slope-1340.md) · [1341 逐矩散度](transfer-1341.md)

## 一　只在有利部分取通量差

固定实入射单位方向 d，\(r=|x|,\ n=x/r\)。设原题两件 \(I\Subset O\)，I 关于原点严格星形，取 \(R>\max_{\bar I}r\)。O 不要求星形。在两壁均用各自实体外法向 \(\nu\)，记
\[
 \gamma=n\cdot\nu,\qquad z=d\cdot\nu,\qquad
 y=\gamma+z,\qquad B=1-n\cdot d+2\gamma z,\qquad W=1-z^2.
\]
设有常数 \(C>0\) 使
\[
               B+W\le C\gamma y\quad\text{于 }\partial I .          \tag{1}
\]
例如，若内半径为 a，\(L_a=\nabla_{S^2}\log a\)，则
\[
              |L_a|^2\le(1+n\cdot d)/4
              \quad\Longrightarrow\quad\text{(1) 可取 }C=26 .
\]
确实写 \(u=n\cdot d,\ d_T=d-un\)，有 \(\gamma^2\ge2/3\)，\(y=\gamma(1+u-d_T\cdot L_a)\ge(1-1/\sqrt2)\gamma(1+u)\)。
由 \(B/\gamma^2=2y/\gamma-[1+u-(1-u)|L_a|^2]\) 得 \(B\le2\gamma y\)。又
\(W\le|\nu+d|^2\le 2(|\nu-n|^2+|n+d|^2)\le(9/2)(1+u)\)，给出上述常数。

在 \(\bar X_O=\mathbb R^3\setminus O\) 上取局部 Lipschitz 实函数 \(\chi\)，只要求在该外域内几乎处处
\[
 \nabla\chi=0\quad (r<R),\qquad r|\nabla\chi|\le 1/8\quad(r>R).
                                                                    \tag{2}
\]
以下条件只在 \(\partial O\) 上 \(\chi\ne0\) 处检查，置 \(l=r/R\)，要求
\[
 l>2,\qquad \chi\gamma>0,\qquad
                  \sqrt{1-\gamma^2}\le 1-2/l .                     \tag{3}
\]
在这些点定义
\[
 Q=l-1,\quad \tau=\frac{\sqrt{1-\gamma^2}}{|\gamma|},\quad
 M=\frac{2\tau^2}{Q-1+\sqrt{(Q-1)^2-4Q\tau^2}},\qquad
 D=|1-e^{-\chi}|\,|\gamma|(1-M)\{l B+l^{-1/4} W\} .
\]
在 \(\chi=0\) 处直接定义 \(D=0\)，允许 \(\gamma=0\) 及任意斜率。若
\[
                           D\ge C y\quad\text{于 }\partial O ,         \tag{4}
\]
则**对这一方向的任何正波数均不可能同测**。(3) 在外壁按 \(\gamma\) 的实际符号选 \(\chi\)。内壁始终取 \(\gamma>0\)。

这里无需找一张横截全部射线且盖住所用片的辅助面。同一射线可以反复出入。关键是把同一出射核延到 O 外，在不能控制的壁上让两边通量完全相同。在其余部分读有符号的权差。与 [1340](slope-1340.md) 相比，还要补一对垂直于 d 的标量导数。只用 B 时，它可在 \(y=0\) 处二阶消失，无法直接压住变号的一阶应力。

## 二　两种有共同角权的流

反设同测。内件总场 \(U=e^{ikd\cdot x}+V\) 在 I 外定义，V 出射。Rellich 及唯一延拓给 \(U|_{\partial O}=0\)。记 \(q=\partial_\nu U\)，分别在两壁读数。选固定正交单位向量 \(e_1,e_2\perp d\)。用下列出射解

* 两个标量 \(f_j=\partial_{e_j}U=\partial_{e_j}V\)，统称零阶列；
* 一份旋量 \(\psi=(\Sigma(\nabla)-ik)U c=(\Sigma(\nabla)-ik)V c\)，称一阶列。矩阵见 [1340 §二](spin-1340.md)，c 为 \(\Sigma(d)\) 的单位正本征列。

在 n 标架里，标量第零矩 \(a_0\) 就是该标量，旋量第零矩是 \(\psi\) 的正行。由真壁零迹，两壁都满足
\[
   \sum_{j=1}^2 |f_j|^2=W |q|^2,\qquad
                    2|a_0(\psi)|^2=B |q|^2 .                      \tag{5}
\]
后一式来自 \(\psi=q\Sigma(\nu)c\)，正行平方等于
\(\psi^*(1+\Sigma(n))\psi/2\)，以及 \(\Sigma(\nu)\Sigma(n)\Sigma(\nu)=\Sigma(2\gamma\nu-n)\)。这是对指定入射的精确消项。

为说明在任意位置可用同一向量场，令 \(m=0,1\) 分别代表上述列。按 [1340 §二](spin-1340.md) 与 [1341 §二](transfer-1341.md)，在 I 壁取 V 的 Green 源，对其施加相应常系数微分，取各列的立体投影矩 \(a_j\)，旋量只取正行。在以 n 为末轴的右手标架中，源点 b 到观察点 x 的单位方向 v 对应 \(\zeta=(v_1+i v_2)/(1+v_3)\)。矩核是
\(e^{ik|x-b|}\zeta^j/(4\pi|x-b|)\)。写
\[
 K_j=(2a_{j+1}\bar a_j,\ |a_j|^2-|a_{j+1}|^2),\qquad
 -\operatorname{div} K_j=\frac2r\{(m+j)|a_j|^2+(j+1)|a_{j+1}|^2\},
                      \qquad j\ge0 .                              \tag{6}
\]
首项解码为实切向量。标量式由 [1340 式 (9)](spin-1340.md) 在小常数参数处比较系数，旋量式由 [1341 式 (3)](transfer-1341.md) 取一阶。该恒等式只需源避开立体投影南极，逐矩局部成立，不要求 O 星形。严格星形 I 保证从 x 沿 n 前进不再碰 I，故南极排除。以下置
\[
       H=\max(0,\log(r/R)),\quad Q=e^H-1,\quad
       J=\sum_{j\ge0} Q^j K_j .
\]
在 \(r\le R\) 只有 \(K_0\)。在 \(r>R\)，源在半径严格小于 R 的球内，故
\[
 |\zeta|^2<\big(l+\sqrt{l^2-1}\big)^{-2},\qquad Q|\zeta|^2<1 .
\]
紧带上一致，允许源微分及场点微分。两侧在 \(r=R\) 连续。

在壳 \(O\setminus\bar I\) 取 \(\xi=0\)，在 \(X_O\) 取 \(\xi=\chi\)，分别计算，不对跳跃的权直接微分。令
\[
       F_0=-H/4-\xi,\qquad F_1=H-\xi .
\]
则在各自开区有
\[
                         \operatorname{div}(e^{F_m}J)\le0 .         \tag{7}
\]
对 \(r<R\) 这由 (6) 直接得出。对 \(r>R\)，写 \(A_j=|a_j|^2\)，则 \(|K_j|=A_j+A_{j+1}\)，由 (6) 及 \(rQ'=1+Q\) 化简得
\[
 -r e^{-F_m}\operatorname{div}(e^{F_m}J)
    =\sum_{j\ge0} Q^j(2m A_j-r\nabla F_m\cdot K_j)
          +(1+Q)\sum_{j\ge1}jQ^{j-1}(A_j+A_{j+1}).
\]
确实在把 \(2mA_j\) 提出后，其余非权导项中 \(2(j+1)Q^j A_{j+1}\) 移指标再合并即可。第一行求和中每个括号，一阶列至少为 \((7/8)(A_j+A_{j+1})\)；零阶列至少为 \(A_j/8-3A_{j+1}/8\)，因 \(r|\nabla\xi|\le1/8\)。后者的负项由第二个和中指标 \(j+1\) 处的 \(A_{j+1}\) 吸收。这证明 (7)。

## 三　相消的端点和真实应力

内壁附近 \(Q=0,F_m=0\)。在稍大的同心缩放内壁，\(\gamma>0\)，
\[
                    K_0\cdot\nu\le |a_0|^2/\gamma
\]
由配方成立，故此处无需后继矩有至壁极限。另一方面，在任意满足 (3) 的点以
\(N=\operatorname{sgn}(\gamma)\nu\) 计算。此时 \(n\cdot N=|\gamma|\)，(3) 等价于 \(Q\ge(1+\sqrt{1-\gamma^2})/(1-\sqrt{1-\gamma^2})\)。故根式有意义且 \(0\le M\le(Q-1)/(2Q)<1/2\)。由
\[
       2\tau |a_j a_{j+1}|
              \le M A_j+(Q-1-QM) A_{j+1}
\]
乘 \(Q^j\) 求和，得 \(J\cdot N\ge|\gamma|(1-M)|a_0|^2\)。同样，在任意 \(r>2R\) 的球面上 \(J\cdot n\ge0\)。

对每一列在缩放内壁与 O 之间、O 与一张足够大的球之间分别积分 (7)，相加。O 壁上两边是**同一份 I 源、同一份 J**，即使向外射线以后还要穿回 O 也无妨。留下的项为
\[
          (1-e^{-\chi}) e^{F_m|_{\xi=0}} J\cdot\nu .
\]
若 \(\chi=0\) 恰好相消；否则由 (3) 取向及上段下界。外球项非负可舍。最后收缩内壁，因第零矩光滑到壁可取极限。一阶列乘二加上两份零阶列，以 (5) 得
\[
                 \int_{\partial O} D |q|^2\,dS
                     \le\int_{\partial I}\frac{B+W}{\gamma}|q|^2\,dS .
                                                                    \tag{8}
\]

与此相反，在壳中对 U 取 \(X=n+d,\ A=1/r\)，有
\[
 \operatorname{div}\{2\Re[(X\cdot\nabla\bar U+A\bar U)\nabla U]
       +X(k^2|U|^2-|\nabla U|^2)-|U|^2\nabla A\}
                  =2A|\nabla U-n\partial_r U|^2 .
\]
这是由 \(\operatorname{div}X=2A,\ \Delta A=0,\ DX=A(1-nn^t)\) 直接分部。通量在真壁是 \(y|q|^2\)。右端积分严格正，否则全部角导数在开壳为零，由唯一延拓在 I 的连通外域恒零，与纯束加衰减出射项矛盾。因此
\[
                \int_{\partial O} y|q|^2>
                                \int_{\partial I} y|q|^2 .
\]
由 (1)(4) 与 (8) 不可能。主判据证毕。

## 四　只检查正应力片，及相交次数无界的例族

有以下便于实施的版本。仍取 (1)，在 O 壁上仅要求
\[
                     y>0\ \Longrightarrow\ |\gamma|\ge\eta>0 .     \tag{9}
\]
同时用一份满足 (2) 的 \(\chi\)，使其非零处 \(\chi\gamma>0,\ |\gamma|\ge\eta/2\)，在 \(y>0\) 处 \(|\chi|\ge\delta>0\)。给定满足 (9) 且围住原点的光滑外形，整体放大到 \(r>R\) 后，总能按形状选这样的权。事实上 \(\gamma\) 在外壁连续，\(\{y>0\}\) 的闭包与 \(\{|\gamma|\le\eta/2\}\) 分离，按 \(\gamma\) 正负取光滑截断，光滑延至外部一薄领再截断，整体乘小常数。\(r|\nabla\chi|\) 在相似缩放下不变。也可直接给固定对的权，以下对一族无需统一曲率。

假设 \(\chi\ne0\) 的壁上 \(l>2,\ l\ge16/\eta^2\)，则 (3) 的倾角界成立，由 \(1-\sqrt{1-\gamma^2}\ge\gamma^2/2\) 即得。若在 \(y>0\) 处还满足
\[
       (1-e^{-\delta})\,\frac{\eta}{2}\min\{l/2,l^{3/8}\}\ge C,       \tag{10}
\]
则 (4) 成立。证明时注意
\[
       R_\nu d=2z\nu-d,\quad
       B=\tfrac12|n+R_\nu d|^2,\quad
       y\le B+\sqrt{2BW}.
\]
最后一式将 \(\nu\) 沿 \(R_\nu d\) 及其垂直方向分解，因
\((n+R_\nu d)\cdot R_\nu d=B,\ \nu\cdot R_\nu d=z\)。于是
\[
     l B+l^{-1/4} W
          \ge (l/2)B+l^{3/8}\sqrt{2BW}
          \ge \min(l/2,l^{3/8})y .
\]
这一步避免在 \(y\downarrow0\) 时假定 \(B/y\) 有正下界。

**例族。** 取 \(d=e_3\)。从北至南以 \(0\le u\le\pi\) 参数化旋转曲面母线，极角和对数半径写为
\[
 \Theta=u+\frac2N\chi_0(u)\sin(Nu),\qquad
                   \log r=\log L+s(u).
\]
取光滑 \(0\le\chi_0\le1\) 支在一个严格包含于 \((\pi/3,2\pi/3)\) 的小区间，在更小区间为一。取光滑非增 s，端点附近为常数，在前述支集的一个略大闭区间 J 上 \(s'=-12\)，在其余地方 \(-12\le s'\le0\)。对充分大整数 N，此母线嵌入且避开两极以外的轴，因角度改变只在半径严格递减的区间内，区间外极角等于 u。旋转后有两球帽，给出包围原点的光滑球型实体，外域连通。随 N 增大，存在任意多次折回的不同小段；下面另给同一射线任意多次相交的选择。法向满足
\[
 \gamma=\frac{\Theta'}{\sqrt{\Theta'^2+s'^2}},\qquad
 y=\frac{(1+\cos\Theta)\Theta'+s'\sin\Theta}
                   {\sqrt{\Theta'^2+s'^2}} .
\]
在 J 上取 J 也严格位于 \((\pi/3,2\pi/3)\)，则 \(\Theta'\le4\) 且 \(y<0\)。在其外 \(\gamma\ge1/\sqrt{145}\)。故可用 \(\eta=1/\sqrt{145}\)。取仅依赖 \(s=\log(r/L)\) 的平滑非负权，在极角扰动支集的半径带为零，在 J 以外的半径处为常数 \(\delta>0\)，于两者间过渡，取 \(\delta\) 充分小使斜率至多 \(1/8\)。再选 L 一次使整壁满足 (10) 和 \(l\ge16/\eta^2\)。外部所有点均有 \(r>R\)。这样 (1) 下所有 I 只要同用 R 与 C，就对全部 N 排除同测。

为使同一射线相交次数也无界，可把上式的 u 基项改为光滑非减函数 \(\Theta_0(u)\)，在 \(\chi_0=1\) 的一个非空子区间恒等于某角 \(\Theta_*\)，在 J 外仍等于 u，\(0\le\Theta_0'\le 2\)。可取小支撑内以光滑函数将导数从一降至零，在两旁各加非负光滑函数使积分补回，取平段足够短。取 \(\chi_0=1\) 的区域含整个平段。此时 \(\Theta'\le5\)，J 上分子仍严格负。权的零带同时盖住 \(\Theta_0'\ne1\) 的区域。极角 \(\Theta_*\) 的射线在平段内每个 \(Nu\in\pi\mathbb Z\) 处横穿，交点数趋于无穷。无需给出统一内外滚球半径。

例族取旋转写法仅为检查符号。也可在 \(\chi\) 恒零带内部对母线的极角添加方位依赖的小光滑扰动，支在平段以外且仍保持 \(y<0\)。因半径严格递减，各方位的曲线仍嵌入，保留平段射线，去掉旋转对称。两球帽也可同时换成小的非球面径向光滑图，连极点一起改动，在改动处保留 \(\gamma>1/2\) 和 \(\chi=\delta\)。只需先把 L 选得保留严格余量，且改动限制在远离 J 的角域。外壁未用任何球帽性质。

**范围。** (1) 仍限制内壁，(4) 要求在每个正应力点给出足够的通量差。法向折回可全部落在 \(y\le0\) 的部分；正应力点若有径向相切，本判据不适用。没有从同测本身推出这些几何条件。
