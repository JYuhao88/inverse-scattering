# 第 594 轮　实漂移排除两列有限球谐，球壁的衰减支随之排除

[411 实漂移](drift-411.md) · [416 零平方和](zero-416.md) · [587 原子支](pole-587.md) · [590 球谐二分](radial-590.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　结论

缩放到 \(k=1\)。给定任一光滑合法单件 \(D\) 和任意实单位方向 \(d\)。在其内开球上取两条实壁荷 \(q_1,q_2\in L^2(\partial D)\) 的真实出射单层内值 \(F_j=U_j+iV_j\)，允许其中一列为零。写 \(U=(U_1,U_2),\ V=(V_1,V_2)\)。只假设
\[
  M=F_1^2+F_2^2,\qquad
  0=\Re[(\Delta-2i\partial_d)M]=\Delta\Re M+2\partial_d\Im M .      \tag{1}
\]
由 [411 §2](drift-411.md)，\(U,V\) 都有温和 Helmholtz 整延拓，(1) 在整个实空间成立。取 [590](radial-590.md) 的极限
\[
               C=\lim_{r\to\infty}\fint_{S^2}|U(r\theta)|^2\,dS_\theta .
\]
它与球心无关。若 \(C=0\)，两组角密度的球谐系数都有阶乘衰减。

* **任意单件。** 若关于某个共同实中心，\(U,V\) 均只有有限球谐阶，则 \(q_1=q_2=0\)。在 \(C=0\) 支，只要求 \(U\) 或 \(V\) 中一组只有有限球谐阶即可。有限阶指两分量都截尾，允许不同的最高阶。
* **球壁。** 若 \(D\) 是任意实球，\(C=0\) 就迫使 \(q_1=q_2=0\)。不用预设荷的球谐截尾或排除球的内共振。

第一项的核心是一个纯乘积引理。它只看 (1) 的实部，不需要先证明虚部也为零。两列的限制用在 \(M=(F_1+iF_2)(F_1-iF_2)\) 的因式分解。

## 2　有限球谐乘积的最高两阶

设 \(f,g\) 是同一实中心的两个正则 Helmholtz 波，都只有有限球谐阶。平移中心至原点。证明
\[
             \Re[(\Delta-2i\partial_d)(fg)]=0
          \quad\Longrightarrow\quad f=0\ \text{或}\ g=0.           \tag{2}
\]
反设均非零。写 \(x=r\theta,\ t=d\cdot\theta\)，用球 Bessel 函数 \(j_l\) 展开
\[
  f=\sum_{l=0}^m j_l(r)P_l(\theta),\qquad
  g=\sum_{l=0}^n j_l(r)Q_l(\theta),\qquad P_m,Q_n\ne0 .
\]
这里 \(P_l,Q_l\) 是次数 \(l\) 的复球谐，已把平面波展开中的相位吸收进去。设 \(h=m+n\)，记 \(\Pi_l\) 为次数 \(l\) 的投影。

两条非零复球谐的乘积在次数之和处的投影非零。确实，将它们视为三元齐次谐多项式，若最高谐项为零，由齐次谐分解，乘积被 \(x_1^2+x_2^2+x_3^2\) 整除。此二次型秩三，在复数上不可约，故整除一个因子，与谐分解的直和性矛盾。特别 \(Y_l\mapsto\Pi_{l+1}(tY_l)\) 单射，且
\[
                         L=\Pi_h(P_m Q_n)\ne0 .
\]

若 \(Y_l\) 是齐次谐多项式 \(\mathcal Y_l\) 的球面限制，则
\[
 \partial_d\big[p(r)Y_l(\theta)\big]
   =\left(p'-\frac l r p\right)tY_l(\theta)
             +\frac p r(\partial_d\mathcal Y_l)(\theta).
\]
第二项只有 \(l-1\) 阶，第一项只含 \(l\pm1\) 阶，负阶视为零。于是将 (2) 左端投影到 \(h+1\) 阶得
\[
       2\left(\frac{d}{dr}-\frac h r\right)(j_m j_n)
                         \Pi_{h+1}(t\,\Im L)=0 .
\]
该径向因子不恒为零，否则 \(j_m j_n\) 是 \(r^h\) 的常数倍，与无穷远衰减及非零性冲突。故 \(\Im L=0\)，记 \(A=\Re L\ne0\)。

再投影到 \(h\) 阶。Laplace 项只取 \(j_m j_n L\)。方向导数只取 \(h-1\) 阶的升阶项，而 \(P_mQ_n\) 由奇偶性不含 \(h-1\) 阶。记
\[
 B=\Pi_h\!\left(t\,\Im\Pi_{h-1}(P_{m-1}Q_n)\right),\qquad
 E=\Pi_h\!\left(t\,\Im\Pi_{h-1}(P_m Q_{n-1})\right).
\]
若 \(m=0\) 删去 \(B\) 项并记 \(B=0\)，若 \(n=0\) 对 \(E\) 同样处理。除以二，所得等式为
\[
 \frac A2\,\Delta_h(j_m j_n)
    +B\,L_{h-1}(j_{m-1}j_n)+E\,L_{h-1}(j_m j_{n-1})=0,             \tag{3}
\]
其中 \(\Delta_h p=p''+2p'/r-h(h+1)p/r^2,\ L_s p=p'-sp/r\)。所有系数均在同一个实球谐空间。

## 3　三项径向函数不允许 (3)

置
\[
 X=-j_m j_n+j_{m+1}j_{n+1},\qquad
 Z=\frac{j_m j_{n+1}}r,\qquad T=\frac{j_{m+1}j_n}r .
\]
由 \(\Delta_l j_l=-j_l,\ j_l'=l j_l/r-j_{l+1}\)，
\[
 \frac12\Delta_h(j_m j_n)
   =-j_mj_n+j_m'j_n'-\frac{mn}{r^2}j_mj_n=X-mZ-nT .
\]
当 \(m\ge1\) 时，由 \(j_{m-1}=(2m+1)j_m/r-j_{m+1}\) 得
\[
 L_{h-1}(j_{m-1}j_n)=-j_mj_n-j_{m-1}j_{n+1}=X-(2m+1)Z .
\]
交换 \(m,n\) 给另一项。因此包括缺项取零的情况，(3) 一律给
\[
 (A+B+E)X-[mA+(2m+1)B]Z-[nA+(2n+1)E]T=0 .                       \tag{4}
\]
固定阶的 \(j_l(r)=r^{-1}\sin(r-l\pi/2)+O(r^{-2})\)，所以
\[
 X=r^{-2}\cos(2r-h\pi/2)+O(r^{-3}),\qquad Z,T=O(r^{-3}).
\]
沿余弦为一的半径趋于无穷，得到 \(A+B+E=0\)。

若 \(m=n\)，则 \(Z=T\) 不恒零，余式要求
\(2mA+(2m+1)(B+E)=0\)，即 \(A=0\)。若 \(m\ne n\)，\(Z,T\) 不成比例。由 \(j_l(r)\sim r^l/(2l+1)!!\)，零点附近 \(Z/T\to(2m+3)/(2n+3)\)。在 \(r-m\pi/2=\pi/4\bmod\pi\) 的无穷序列上，设 \(\alpha=r-m\pi/2,\ \beta=r-n\pi/2\)，则
\[
 \frac Z T=\frac{\sin\alpha\cos\beta}{\cos\alpha\sin\beta}+o(1)
       \longrightarrow (-1)^{m-n} .
\]
两极限不同。于是 (4) 要求 \(B=-mA/(2m+1)\)，\(E=-nA/(2n+1)\)。代回 \(A+B+E=0\) 得
\[
             \left(\frac1{4m+2}+\frac1{4n+2}\right)A=0 .
\]
两种情形均与 \(A\ne0\) 矛盾，证明 (2)。

取 \(f=F_1+iF_2,\ g=F_1-iF_2\)。若两组实波均只有有限阶，(2) 使某份 \(q_1\pm i q_2\) 的单层在内域为零。单层迹连续，真实外域的零 Dirichlet 出射解为零，法导跳跃式给 \(q_1\pm i q_2=0\)。两荷为实，故都为零。此处也可用 [416](zero-416.md)，两列时直接作一次单层单射即可。

## 4　由相邻阶交换子进入有限阶

以下用 \(C=0\)。相对选定实中心，用正指数和球概率面积 \(d\sigma\) 写
\[
 U(x)=\int e^{i\omega\cdot x}u(\omega)\,d\sigma,\qquad
 V(x)=\int e^{i\omega\cdot x}v(\omega)\,d\sigma .
\]
记 \(a_l=\|\Pi_l u\|_2,\ b_l=\|\Pi_l v\|_2\)，包含全部实列的平方和。由 [590 §§1–2](radial-590.md) 两者均有阶乘界。还用该篇末尾的相邻阶估计
\[
 D_l=\frac{a_l^2-b_l^2}{2l+1},\qquad
       (l+1)|D_l-D_{l+1}|\le 2(a_{l+1}b_l+a_l b_{l+1}).             \tag{5}
\]
为核对常数，取 \(R,Q\) 为 \(|U|^2-|V|^2,\ U\cdot V\) 的 Fourier 变换。谱变量为 \(\xi=\omega-\eta\)，\(s=1-|\xi|^2/2=\omega\cdot\eta\)。由 (1) 有 \((1-s)R=2i(d\cdot\xi)Q\)。以 \(\sum_{j=0}^l(2j+1)\mathsf P_j(s)\) 测试，\(\mathsf P_j(1)=1\) 为 Legendre 多项式。三项递推和加法公式使左侧正是 \((l+1)(D_l-D_{l+1})\)。右侧用 \(U\cdot\bar V\) 作积，得到两份密度与乘子 \(t=d\cdot\omega\) 及 \(\Pi_{\le l}\) 的交换子配对，外乘 \(2i\)。只有 \(l,l+1\) 间的两个块，乘子范数至多一，故得 (5)。

若 \(a_l\) 或 \(b_l\) 之一最终恒零，则 (5) 给 \(D_l\) 最终恒定。由 \(C=0\) 该常数为零，另一组也截尾。平面波展开在各阶只是乘 \(i^l j_l(r)\)，故 §§2–3 适用。

现在设 \(D=B_R(0)\)，以球心为展开中心。外壁荷依球谐分解，记其在单位球参数下的 \(l\) 阶为 \(q_l\)。取核 \(e^{i|x-y|}/(4\pi|x-y|)\)。对 \(r<R\)，单层加法公式给
\[
 \Pi_l F(r\,\cdot)=i R^2 h_l^{(1)}(R)\,j_l(r) q_l,\qquad
       i^l\Pi_l u=-R^2 y_l(R)q_l,\qquad
       i^l\Pi_l v= R^2 j_l(R)q_l .                                 \tag{6}
\]
确实加法公式在概率面积下的投影核为 \((2l+1)\mathsf P_l\)，真实面元给 \(4\pi R^2d\sigma\)，抵消自由核中的 \(4\pi\)。最后两式用了 \(q_l\) 为实向量函数。对固定 \(R>0\)，由 [416 §1](zero-416.md) 的正则积分及 [591 §4](channel-591.md) 的倒序 Hankel 展开，
\[
 |j_l(R)|\le C_R R^l/(2l+1)!!,\qquad
                 y_l(R)\sim -(2l-1)!!\,R^{-l-1} .
\]
故充分高阶 \(b_l=\epsilon_l a_l\)，其中 \(\epsilon_l=|j_l(R)/y_l(R)|\) 可求和。无须在任何低阶除以球函数。

取 \(l\) 足够大，使以后各阶 \(\epsilon_j\le1/2\)。令 \(A_l^*=\sup_{j\ge l}a_j<\infty\)。从 \(D_\infty=0\) 向前对 (5) 求和给
\[
 \frac{3 a_l^2}{4(2l+1)}
 \le D_l
 \le \sum_{j\ge l}\frac{2a_ja_{j+1}}{j+1}
                       (\epsilon_j+\epsilon_{j+1})
 \le \frac{4(A_l^*)^2}{l+1}\sum_{j\ge l}\epsilon_j .
\]
因而 \(a_l^2\le(32/3)(A_l^*)^2\sum_{j\ge l}\epsilon_j\)。同一估计对每个后续指标成立，右端可统一用当前的 \(l\) 控制。取后续上确界，尾和足够小时只能 \(A_l^*=0\)。这使两组同时截尾，证明球壁结论。

**范围。** (5)–(6) 的截尾步骤对任意有限列都成立，(2) 和本篇最终排除只针对至多两列。一般非球壁上 [590](radial-590.md) 的阶乘尾允许无限多个非零阶，不能直接选最高阶。球壁结论也只排除 \(C=0\) 的非零解，真实平面波单件实验属于正支。本文没有判定一般无原子衰减支或原题同测。纸笔推导，未形式化。
