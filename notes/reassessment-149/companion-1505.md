# 第 1505 轮　孤立纯束的时间反演伴随行，每条平行直线上的复零深度

[常强度](intensity-1504.md) · [三实列](three-1505.md) · [时间反演](angle-1406.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔必要条件。** 假设固定严格嵌套对的两实壳列 \(w_1,w_2\) 已校准为真纯束的实、虚部。令 \(F_j\) 为[常强度稿](intensity-1504.md)的候选入射层，\(F_1+iF_2=p=e^{ikd\cdot x}\) 于 O。以下把伴随整波 \(Q=F_1-iF_2\) 的复零点沿每条平行于 d 的直线计数。条件对任意重数都成立，二重时这两列已充满室根空间。

## 一　伴随行与轴投影量

真出射远幅按 \(e^{ikr}/r\) 写为 A。令
\[
    h(\omega)=-\frac{ik}{2\pi}\overline{A(-\omega)},\qquad
    Q(x)=\bar p(x)+\int_{S^2}e^{ik\omega\cdot x}h(\omega)\,dS_\omega .
\]
实 x 上的 \(\bar p\) 用负指数作整延拓。上式由真实压力的正弦层得到，亦即 \(C S\delta_d\) 的角谱，C 为反足共轭。光学定理给
\[
              \Re h(-d)=-\tfrac12\|h\|_2^2<0.                      \tag{1}
\]
严格性因单束不可能在壁上处处零。

固定 \(y\in d^\perp\)，以 \(\Pi\) 记绕 d 作方位角平均，置
\[
     b(y)=\|\Pi(e^{ik\omega\cdot y}h(\omega))\|_2^2,\qquad
     G_y(z)=e^{ikz}Q(y+zd),\qquad
     D(y)=\sum_{\Im z>0,\ G_y(z)=0}\Im z
\]
重根按重数。则每条线都有有限个闭上半平面零点，而且
\[
 \begin{aligned}
 \operatorname {PV}\!\int_\mathbb R (|Q(y+td)|^2-1)\,dt
       &= \frac{2\pi^2}k\big(2b(y)-\|h\|_2^2\big),\\
 \operatorname {PV}\!\int_\mathbb R \log |Q(y+td)|^2\,dt
       &= -\frac{2\pi^2}k\|h\|_2^2+4\pi D(y),\\
 \int_\mathbb R
     (|Q(y+td)|^2-1-\log |Q(y+td)|^2)\,dt
       &= \frac{4\pi^2}k b(y)-4\pi D(y)>0 .
 \end{aligned}                                                       \tag{2}
\]
PV 只指无穷远处对称截断，实零点处的对数可积。特别
\[
                    0\le D(y)<\pi b(y)/k\le\pi\|h\|_2^2/k.
\]
远离轴心的所有平行线都满足 \(D(y)=0\)，故有同一个严格负的对数积分。这是整个开放横向远区的结论，非逐线极限。

## 二　验证

把 \(\tau=k(1+\omega\cdot d)\) 作纬度变量并记
\[
     g_y(\tau)=k^{-1}\int_0^{2\pi}
                e^{ik\omega(\tau,\varphi)\cdot y}h(\omega(\tau,\varphi))
                   \,d\varphi,\quad
     G_y(z)=1+\int_0^{2k}e^{i\tau z}g_y(\tau)\,d\tau .
\]
球面光滑函数取方位平均后对闭纬度区间光滑，端点由平面径向光滑偶函数给出。于是 \(g_y(0)=2\pi h(-d)/k\) 且
\[
               \int_0^{2k}|g_y|^2=(2\pi/k)b(y).
\]
实轴上交叉项用对称积分核 \(2\sin(T\tau)/\tau\) 取半端点，平方项用 Plancherel，合 (1) 得第一式。

分部两次，固定 y 后在闭上半平面一致有
\[
 G_y(z)=1+\frac{i g_y(0)-i e^{2ikz}g_y(2k)}{z}+O_y(|z|^{-2}).
\]
所以闭上半平面零点有限。除去有限 Blaschke 乘积
\(B(z)=\prod_{\Im z_j>0}(z-z_j)/(z-\bar z_j)\)，在开上半平面选 \(\log(G_y/B)\) 于无穷趋零的支。其展开中 \(i g_y(0)\) 换成 \(i(g_y(0)+2D(y))\)。沿上半圆闭合，振荡项的圆弧积分由 \(\int_0^\pi e^{-2kT\sin s}ds=O(1/T)\) 消失。实轴有限个零点从上方以小半圆挖去，误差为 \(O(\epsilon|\log\epsilon|)\)。取实部乘二，在实轴上 \(|B|=1\)，即得第二式。相减给第三式，左侧绝对可积。若等于零，实轴上 \(|G_y|=1\) 恒成立，则整函数恒等 \(G_y(z)\overline{G_y(\bar z)}=1\)，上半平面无零点，第二式与 (1) 矛盾。

最后，球面光滑角密度给实空间整波尾 \(O(|x|^{-1})\)，故在实轴上 \(\sup_t|G_y(t)-1|\to0\) 当 \(|y|\to\infty\)。每条固定 y 线用上半圆的无穷远展开和最大模原理，此界也管整个上半平面，足够远时无零。无需分部余项关于 y 一致。

## 三　实际约束及局限

沿给定轴 \(y+\mathbb R d\) 若两件都旋转不变，则 \(b(y)=\|h\|^2\)，第一式取其最大可能值。反之取等使移心后方位密度不依赖方位角，故移心后远幅也不依赖方位角，由[有限方位谱判据](../audit-20261212/round-four-cylindrical.md)两件绕该轴旋转。因有界体不可能同时绕两条不同平行轴有全旋转对称，此最大值至多在一个 y 达到。

这些式子也适用于每一个单件的真纯束及其时间反演行，未给两壁矛盾。它们约束整条伴随行的角强度和零点，不能丢掉正的 \(4\pi D(y)\) 项推全平面定号，也不能把 Q 的零点当作真实外域总场的零。
