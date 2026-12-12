# 第七轮　从一张零迹壁的 Cauchy 数据显式向内延拓

[第七轮报告](round-seven.md) · [物理源密度的虚宽](round-seven-strip.md) · [第二张壁的排除](round-seven-patch.md) · [Danus 事实 04edc39682c9ecc5](../../experiments/danus/signed-runs/round7-disk/04edc39682c9ecc5.md) · [Lean 有限阶消去](../../InverseScattering/InwardDiskJet.lean)

## 1　圆盘积分

令 \(p=(s,y)\)，局部壁为 \(x_3=f(p)\)，流体在上方，\(f\) 实解析，在基点附近 \(|\nabla f|<1/100\)。设 \(U\) 在图两侧解析，满足 \((\Delta+k^2)U=0\)，图上为零。记 \(q\) 为朝上的单位法向导数，\(A=q\sqrt{1+|\nabla f|^2}\)。复化时所有点积双线性。**应用时若真有严格嵌套匹配，内障碍物的总场已经提供穿过外图的解析芽。** 不必预设它能向内走多远。

对 \(\theta\in S^1,\ 0\le\lambda\le1\)，取从 \(h=0,F=0\) 出发的隐函数分支
\[
 F=h+f(\zeta)-f(p),\qquad \zeta=p+i\lambda F\theta.
\]
则对小的实 \(h\) 有
\[
 \boxed{\displaystyle U(p,f(p)-h)=
 -\frac1{2\pi}\int_{S^1}\!\int_0^1
 \frac{\lambda F A(\zeta)\cos(k F\sqrt{1-\lambda^2})}
 {(1-i\lambda\theta\cdot\nabla f(\zeta))\sqrt{1-\lambda^2}}\,
 d\lambda\,d\theta .}                                                     \tag{1}
\]
\(d\theta\) 是弧长。只要隐根对所有积分参数联合连续地延伸，参数点仍在同一全纯数据域内，隐式分母非零，右边就继续给出向内的解析延拓。理由是参数集紧，局部隐函数定理可统一取复 \(h\) 邻域，被积函数由常数乘可积权控制。端点恰触及虚宽边缘时只使用单侧极限，另证连续性。

## 2　证明

对解析 \(B\)，定义平面上的 Cauchy 解算子
\[
 J_B(p,t)=\frac1{2\pi}\int_{S^1}\!\int_0^1
 \frac{\lambda t B(p+i\lambda t\theta)\cos(k t\sqrt{1-\lambda^2})}
 {\sqrt{1-\lambda^2}}\,d\lambda\,d\theta
 =\sum_{\ell\ge0}\frac{t^{2\ell+1}}{(2\ell+1)!}\,L^\ell B(p),
 \qquad L=-\Delta_p-k^2 .
\]
代 \(\lambda=\sin\phi\)，利用上下半球对称，左边为 \(tB(p+it\omega_T)e^{ikt\omega_3}\) 的球面概率平均。将旋转对称性给出的偶阶矩
\(\int_{S^2}(\omega\cdot a)^{2\ell}\,dS/(4\pi)=(a\cdot a)^\ell/(2\ell+1)\)
作为多项式恒等式代入可交换的微分符号，即得级数。从而 \(J_B\) 解 Helmholtz 方程。

平移竖直坐标使 \(f(p_0)=0\)。取小复球半径 \(\rho\)，其上 \(|f|\le\rho/40\) 且 \(A\) 有界。令
\[
                  V(p,t)=\sum_{n\ge0}\frac1{n!}
                                  \partial_t^n J_{A f^n}(p,t).
\]
在 \(|p-p_0|,|t|<\rho/8\) 这给出正常收敛的 Helmholtz 解。在 \(|t|=\rho/2\) 上 \(J_{A f^n}\) 的模至多 \(C(\rho/40)^n\)。Taylor 展开按原来的幂次 \(j\) 分组，绝对值和由
\(C(2/\rho)^j(|t|+\rho/40)^j\le C(3/10)^j\)
控制。再微分一次仍收敛。于是可在 \(t=-f(p)\) 用二项式定理合并
\[
 \begin{split}
 V(p,-f(p))&=\sum_{\ell\ge0}
 \frac{[L_\xi^\ell(A(\xi)(f(\xi)-f(p))^{2\ell+1})]_{\xi=p}}{(2\ell+1)!}=0,\\
 V_t(p,-f(p))&=\sum_{\ell\ge0}
 \frac{[L_\xi^\ell(A(\xi)(f(\xi)-f(p))^{2\ell})]_{\xi=p}}{(2\ell)!}
 =A(p)\sum_{\ell\ge0}(-|\nabla f(p)|^2)^\ell
 =\frac{A(p)}{1+|\nabla f(p)|^2}.
 \end{split}
\]
第一行的消失次数高于微分次数。第二行仅留下最高阶算子作用于线性项的幂。因此 \(-V(p,-x_3)\) 的图上值为零，朝上法向导数为 \(q\)。用 \(x_3-f(p)\) 展开，法向二阶项系数 \(1+|\nabla f|^2\ne0\)，两个 Cauchy 数据逐阶决定其余所有 Taylor 系数。由解析性即得 \(U=-V(p,-x_3)\)。

最后在积分内置
\(g(z)=f(p+i\lambda z\theta)\)，
\(B_0(z)=z A(p+i\lambda z\theta)\cos(kz\sqrt{1-\lambda^2})\)。
用 Cauchy 公式和几何级数
\[
 \sum_{n\ge0}\frac{\partial_t^n(B_0(t)g(t)^n)}{n!}
  =\frac1{2\pi i}\oint_{|z-t|=\rho/3}
        \frac{B_0(z)}{z-t-g(z)}\,dz
  =\frac{B_0(F)}{1-g'(F)} .
\]
由 Rouché 定理圆内恰有一个单根。代 \(t=h-f(p)\)，得到 (1)。所有求和界都对积分参数一致。

## 3　形式化边界

设 \(D,E\) 为任意交换环上两个满足 Leibniz 法则的加性算子，\(L=-(D^2+E^2+k^2)\)，\(f\) 已减去在测试点的值。令 \(C=[L,f]\)，则 \([C,f]=2r\)，其中 \(r=-((Df)^2+(Ef)^2)\) 作乘法。对满足 \(\mathrm{ev}(f)=0\) 的环同态，
\[
 \mathrm{ev}(L^\ell(f^{2\ell}B))=(2\ell)!\,\mathrm{ev}(r)^\ell\mathrm{ev}(B),
 \qquad \mathrm{ev}(L^\ell(f^{2\ell+1}B))=0 .
\]
[InwardDiskJet](../../InverseScattering/InwardDiskJet.lean) 核验二项式、两次交换子、乘积展开及这两个任意阶结论，见[公理清单](../../experiments/devcloud/20261212T062415Z-c11bba7a/lean-target-axioms.log)。交换子计算本身不必假设 \(D,E\) 互相交换。解析函数环的实例化、球面平均、无穷级数与积分围道仍属于书面证明。
