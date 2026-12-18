# 第 639 轮　调和测度与小凸件的全频率排除

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [630 出射法向公式](convex-630.md) · [630 凸环](ring-630.md) · [319 下游投影](projection-319.md) · [606 支撑差](normal-606.md)

## 1　结论

设 \(I,O\) 为原题合法障碍物，\(I\) 凸，\(O\) 可以非凸。记
\[
 a=\operatorname{diam}I,\qquad D=\operatorname{diam}O .
\]
取 \(0<r\le D/16\)，使每个 \(x\in\partial O\) 都有
\(B_r(x-r\nu_O(x))\subset O\)，其中 \(\nu_O\) 是实体外法向。光滑紧壁由管状邻域可取这样的 \(r\)。若有任一 \(k>0,d\in S^2\) 的单束全方向复远幅相同，则
\[
 \boxed{\displaystyle a\ \ge\ \frac{2}{63\sqrt3}\,\frac{r^2}{D}.}       \tag{1}
\]
因此固定任意 \(O\)，小于右端的所有凸比较件在全部正频率、全部实方向均被排除。允许严格嵌套、接触、横交和隐藏口袋。无需 \(I\) 的内切球半径、最小主曲率、相对位置或 \(ka\) 的上界。下文还给出只约束 \(O\) 部分支撑方向的版本。

写 \(p=e^{ikd\cdot x}\)，\(V=u_I-p\) 为 \(I\) 的真实出射散射波，\(g=|V|^2\)。有 \(g=1\) 于 \(\partial I\)。同测时 Rellich 定理和唯一延拓只直接给出无界公共外域上的散射波相等。后文只在能沿直射线逃逸的第二壁点使用 \(V=-p\)。

若两闭包分离，公共外域连通。事实上从任一公共外点在 \(O\) 的外域取到远处的路径，必要时选 \(I\) 的一个充分小的闭外平行体，使它避开路径两端和 \(\bar O\)。在其边界上连接路径首次与末次接触点，替换中段即可，因该平行体有连通的凸体边界。于是两件散射波可拼为全空间出射解，必为零，与壁值矛盾。故往后固定
\[
                  c\in\bar I\cap\bar O,\qquad \bar I\subset\overline B_a(c).
\]

## 2　由凸环传递到球面

以下 \(A,B\) 为光滑有界凸域，\(\bar I\subseteq\bar A\)，\(\bar A\subset B\)。令 \(h\) 在 \(B\setminus\bar A\) 调和，内零外一。两个法向 \(n_A,n_B\) 分别指向各自实体外部。由 [630 凸环 §1](ring-630.md)，中间层均光滑、正则、凸。对每层，\(V\) 在其上及外侧均为无源出射解，可以在层内截断为紧内源的出射势。由 [630 式 (1)](convex-630.md)，\(\int_{\{h=t\}}\partial_n g\le0\)，其中 \(n=\nabla h/|\nabla h|\)。因此
\[
 \int_{\partial B} g\,\partial_{n_B}h\,dS
 -\int_{\partial A} g\,\partial_{n_A}h\,dS
 =\int_{B\setminus\bar A}\nabla g\cdot\nabla h
 =\int_0^1\int_{\{h=t\}}\partial_n g\,dS\,dt\ \le0.                  \tag{2}
\]
即使 \(A=I\) 也只在严格中间层使用截断。\(V\) 从外侧光滑至内壁，体积分有限。式 (2) 无需在 \(\partial B\) 上有常模。

取 \(A=I,\ B=B_R(c),\ R>a\)。记 \(G_B(x,y)\) 为零边值、\(-\Delta_x G_B=\delta_y\) 的 Green 函数，奇部 \(1/(4\pi|x-y|)\)。写 \(P_B(x,y)=-\partial_{n_B(x)}G_B(x,y)\)，第一变量在壁上。把 \(w=1-h\) 向 \(I\) 内补一，则
\[
 -\Delta w=(\partial_{n_I}h)\,dS_{\partial I}
       \quad\text{于 } B,\qquad
 \partial_{n_B}h(x)=\int_{\partial I} P_B(x,y)\,\partial_{n_I}h(y)\,dS_y .
\]
第一式是分部积分，第二式由 Green 表示及两壁正距离得到。两壁通量相等且为正，源权 \(\partial_{n_I}h\) 处处非负。球的 Poisson 核满足
\[
 P_B(x,y)=\frac{R^2-|y-c|^2}{4\pi R|x-y|^3}
 \ \ge\ \frac{R-a}{4\pi R(R+a)^2}\qquad (|y-c|\le a).
\]
这是先以 \(R+|y-c|\) 代替分母中的距离再约去一个因子。把下界代入 (2)，用内壁 \(g=1\)，约去共同正通量，得
\[
 \int_{\partial B_R(c)}g\,dS\ \le\ 4\pi\,\frac{R(R+a)^2}{R-a}.
\]
对 \(s>a\)，球的两主曲率均为 \(1/s\)，故 [630 式 (1)](convex-630.md) 给出
\[
 \frac d{ds}\int_{\partial B_s(c)}g\,dS
 =\int_{\partial B_s(c)}\big(\partial_n g+2g/s\big)\,dS\le0.
\]
以 \(R=2a\) 起算，得到与频率和入射方向无关的估计
\[
               \int_{\partial B_s(c)}g\,dS\ \le\ 4\pi\cdot18a^2
                         \qquad(s\ge2a).                            \tag{3}
\]

## 3　任意凸测量面的调和测度上界

设 \(C\) 光滑有界凸，\(B_\rho(c)\subset C\)，\(\rho\ge3a\)。令 \(s=2\rho/3\)，改取 \(A=B_s(c), B=C\) 作 (2)。在 \(s<|x-c|<\rho\)，由 \(h\le1\) 和最大原理，
\[
 h(x)\le\frac{1-s/|x-c|}{1-s/\rho},\qquad
 \partial_{n_A}h\le\frac1{s(1-s/\rho)}\quad\text{于 }\partial A .
\]
另一方面 \(G_C(x,c)\le1/(4\pi|x-c|)\)，故 \(1-h\ge4\pi sG_C(x,c)\) 于 \(\partial A\)，在 \(\partial C\) 两边同为零。环中调和比较及外壁取导给
\(\partial_{n_C}h\ge4\pi sP_C(x,c)\)。结合 (2)、(3)，对调和测度 \(d\omega_C^c(x)=P_C(x,c)\,dS_x\) 得
\[
 \boxed{\displaystyle
 \int_{\partial C}g\,d\omega_C^c
 \le \frac{18a^2}{s^2(1-s/\rho)}
 =\frac{243}{2}\left(\frac a\rho\right)^2 .}                         \tag{4}
\]
只要 \(C\) 的一部分边界与 \(O\) 的公开壁重合，其调和测度就受 (4) 控制。\(C\) 无需包含整个 \(O\)。下一步处理实际凸包边界可能不光滑的情况。

## 4　部分支撑方向迫使调和测度有下界

置 \(L=\max_{\bar O}|x-c|\)，故 \(D/2\le L\le D\)。暂取任意 \(0<r<\rho<L\)，\(\rho\ge3a\)。设 \(U\subset S^2\) 可测，面积比例 \(\beta=|U|/(4\pi)>0\)。要求对每个 \(n\in U\)，存在 \(O\) 的一个支撑点 \(x\) 满足
\[
   n\cdot(x-c)=\max_{y\in\bar O} n\cdot(y-c)>\rho,\qquad
                 \overline B_r(x-rn)\subset\bar O.                   \tag{5}
\]
所有支撑点的外法向均为 \(n\)，由光滑性及支撑半空间可知。这里只要求每个方向有一个合格点，不对其余方向作滚动球假设。

### 4.1　保留真支撑点的外平行体

用 \(\overline B_t=\overline B_t(0)\)，令
\[
 Z=\{b:b+\overline B_r\subset\bar O\},\qquad
 K=\operatorname{conv}\big(Z\cup\overline B_{\rho-r}(c)\big),\qquad
 H=K+\overline B_r.
\]
\(+\) 是 Minkowski 和。因 \(Z\) 紧，\(H\) 即所有上述半径 \(r\) 球与 \(\overline B_\rho(c)\) 的闭凸包。因此
\[
 \overline B_\rho(c)\subset H\subset\overline B_L(c).
\]
由 (5)，在 \(U\) 的方向上 \(H\) 与 \(\bar O\) 支撑高度相同，且至少共享一个真实支撑点。几乎每个 \(n\in U\) 上 \(H\) 的支撑点唯一，记为 \(x(n)\)。确实其支撑函数在 \(\mathbb R^3\) 上 Lipschitz，几乎处处可微。由正齐次性和极坐标，球面上几乎处处也是可微方向。可微点的每个最大化向量都等于该梯度。故这些 \(x(n)\) 属于 \(\partial O\)，并非凸包补片。由 (5) 和 \(\bar I\subset\overline B_a(c)\)，射线 \(x(n)+tn,\ t>0\) 全在无界公共外域。于是
\[
                    g(x(n))=1\quad\text{于几乎每个 }n\in U.          \tag{6}
\]

取光滑正曲率凸体 \(K_j\supset K\) 在 Hausdorff 距离下逼近 \(K\)。例如以 \(\epsilon\downarrow0\)，把凸函数 \(\operatorname{dist}(\cdot,K)^2\) 用支撑在 \(B_\epsilon\) 的非负单位质量光滑核卷积，再加 \(\epsilon|x-c|^2\)，取高度 \(\epsilon(2+L^2)\) 的闭下水平集。对 \(\epsilon<1\)，在 \(K\) 上函数严格低于该高度。函数 Hessian 至少 \(2\epsilon\,\mathrm{Id}\)，边界正则且主曲率正。卷积项下界 \((\operatorname{dist}(x,K)-\epsilon)_+^2\) 给出所需逼近。

令 \(C_j=\operatorname{int}(K_j+\overline B_r)\)，则 \(B_\rho(c)\subset C_j\) 且 \(\overline C_j\subset\overline B_{L+o(1)}(c)\)。用外法向 \(n\) 参数化 \(\partial C_j\)，写
\[
 x_j(n)=b_j(n)+rn,\qquad b_j(n)\in\partial K_j .
\]
这里 \(b_j(n)\) 是 \(K_j\) 的唯一该法向支撑点，\(B_r(b_j(n))\subset C_j\)。若 \(K_j\) 两主曲率为 \(\kappa_i>0\)，则逆 Gauss 映射 \(n\mapsto b_j(n)\) 两主方向的微分特征值为 \(1/\kappa_i\)，平移后各加 \(r\)。故
\[
                 dS_{x_j}=(1/\kappa_1+r)(1/\kappa_2+r)\,dS_n
                           \ \ge\ r^2dS_n.                           \tag{7}
\]
在 \(H\) 支撑点唯一的方向，\(x_j(n)\to x(n)\)，因为任一聚点均为 \(H\) 在该方向的支撑点。\(g\) 在这批壁所在的远离 \(\bar I\) 的紧区连续，故由 (6) 有 \(g(x_j(n))\to1\) 于几乎每个 \(n\in U\)。没有在逼近体的壁上施加平面波条件。

### 4.2　同一边界点的 Poisson 核随极点移动

固定 \(j,n\)，简记 \(x=x_j(n)\)，\(b=b_j(n)\)。在 \(B_r(b)\) 内比较同极点的 Green 函数，有 \(G_{C_j}(\cdot,b)\ge G_{B_r(b)}(\cdot,b)\)，两者奇部相消，且在共同切点 \(x\) 同为零。沿共同内法向取单侧导数，得到
\[
                         P_{C_j}(x,b)\ge\frac1{4\pi r^2}.             \tag{8}
\]
对固定 \(x\)，函数 \(f(z)=P_{C_j}(x,z)\) 在 \(C_j\) 内正调和。该事实也可由 Green 函数对称性及在远离极点处取边界法导得到。若 \(B_R(z)\subset C_j\)，对任意 \(0<t<R\) 用球 Poisson 公式在中心求导，
\[
 f(z)=\frac1{4\pi}\int_{S^2} f(z+t\theta)\,dS_\theta,\qquad
 \nabla f(z)=\frac3{4\pi t}\int_{S^2}\theta f(z+t\theta)\,dS_\theta .
\]
第二式在固定球中对观测点求导后代入中心。由正性和 \(t\uparrow R\) 得 \(|\nabla\log f(z)|\le3/R\)，故即使极限球切壁也无须使用切点上的 \(f\)。

沿 \(z_t=(1-t)b+tc,\ 0\le t\le1\)，由两个内球和凸性，
\(B_{(1-t)r+t\rho}(z_t)\subset C_j\)。积分上述梯度界并用 (8)，得
\[
 \begin{split}
 \log\frac{f(b)}{f(c)}
 &\le 3|b-c|\int_0^1\frac{dt}{(1-t)r+t\rho}
   =\frac{3|b-c|}{\rho-r}\log(\rho/r),\\
 P_{C_j}(x,c)&\ge\frac1{4\pi r^2}
             \left(\frac r\rho\right)^{3|b-c|/(\rho-r)} .
 \end{split}                                                       \tag{9}
\]
由于 \(b\in K_j\)，有 \(|b-c|\le L+o(1)\)，误差对 \(n\) 一致。将 (7)、(9) 乘以非负的 \(g(x_j(n))\)，只在 \(U\) 积分，用 Fatou 引理及 (4)，得到局部版本
\[
 \boxed{\displaystyle
 \beta\left(\frac r\rho\right)^{3L/(\rho-r)}
 \ \le\ \liminf_j\int_{\partial C_j}g\,d\omega_{C_j}^c
 \ \le\ \frac{243}{2}\left(\frac a\rho\right)^2 .}                    \tag{10}
\]
全程只对光滑凸体计算调和测度，无需非光滑极限域的 Poisson 核收敛。

## 5　取球冠及核对常数

恢复 §1 的统一内球假设。取最远点 \(x_0\)，\(n_0=(x_0-c)/L\)，令
\[
                 \rho=7L/8,\qquad U=\{n:n\cdot n_0>15/16\}.
\]
如 \(a>\rho/3\)，则 \(a>7D/48\)，已强于 (1)。否则 \(\rho\ge3a\)，且 \(r\le D/16\le L/8\)。在 \(U\) 内，\(x_0\) 的投影已超过 \(15L/16>\rho\)，所以 (5) 成立。球冠面积比例 \(\beta=(1-15/16)/2=1/32\)，且 \(3L/(\rho-r)\le4\)。因底数小于一，(10) 给出
\[
 \frac1{32}\left(\frac r\rho\right)^4
 \le \frac{243}{2}\left(\frac a\rho\right)^2,
 \qquad
 a\ge\frac{r^2}{36\sqrt3\,\rho}
     =\frac{2r^2}{63\sqrt3\,L}\ge\frac{2r^2}{63\sqrt3\,D}.
\]
这就证明了 (1)。

## 6　与既有检验的关系及边界

[606 支撑差](normal-606.md) 在凸参考件 \(I\) 的未公开支撑点可给支撑高度差下界，需该点内球和 \(ka\)。其 §5 的整壁压力估计还可与 [319 下游投影](projection-319.md) 合用。具体地，若 \(I\) 有半径 \(\ell\) 的内球，球心为 \(b\)，则凸性给整壁 \((x-b)\cdot\nu_I\ge\ell\)。令 \(q=\partial_{\nu_I}u_I\)，由 606 §5 恢复物理尺度及散度定理，
\[
 \ell\int_{\partial I}|q|^2\le(4ka+2)\int_{\partial I}|q|,\qquad
 \ell|\partial I|\le 3|I|\le4\pi a^3 .
\]
故 Cauchy 给 \(S=(4\pi)^{-1}\int_{\partial I}|q|\le (4ka+2)a^3/\ell^2\)。在 319 §1 的凸投影区上，沿实际 \(d\) 取顶图，设已知真实零迹的投影部分为 \(E\)，其余为 \(F\)，且 \(L_{\rm top}\) 为该节的宽度或斜率系数。则
\[
 |E|\le\frac{(4ka+2)a^3}{\ell^2}
 \left(\frac{2\pi L_{\rm top}}k+2\sqrt{\pi |F|}\right).
\]
这套合用要求 \(I\) 的内球尺度，还要有相对入射方向的可用顶图。本篇 (1) 的内球在 \(O\) 上，球冠由最远点确定，与 \(d\) 无关，不能直接把它的面积当作 \(|E|\)。[319 凸填充体](convex-319.md) 的源强与容量比例需要填充体凸，另作辅助体 \(H\) 不改变真实填充体的凸性。[319 非凸长体](gaps-319.md) 另有长细比和分段覆盖参数。

[633 放大](reverse-633.md) 中提供真实出射场的件非凸，本篇 (2) 从 \(A=I\) 起用凸环时即不适用。反向只有较大件凸，或两件尺度相近时，(1) 未给一般排除。此稿仅为纸笔推导，依赖 630，未作全链形式化或外部同行评审。
