# 第六十轮补注　星形单层支撑壁上的球谐 Abel 极限

这是一条独立的书面推论，未送 Danus，未作 Lean 核验。它补充[实部秩一与整壁互易性](round-sixty-singular.md)。对非零半定实部的零恒等式，这里取消反对称矩阵在核上的全部限制，代价是要求支持同一组实密度的一张整壁严格星形。

## 1. 假设与结论

固定 \(k>0\)。设 \(D\subset\mathbb R^3\) 为光滑有界域，平移坐标后
\[
      D=\{0\}\cup\{r\omega:\omega\in\mathbb S^2,\ 0<r<\rho(\omega)\},
      \qquad \rho\in C^\infty(\mathbb S^2),\quad \inf\rho>0.
\]
取 \(m\) 个光滑实密度组成行 \(q\)，在整个 \(D\) 内定义行
\[
  F(x)=\int_{\partial D}
            \frac{e^{ik|x-y|}}{4\pi |x-y|}\,q(y)\,dS_y=R(x)+iH(x).
\]
设 \(X=S+iK\) 为常 Hermitian 矩阵，\(S\) 实对称半正定，可为零，\(K\) 实反对称，**任意秩**。设非空内开集上 \(FXF^*=c\in\mathbb R\)，则

1. \(c\ge0\)。若 \(S=0\)，必有 \(c=0\)。
2. 若 \(c=0\)，则 \(F(x)v=0\) 对 \(x\in D,\ v\in{\rm ran}\,S\) 恒成立。故列实线性无关时 \(S=0\)。
3. 若 \(c>0\)，则 \(F(x)v\) 对每个 \(v\in{\rm ran}\, S\) 都有全空间 Helmholtz 延拓。它可以写为球面分布作用在平面波 \(e^{ik\omega\cdot x}\) 上，该分布属于每个 \(H^{-1-\varepsilon}(\mathbb S^2)\)，\(\varepsilon>0\)。下文还给出角阶能量的 Abel 渐近式。

半负定时把 \(X,c\) 同时变号即可。上述结论只检验恒等式，既不保证真实匹配必产生奇异证书，也不排除正的秩一复证书。物理应用时要求组装列在某个严格星形实体内部恰为该壁上实密度的出射单层。若列在更大连通域内满足 Helmholtz 方程，可在该域中传播恒等式和线性关系。

## 2. 在最小内球作角阶分离

以 \(Y_{\ell b}\) 表示通常面积测度下实正交归一球谐，\(j_\ell,y_\ell\) 分别表示第一、第二类球 Bessel 函数，取 \(y_0(a)=-\cos(a)/a\)。定义实行
\[
 A_{\ell b}=\int_{\partial D}y_\ell(k|x|)Y_{\ell b}(\widehat x) q(x)\,dS_x,\qquad
 B_{\ell b}=\int_{\partial D}j_\ell(k|x|)Y_{\ell b}(\widehat x) q(x)\,dS_x .
\]
由出射 Green 核球谐加法公式，在 \(r<\min\rho\) 上
\[
 F(r\omega)=k\sum_{\ell,b}j_\ell(kr)Y_{\ell b}(\omega)(-A_{\ell b}+iB_{\ell b}).
\]
这里 \(ik(j_\ell+i y_\ell)=-k y_\ell+i k j_\ell\) 决定符号。展开在任意较小闭球上一致收敛。该加法公式也可直接由正则径向解 \(j_\ell\)、出射径向解 \(j_\ell+i y_\ell\) 的 Wronskian \(i/a^2\) 和源处法导跳跃得到。

记
\[
 d_\ell=\sum_b(A_{\ell b} S A_{\ell b}^t+B_{\ell b} S B_{\ell b}^t)\ge0,
 \qquad C_\ell=\sum_b A_{\ell b} K B_{\ell b}^t .
\]
实解析性把恒等式传到整个 \(D\)。在内球作球面积分后
\[
      k^2\sum_{\ell\ge0}(d_\ell-2 C_\ell)j_\ell(kr)^2=4\pi c.
\]
又 \(\sum_{\ell\ge0}(2\ell+1)j_\ell(kr)^2=1\)，可由平面波的球面 Parseval 等式得到。逐阶比较 \(r=0\) 的 Taylor 系数，\(j_\ell(kr)^2\) 首项次数严格递增，故
\[
                k^2(d_\ell-2 C_\ell)=4\pi c(2\ell+1).                   \tag{1}
\]
所有比较均在小球内进行。具体地，对固定 \(0<a_0\le a\le a_1\)，大 \(\ell\) 时 \(|j_\ell(a)|\le C a^\ell/(2\ell+1)!!\)，\(|y_\ell(a)|\le C(2\ell-1)!!/a^{\ell+1}\)，由下节的级数立得。结合球谐加法公式带来的多项式因子，这也保证在任意较小复 \(r\) 圆盘上的局部正规收敛。

真正需要处理的是 \(C(z)=\sum_\ell C_\ell z^\ell\)。对于不等半径的壁点，不能直接在 \(z=1\) 按角阶交换积分与求和。

## 3. 非等半径的核

令 \(a,b\) 取值于固定正紧区间，\(u=\cos\theta\)，\(0\le\theta\le\pi\)。引入只在 \(|z|b/a<1\) 先定义的级数
\[
    L(z;a,b,u)=\sum_{\ell\ge0}(2\ell+1)
                      y_\ell(a)j_\ell(b)P_\ell(u) z^\ell .
\]
以下给出三个性质。

* 若 \(0<\theta\le\pi\)，该核沿正实 \(z\) 轴解析延拓至 \(1\)，且在 \(z=1\) 随正 \(a,b\) 实解析。若 \(\theta=0\)，只用 \(0\le zb/a<1\)。
* 在 \(0\le z\le1,\ \theta>0\) 上，
\[
                   |L(z;a,b,u)|\le C(1+\theta^{-1}).                  \tag{2}
\]
* 对 \(\theta>0\)，
\[
 L(1;a,b,u)=-\frac{\cos\sqrt{a^2+b^2-2abu}}{\sqrt{a^2+b^2-2abu}}.         \tag{3}
\]
特别地，延拓值对调两半径不变。

### 3.1 将 Bessel 级数变成可控的角核

用升阶乘 \((v)_j\) 记号，精确级数为
\[
 \begin{split}
 j_\ell(b)&=\frac{b^\ell}{(2\ell+1)!!}
    \sum_{p\ge0}\frac{(-b^2/4)^p}{p!(\ell+3/2)_p},\\
 y_\ell(a)&=-\frac{(2\ell-1)!!}{a^{\ell+1}}
    \sum_{s\ge0}\frac{(-a^2/4)^s}{s!(1/2-\ell)_s}.
 \end{split}
\]
第二式也可从半整数阶 \(J_{-\ell-1/2}\) 得到，约定 \((-1)!!=1\)。置 \(w=zb/a\)。在 \(|w|<1\) 内，利用 \(|(1/2-\ell)_s|^{-1}\le2^s,\ |P_\ell(u)|\le1\)，三重级数绝对收敛。于是
\[
 L=-\frac1a\sum_{p,s\ge0}
       \frac{(-b^2/4)^p(-a^2/4)^s}{p!s!}\,U_{p,s}(w,u),\qquad
 U_{p,s}=\sum_{\ell\ge0}
 \frac{w^\ell P_\ell(u)}{(\ell+3/2)_p(1/2-\ell)_s}.
\]

将 \(U_{p,s}\) 的 \(\ell<2s\) 部分单独保留。对有界 \(|w|\le W\) 它至多为 \(C_W^{s+1}\)。其余部分用
\[
 \begin{split}
 (\ell+3/2)_p^{-1}&=\int_0^1 t^\ell\,d\beta_p(t),\\
 (1/2-\ell)_s^{-1}
 &=(-1)^s\int_0^1 v^\ell\,d\gamma_s(v),\\
 d\beta_p(t)&=\frac{t^{1/2}(1-t)^{p-1}}{(p-1)!}\,dt,\qquad
 d\gamma_s(v)=\frac{v^{-s-1/2}(1-v)^{s-1}}{(s-1)!}\,dv
 \end{split}
\]
表示，零下标取点质量 \(\delta_1\)。第二个积分只用于 \(\ell\ge2s\)，\(\gamma_s\) 单独可有无限质量。因此尾部恰为
\[
 (-1)^s \int\!\!\int
 \left[\frac1{\sqrt{1-2u wtv+(wtv)^2}}-
              \sum_{0\le\ell<2s} (wtv)^\ell P_\ell(u)\right]
 d\beta_p(t)\,d\gamma_s(v).                                           \tag{4}
\]
方根从 \(w=0\) 的正值延拓。

### 3.2 控制余项和解析延拓

取 \(W\ge1\) 且 \(|w|\le W\)。在 \(|wtv|\le1/2\) 处，方括号由原生成函数的尾和至多为 \(2|wtv|^{2s}\)。乘 \(d\gamma_s\) 可积，所得界为 \(C_W^{s+1}\)，对 \(p\) 一致。在其余区域 \(v\ge1/(2W)\)，故积分权总质量至多 \(C_W^{s+1}\)，有限和也只有指数于 \(s\) 的增长。对实 \(w\ge0,\ wtv\ge1/2\)，
\[
 1-2u wtv+(wtv)^2=(1-wtv)^2+2wtv(1-\cos\theta)\ge c_0\theta^2 .
\]
因此整个 \(U_{p,s}\) 在实轴上以 \(C_W^{s+1}(1+\theta^{-1})\) 为界，外层 \(p!s!\) 足以求和，得 (2)。

若 \(0<\theta\le\pi\)，则二次式在实 \(wtv\ge0\) 从不为零。固定一个有界实线段后，在其足够小的复邻域内，对所有 \(t,v\in[0,1]\) 同时选取正支延拓。以上估计中将 \(\theta^{-1}\) 换成该邻域的固定常数即可，(4) 及外层级数局部正规收敛。其结论对一族参数也成立，只要二次式在实参数紧集上的下界严格为正。这证明所需的解析性，包括允许 \(a,b\) 在正值附近复变。对 \(0<b<a\)，(3) 由普通出射加法公式取实部直接得到，此时 \(z=1\) 仍在收敛圆内。固定 \(\theta>0\) 后沿正 \(a,b\) 的连通域解析延拓，才得到 \(b\ge a\) 的 (3)。

## 4. 先延拓双积分，再用系数正性

记 \(\theta=\angle(x,y)\)。由球谐加法定理，在 \(|z|<\min\rho/\max\rho\) 内
\[
 C(z)=\frac1{4\pi}\int_{\partial D}\!\!\int_{\partial D}
      q(x)K q(y)^t L(z;k|x|,k|y|,\cos\theta)\,dS_x\,dS_y .              \tag{5}
\]
这个小圆盘一般严格小于单位圆盘。对真实壁点，在 \(0\le z\le z_0<1\) 上，(4) 分母里的二次式具有与壁点及 \(t,v\) 无关的正下界。否则由紧性在某对点上必同时有 \(u=1,\ wtv=1\)。严格星形保证两点同向必重合，从而 \(w=z\le z_0<1\)，矛盾。故 (5) 右侧沿 \(0\le z<1\) 是初始 \(C\) 的解析延拓。

当实 \(z\uparrow1\) 时，(2) 在壁面对上给出可积控制，因为严格星形光滑图的面积 Jacobian 有界，而 \(\theta^{-1}\) 在球面对上可积。利用 (3) 与 \(K^t=-K\)，双积分对换 \(x,y\) 后变号，故
\[
                  \lim_{z\uparrow1} C(z)=0 .                           \tag{6}
\]
这里极限首先是解析延拓的极限，尚未使用原幂级数在单位圆内的收敛性。

由 (1)，非负系数级数 \(D_0(z)=\sum_\ell d_\ell z^\ell\) 的初始收敛半径正，且沿 \(0\le z<1\) 解析延拓为
\[
         D_0(z)=2 C(z)+\frac{4\pi c}{k^2}\frac{1+z}{(1-z)^2}.
\]
它的收敛半径至少为一。事实上，若半径为 \(0<R_*<1\)，从左侧趋向 \(R_*\) 时，逐阶导数的非负级数由单调收敛等于延拓函数在 \(R_*\) 的相应有限导数。在 \(R_*\) 的 Taylor 展开取足够小的正增量 \(\delta\)，按非负性交换求和得到 \(\sum_\ell d_\ell(R_*+\delta)^\ell<\infty\)，与半径定义矛盾。于是由 (6)
\[
           k^2\sum_{\ell\ge0} d_\ell z^\ell
              =4\pi c\,\frac{1+z}{(1-z)^2}+o(1),
                      \qquad z\uparrow1 .                             \tag{7}
\]

这立即排除 \(c<0\)。\(S=0\) 时左边恒零，故 \(c=0\)。若 \(c=0\)，则每个 \(d_\ell=0\)，所以所有 \(A_{\ell b},B_{\ell b}\) 都消去 \({\rm ran}\,S\)，先在内球、继而在整个 \(D\) 得到结论。

## 5. 正常数时的分布谱及局限

若 \(c>0\)，在 (7) 取 \(z=1-1/(L+1)\)，对 \(\ell\le L\) 有 \(z^\ell\) 一致正下界，故
\[
              \sum_{\ell\le L}d_\ell=O((1+L)^2).
\]
对 \(v\in{\rm ran}\,S\) 有 \(|A_{\ell b}v|^2\le C_v A_{\ell b}S A_{\ell b}^t\)，\(B_{\ell b}\) 同理。令
\[
     f_{\ell b}=\frac{k(-A_{\ell b}+iB_{\ell b})v}{4\pi i^\ell}.
\]
按二进制角阶分块，
\[
 \sum_{\ell,b}(1+\ell(\ell+1))^{-1-\varepsilon}|f_{\ell b}|^2
        \le C_v\left(1+\sum_{j\ge0}2^{-2\varepsilon j}\right)<\infty.
\]
实球谐基下取这些系数的复分布 \(f\)，配对采用双线性约定。由平面波展开 \(4\pi i^\ell j_\ell(kr)Y_{\ell b}(\widehat x)\) 正是 \(e^{ik\omega\cdot x}\) 的相应角系数，故 \(f\) 作用于该平面波所给出的整解在内球等于 \(Fv\)，进而在 \(D\) 上一致。这一谱界仍允许平面波的点质量。

本论证的几何依赖集中在 (5) 的双积分延拓。如果某条从原点出发的射线碰到两张不同半径的壁，则 \(0<z<1\) 已可能有 \(u=1,\ z|y|/|x|=1\)。对每对不共线点作延拓并有实轴可积控制，仍不足以说明穿过该参数时的双积分是解析延拓。因此这里没有声称对一般非星形几何去掉了混合函数的秩条件。
