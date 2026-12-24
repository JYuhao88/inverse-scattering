# 第 1432 轮　单件粗糙壁的领内能量、出射估计与远场稳定性

[几何记号](slab-1432.md) · [双壁的出射论证](escape-1432.md)

## 一　结论

固定波数 1。设 K 为有界光滑体，外域连通，\(\Sigma=\partial K\)，n 为外法向。设满足以下条件之一。

* 平移后 \(y\cdot n(y)\ge0\) 处处成立。允许任意固定 \(f\in C(\Sigma;\mathbb R)\)。
* K 的外域非俘获，定义同[双壁稿第一节](escape-1432.md)，且 \(f=0\)。

两种情形的证明均不需要移动参考体的射线稳定性。

令 \(R\to\infty,\ \epsilon\to0\)，在
\(X=Ry+zn(y)\) 中，光滑合法单件 O 按内含夹在
\[
                         z=f(y)\pm\epsilon
\]
之间。沿用[基本稿第一节](slab-1432.md)的深处占满、远处为空的约定，不要求 O 的边界是图，不限制真实法向或面积。H 为整个空间的任意 Helmholtz 入射，U 为真实总场，向实体补零，\(F_O(H)\) 为散射场的复远幅，采用 \(e^{i|X|}/|X|\) 的系数。记
\[
     T_D=\{\operatorname{dist}(X,R\Sigma)\le D\},\qquad
     P=\sup_{|X|\le b R}|H(X)|
\]
其中 \(b>a>\sup_{\bar K}|y|\) 固定。对每个固定 \(D>0\) 有
\[
 \boxed{\quad \|U\|_{H^1(T_D)}\le C_D RP,\qquad
        \|U\|_{H^1(B_{aR})}\le C R^{3/2}P,\qquad
                   \|F_O(H)\|_{L^2(S^2)}\le CRP .\quad}                \tag{1}
\]
常数对大 R、小 \(\epsilon\) 一致。对同一 K、f 下的任意两件 \(O_1,O_2\)，同一入射有
\[
 \boxed{\quad
  \|F_{O_1}(H)-F_{O_2}(H)\|_{L^2(S^2)}=o(RP),\qquad
          \|U_1-U_2\|_{L^2(B_{aR})}=o(R^{3/2}P) .\quad}              \tag{2}
\]
小量对所有上述入射一致。特别 \(f=0\) 时单束在真实壁与 \(RK\) 的远幅差为 \(o(R)\)，不依赖实方向。

## 二　光滑人工面的一致估计

对每个小的固定 \(\delta>0\)，选固定光滑 \(f_\delta\) 满足
\(\|f_\delta-f\|_\infty\le\delta/4\)，零偏移时直接取零。设
\[
            \Gamma_\delta=\{Ry+(f_\delta(y)+\delta)n(y):y\in\Sigma\}.
\]
固定 \(\delta\) 之后才令 R 趋于无穷。对在 \(\Gamma_\delta\) 外的光滑出射齐次解 V，需要
\[
 R^{-1/2}\|V\|_{H^1(B_{aR}\ {\rm 外域部分})}
   +\|\partial_{n_\delta} V\|_{L^2(\Gamma_\delta)}
                  \le C\|V|_{\Gamma_\delta}\|_{H^2(\Gamma_\delta)}.  \tag{3}
\]
常数 C 独立于 \(\delta\)，但 R 的下限可以依赖 \(\delta\) 及所选光滑逼近。以下第四至六节也适用于只知此解析估计的参考体。

零偏移时，无论星形还是非俘获，(3) 均由[双壁稿第六节](escape-1432.md)得到。具体说，该稿平行面拉回后有
\(\|F\|_2\le C\delta R^{-1/2}\|g\|_{H^2}\)，其 (10) 第一行给出 (3) 的体项，另一项即该稿 (9)。这里用到的固定体估计见 [Baskin–Spence–Wunsch，定理 3.1、3.5 与引理 2.3](https://arxiv.org/pdf/1504.01037#page=11)。

一般偏移时在固定尺度考虑光滑法图变动 \(K'\to K\) 于 \(C^2\)。第三节证明弱星形 K 对所有这样的列有如下统一高频界，外域齐次出射解 \((\Delta+k^2)u=0,\ u|_{\partial K'}=g\) 满足
\[
   \|u\|_{H_k^1(B_a\setminus\bar K')}+
             \|\partial_{n'}u\|_{L^2(\partial K')}
                    \le C \|g\|_{H_k^1(\partial K')},\qquad k\to\infty. \tag{4}
\]
加权一阶范数平方为梯度二范数平方加 \(k^2\) 倍函数二范数平方，面上取切向梯度。取 \(\partial K'=R^{-1}\Gamma_\delta,\ k=R,\ u(Y)=V(RY)\) 即得 (3)，右端甚至只需一阶范数。对固定 \(\delta\)，图在固定尺度的 \(C^2\) 偏移为 \(O_\delta(1/R)\)，足够趋零。若一致常数不存在，可对第 j 个坏 \(\delta\) 取任意大的 R 使图距离小于 \(1/j\) 而 (4) 的比值趋于无穷，矛盾。这个论证允许 f 的幅值任意大。

## 三　弱星形与不保号的光滑小扰动

设平移星心为 \(Y_0\)，记 \(X_0=Y-Y_0\)，\(G=\|g\|_{H^1_k}\)，\(Q=\|\partial_{n'}u\|_2\)，\(E=\|u\|_{H_k^1(B_a\setminus\bar K')}\)。先有
\[
                             Q\le C(G+E).                            \tag{5}
\]
确实取在障碍表面等于外域的外法向、支于 \(B_a\) 的实向量场 Z，积分
\[
 \operatorname{div}\left(2\Re[(Z\cdot\nabla\bar u)\nabla u]
                  +Z(k^2|u|^2-|\nabla u|^2)\right).
\]
边界得 \(Q^2-\|\nabla_{\partial K'}g\|_2^2+k^2\|g\|_2^2\)，体项由 \(CE^2\) 控制。Z 可以沿统一管邻域延拓，有一致一阶界。

取 \(r=|X_0|\)，固定 A 使 \(B_a\subset\{r<A\}\)，令 \(\phi=\max(A,r)\)。用 Morawetz 乘子，考察通量向量
\[
 J=2\Re[(X_0\cdot\nabla\bar u+\bar u+ik\phi\bar u)\nabla u]
                        +X_0(k^2|u|^2-|\nabla u|^2).
\]
它跨 \(r=A\) 连续，散度为
\[
          |\nabla u|^2+k^2|u|^2-2k\phi'(r)\Im(\bar u\,\partial_r u).
\]
内段即能量密度，外段为 \(|\partial_r u-iku|^2+|\nabla_{\tan}u|^2\)。外球上的径向通量
\(r(|\partial_r u-iku|^2-|\nabla_{\tan}u|^2)+2\Re(\bar u\partial_r u)\)
的积分由出射展开趋零。故
\[
 E^2\le-\int_{\partial K'}J\cdot n'
         \le \|(X_0\cdot n')_-\|_\infty Q^2+C G Q+C G^2 .
\]
这里 \(J\cdot n'\) 的法导平方系数是 \(X_0\cdot n'\)。按 \(C^2\) 小扰动，负部上确界趋零。以 (5) 吸收即得 (4)。没有假定变动后仍然星形。


## 四　真实场在领的外缘不丢失局部紧性

取 \(D>\|f\|_\infty+10\)，需要更小的 D 时最后限制即可。记
\[
   B=R^{-1}\|U\|_{L^2(T_D)},\qquad N=B+P,\qquad
   m(p)^2=N^2+\int_{T_D}\langle X-p\rangle^{-6}|U(X)|^2\,dX,
       \quad p\in R\Sigma .
\]
略去零入射。由参考面的二次面积增长及 Fubini，
\[
                   \int_{R\Sigma}m^2\,dS_p\le C R^2N^2.             \tag{6}
\]
不假设 B 已被 P 控制。写
\[
 \mu=(\partial_{n_O}U)\,dS_{\partial O},\qquad
     (\Delta+1)U=\mu,\qquad U=H-\Phi*\mu,\quad
                      \Phi(X)=e^{i|X|}/(4\pi |X|).
\]
最后一式用 \(U-H\) 出射。与[基本稿第二节](slab-1432.md)的零延拓论证相同，
\((\Delta+1)|U|\ge|\mu|\)。
在每个碰到壁的单位球测试非负截断，并用零迹 Caccioppoli 估计，得到
\[
 |\mu|(B_1(X))+\|U\|_{H^1(B_1(X))}
               \le C\|U\|_{L^2(B_2(X))},\qquad
                    \|\mu\|_{\rm TV}\le C R^2B.                    \tag{7}
\]
局部式对不碰壁的球也成立。总变差界用覆盖真实壁所在固定宽领的 \(O(R^2)\) 个单位球，有界重叠，放大后仍在 \(T_D\)。

任取中心列 \(p=Ry\) 并取子列 \(y\to y_*\)。用正交切向与 n 为标架，原点移到 p，记坐标 \((x,z)\)。下标 R 表示平移旋转后再除以 \(m(p)\)。在每个固定大小的盒中，真实壁按内含收敛到平面 \(z=f_*:=f(y_*)\)。由 (7) 及 m 的定义，\(U_R\) 在 \(|z|<D-3\) 内局部 \(H^1\) 有界，抽子列后有局部强二范数极限，极限在平面下方恒零，上方求解齐次方程，平面迹为零。压力 \(\mu_R\) 的每个单位球总变差受球心距的三次多项式控制，故可同时取其缓增分布极限。

还须处理 \(|z|\) 接近 D 时的紧性，避免全部 B 集中在外缘。下证同一子列 \(U_R\) 在任意固定球中均局部强二范数收敛，且在平面上方局部光滑收敛。关键是 P 未给出大球外 H 的增长界。取 \(\vartheta\in C_c^\infty(B_b)\) 在 \(\bar B_a\) 的邻域为一，改用
\[
        \widetilde U=\vartheta(X/R)H-\Phi*\mu,\qquad
        (\Delta+1)\widetilde U=\mu+[\Delta,\vartheta(X/R)]H.
\]
这样不改变各中心固定球上的场。换坐标归一后，交换子项在距中心至少 \(cR\) 处，由单位球内估计一致为 \(O(P/(Rm))\)，在缓增分布中趋零。由 (7) 及基本解在任意单位球上一致的绝对积分界，\(\widetilde U_R\) 每单位球一范数为 \(O(1+R^2)\)。

按[双壁稿第四节](escape-1432.md)分水平频率。令 \(\chi(\xi)\) 光滑紧支，在 \(|\xi|\le2\) 为一。高频用全 Fourier 乘子
\[
               -\frac{1-\chi(\xi)}{|\xi|^2+\tau^2-1}
\]
作用于上述归一源，故在缓增分布中收敛。低频取 \(\eta(z)\) 光滑，在 \(z\le-D+2\) 为零、\(z\ge-D+3\) 为一。
对 \(\eta\widetilde U_R\) 的方程，新增源
\(2\partial_z(\eta'\widetilde U_R)-\eta''\widetilde U_R\)
在垂直紧支、水平 Schwartz 测试上趋零。确实其高度带的 \(|x|\le c\sqrt R\) 部分在实体内部，因参考面高度误差为 \(O(|x|^2/R)\)，可取 c 足够小。余部由一范数的多项式界控制。对低频以垂直方向的零初值解算核
\[
       \chi(\xi)\mathbf1_{t>0}
           \frac{\sin(t\sqrt{1-|\xi|^2})}{\sqrt{1-|\xi|^2}}
\]
作用于源，在每个固定高度区间内分布收敛。这里可将紧支光滑测试倒向积分，所得源测试在 \(z\ge-D+2\) 内为垂直有界支集、水平 Schwartz 的光滑函数，根号为零处用幂级数。由此在 \(z>-D+3\) 有局部分布收敛。在 \(z<f_*\) 的每个紧集上最终本来就是零。在 \(z>f_*\) 的每个紧集上最终解齐次方程，故有局部光滑收敛。配合先前平面附近的强二范数紧性得证。

记极限为 V。它在平面上方求解 Helmholtz 方程并有零迹，可沿该面奇反射。反射后，平面附近任一固定半径小球内的任意固定阶导数在所有这些极限中一致有界，来自 m 的局部二范数控制与椭圆内估计。

## 五　两份人工面迹与领能量

对每个固定小的 \(\delta\)，沿任意几何和入射列有
\[
             \limsup_{R\to\infty}
                 \frac{\|U\|_{H^2(\Gamma_\delta)}}{RN}\le C\delta .  \tag{8}
\]
仅对值迹取切向导数。事实上第四节任一中心子列上，\(\Gamma_\delta\) 在局部光滑收敛到
\[
                 z=f_*+s,\qquad s=f_\delta(y_*)+\delta-f_*,
                         \qquad 3\delta/4\le s\le5\delta/4 .
\]
故该中心上方 \(U/m\) 值迹及一、二阶切向导数趋到 V 在该面上的相应量。V 在 \(z=f_*\) 各切向导数为零，奇反射估计使极限量至多 \(C\delta\)，与 \(\delta\) 无关的是 C。任意取中心均可如此抽子列。由 (6) 积分即得 (8)，面积比在固定 \(\delta\) 下趋一。


反设存在 \(P=o(B)\) 的列。将 (3) 用于 \(U-H\)，H 在人工面上的二阶值迹与法导二范数由单位球内估计至多为 \(CRP\)。结合 (8) 得
\[
              \limsup_{R\to\infty}
                \frac{\|\partial_{n_\delta} U\|_{L^2(\Gamma_\delta)}}{RN}
                                  \le C'\delta .                    \tag{9}
\]
下面说明法导不可能这样小。

固定 \(J>D+5\)，记 \(e(p)=\|U\|_{L^2(T_D\cap B_J(p))}\)。则
\[
 e\le C_Jm,\qquad
 \int_{R\Sigma} e^2\,dS_p\ge cR^2 B^2\ge c'R^2N^2
\]
对充分大 R 成立，因为每个领点在 J 距离内可取的中心至少占常数面积。由 (6) 可选固定 \(\sigma>0\) 使好中心 \(e\ge\sigma m\) 上的 \(m^2\) 积分至少为 \(c''R^2N^2\)。再由
\[
 \int_{R\Sigma}\int_{\Gamma_\delta\cap B_J(p)}
            |\partial_{n_\delta}U|^2\,dS\,dS_p
             \le C\|\partial_{n_\delta}U\|_2^2
\]
及 (9)，在充分大 R 可取好中心使内层积分至多 \(C\delta^2 m(p)^2\)。

取 \(\delta_j\downarrow0\)。每个 j 固定先取上述好中心列，按第四节抽取极限 \(V_j\)，其零面高度为 \(f_{*,j}\)。在正半侧距面 \(s_j\in[3\delta_j/4,5\delta_j/4]\) 处有
\[
 \|\partial_z V_j(\cdot,f_{*,j}+s_j)\|_{L^2(|x|<1)}\le C\delta_j,\qquad
                  \|V_j\|_{L^2(B_J\cap\{|z|<D\})}\ge\sigma.          \tag{10}
\]
第一项由人工面在局部光滑收敛及 \(J>D+5>\|f\|_\infty+5\) 保证所需圆盘落在积分球内，第二项由第四节强收敛及领特征函数几乎处处收敛。

还要保证对 j 再取极限时不丢失第二项。可从第 j 个 R 子列中各抽一个充分大的 \(R_j\ge j\)，使其中心归一场在 \(B_{J+1}\) 的二范数距离 \(V_j\) 小于 \(1/j\)，且中心 f 值与 \(f_{*,j}\) 相差小于 \(1/j\)。对这个对角列再用第四节，故可使 \(f_{*,j}\to f_*\)，\(V_j\) 在 \(B_{J+1}\) 强二范数收敛到同类极限 V。平面附近沿各自零面奇反射后由局部统一导数界及子列紧性光滑收敛，极限在上侧与 V 一致。由 (10)，V 于 \(|x|<1,\ z=f_*\) 的 Cauchy 数据全零，故在上半空间为零，与第二项矛盾。整个过程不需要 \(\delta\) 跟随 R 靠近真实粗糙壁时有统一导数界。

由此 \(B\le CP\)，否则在 \(R\to\infty,\ \epsilon\to0\) 上可取上述坏列。对稍宽的固定领重复并用 (7) 及有界重叠覆盖即得 (1) 第一项。


## 六　大球与真实远幅

固定一个允许的 \(\delta\)。由 (8)、\(N\le CP\) 与 H 的内估计，\(U-H\) 在 \(\Gamma_\delta\) 的二阶值迹至多 \(CRP\)。应用 (3)，在人工面外的 \(B_{aR}\) 内得到 \(H^1\) 界 \(CR^{3/2}P\)。加回 H 仍有同一量级，人工面内 U 只在固定宽领内可能非零，由第一项控制。对任意此人工面外的齐次出射场 W，使用
\[
 \|W^\infty\|_2^2=\Im\int_{\Gamma_\delta}
           \bar W\,\partial_{n_\delta}W\,dS
                 \le \|W\|_{L^2(\Gamma_\delta)}
                      \|\partial_{n_\delta}W\|_{L^2(\Gamma_\delta)} .
\]
取 \(W=U-H\)，由 (3) 得 (1) 最后一项。

再取相同 f 的两件，\(W=U_1-U_2\) 在同一人工面外齐次出射，远幅恰是散射远幅之差。对每个小的固定 \(\delta\)，(8) 给出
\[
        \limsup_{R\to\infty}
          \frac{\|W|_{\Gamma_\delta}\|_{H^2(\Gamma_\delta)}}{RP}
                                \le C\delta .
\]
用 (3) 及上述通量，远幅差除以 \(RP\) 的上极限和大球场差除以 \(R^{3/2}P\) 的上极限均至多 \(C'\delta\)。人工面内的 \(O(RP)\) 体二范数已被后一尺度吸收。令 \(\delta\downarrow0\) 即得 (2)。入射只通过大球内的 P 进入，故包括全部实方向单束，允许随 R 改变方向。
