# 第 1326 轮　右焦点换页后伴随核的连续选角

[1119 伴随核](adjoint-1119.md) · [1325 右焦点](right-1325.md) · [1325 大反支](parallel-1325.md)

本稿仅验证一张大反支上的指数比较、伴随核角带和选角连接。两张图可分别使用此引理。图上场的延拓、不同图之间的积分恒等式和场绕行后的支另须证明。

## 一　引理

给定 \(L>1,\ -\pi/2<\phi<\pi/2\)。记
\[
 \lambda=Le^{2i\phi},\quad C=Le^{i\phi}+e^{-i\phi},\quad
 q=Le^{i\phi}-e^{-i\phi},\quad
 z=Re^{i\beta},\quad Q(z)=z e^{-i\phi}-Le^{i\phi}/z .
\]
取 \(R\ge L\)，\(\beta\in\mathbb R\) 为从正实轴起的提升角。以下 \(\arg(1+\zeta)\) 在 \(|\zeta|<1\) 上均取零点为零的支。写
\[
 \eta=\arg C\in(-\pi/2,\pi/2),\qquad
 \tau_R(\beta)=\arg(1-R^{-2}e^{-2i\beta}).
\]
于是 \(z-1/z\) 的提升角为 \(\beta+\tau_R(\beta)\)。称实角 \(\theta\) 可用，若
\[
 \begin{split}
 \Re(e^{i\theta}Q(z))&>
         \max\{\Re(e^{i\theta}q),\,2\sqrt L\,|\sin\theta|\},\\
 |\chi|&<3\pi/2,\qquad
 \chi=\beta+\tau_R(\beta)+\eta+\theta .
 \end{split}                                                         \tag{1}
\]
第二式用所写的实数，不按 \(2\pi\) 化简。

**结论。** 除 \(z=\lambda\) 外，以下角度处处可用并随提升连续：
\[
 \boxed{\quad
 \delta=\beta-\phi,\qquad
 \theta_*=-\delta+\omega(\delta),\qquad
 \omega(\delta)=\arg(1+L^{-1}e^{2i\delta}) .
 \quad}                                                              \tag{2}
\]
在 \(z=\lambda\) 有 \(Q=q\)，无可用角。对任一 \(R_0>L\)，可从 \((z,\theta)=(R_0,0)\) 经全程满足 (1) 的路径达到任一允许目标的 (2)。在指定提升 \(\beta=2\phi,\ R>L\)，又可固定 z 由 (2) 回到 \(\theta=0\)。

## 二　指数比较

令
\[
 N=Le^{-i\delta}+e^{i\delta}
       =(L+1)\cos\delta-i(L-1)\sin\delta .
\]
则 \(e^{i\theta_*}=N/|N|\)。由于
\[
 Q=(R-L/R)\cos\delta+i(R+L/R)\sin\delta,\qquad
 q=(L-1)\cos\phi+i(L+1)\sin\phi ,
\]
直接计算得
\[
 \begin{split}
 |N|\Re(e^{i\theta_*}Q)
 &=L^2-1+(R-L)\big[(L+1)(1+1/R)\cos^2\delta\\
 &\hspace{42mm}+(L-1)(1-1/R)\sin^2\delta\big],\\
 |N|\Re(e^{i\theta_*}q)&=(L^2-1)\cos(\beta-2\phi),\\
 |N|\,2\sqrt L|\sin\theta_*|&=2\sqrt L(L-1)|\sin\delta|.
 \end{split}                                                         \tag{3}
\]
第一行方括号严格正。第一式减第二式仅在 \(R=L,\ \beta=2\phi\bmod 2\pi\) 可为零。第一式减第三式至少为 \((L-1)(\sqrt L-1)^2>0\)。这就给出 (1) 的第一项。

## 三　伴随核的提升角

以 (2) 代入，
\[
                   \chi=\phi+\eta+\tau_R(\beta)+\omega(\delta).       \tag{4}
\]
先设 \(0\le\phi<\pi/2\)，则 \(\tan\eta=\frac{L-1}{L+1}\tan\phi\)，故 \(0\le\eta\le\phi\)。后两角各在 \((-\pi/2,\pi/2)\)，所以 \(\chi>-\pi\)。为得上界，只需验证 \(\tau_R+\omega<\pi/2\)。其中一项非正时已成立。

若二者都正，则 \(\sin 2\delta>0,\ \sin 2\beta>0\)。取 \(\delta_0=\delta\bmod\pi\) 在 \((0,\pi/2)\)，于是 \(\beta_0=\phi+\delta_0\) 在 \((0,\pi)\) 且 \(\sin 2\beta_0>0\)，必在 \((0,\pi/2)\)。沿 \(0\le t\le1\)，两角
\(\arg(1+t e^{2i\delta_0})\) 与 \(\arg(1-t e^{-2i\beta_0})\)
均严格递增，由求导可见。在 \(t=1\) 时分别为 \(\delta_0,\ \pi/2-\beta_0\)。因而
\[
                  \omega+\tau_R<\delta_0+\pi/2-\beta_0
                                    =\pi/2-\phi .
\]
故 \(\chi<\phi+\eta+\pi/2<3\pi/2\)。负 \(\phi\) 时同时反转 \(\phi,\beta\) 的符号即得。这个估计对任意实提升 \(\beta\) 成立。增加 \(2\pi\) 时 \(\theta_*\) 减少 \(2\pi\)，(4) 不变。

## 四　连接和回到零角

在 \(R>L\) 及 \(\beta=0\) 或 \(\beta=2\phi\) 时，
\[
 \Re Q=(R-L/R)\cos\phi>(L-1)\cos\phi=\Re q>0 .
\]
\(\theta=0\) 也满足角带条件。确实 \(\beta=0\) 时 \(\chi=\eta\)。在 \(\beta=2\phi\in(-\pi,\pi)\) 时，
\[
           z-1/z=(R-1/R)\cos\beta+i(R+1/R)\sin\beta
\]
的所选提升角在 \((-\pi,\pi)\)，所以加上 \(\eta\) 仍在所需角带内。由 (2)，两处 \(\theta_*\) 分别等于 \(\eta,-\eta\)。

在这两处各自固定 z，以实角直段连接 0 和 \(\theta_*\)。角带条件是线性区间条件。指数条件等价于对
\[
        H=Q-q,\qquad Q+2i\sqrt L,\qquad Q-2i\sqrt L
\]
分别满足 \(\Re(e^{i\theta}H)>0\)。因两端角距小于 \(\pi\)，短弧中任一单位向量都是两端单位向量的非负线性组合，三个不等式均保留。

因此先在 \(R_0>L,\ \beta=0\) 接入选角，再在外圈 \(R_0\) 上将 \(\beta\) 连续转到目标提升角，最后径向移到目标 R，后两段用 (2)。只要目标不是 \(\lambda\)，全程有效。在 \(\beta=2\phi,\ R>L\) 可用上段回到零角。这里指定的是 \(2\phi\) 本身。在 \(R=L,\ \beta=0\) 即使 \(z\ne\lambda\)，零角也使第一项与 \(\Re q\) 相等，所以起点应取在严格外圈。

## 五　代回精确核

取 \(\alpha=k/2>0\)。沿
\[
   y=t e^{i\theta},\qquad u=E+e^{i\phi}a(y),\qquad
   w=\bar E+e^{-i\phi}y,\qquad a(y)=Ly+O(1)
\]
的大端，假定渐近在所用闭角带内一致。则
\[
 \alpha(u/z-zw)=-\alpha Q(z)y+O(1),\qquad
 \alpha(u-w)=\alpha qy+O(1),\qquad
 u+w=Cy\,(1+O(1/t)).
\]
对 [1119 §二](adjoint-1119.md) 的 \(A_0\)，令
\[
 v=\alpha(1/z-z)(u+w),\qquad
 T=e^{\alpha(u/z-zw)}A_0(v).
\]
从正实 \(z> L,\theta=0\) 取 \(\arg v=\pi+\eta+O(1/t)\) 的提升。沿上面任一固定紧路径继续，有
\(\arg v=\pi+\chi+O(1/t)\)。由 (1) 的严格余量，取 t 充分大后始终在 \((-\pi/2,5\pi/2)\) 的同一闭内角带。故可用 1119 的 \(A_0=O(1),\ A_0'=O(1/|v|)\) 估计。由 \(A_0''+A_0'+A_0/(4v^2)=0\) 直接代入得 \(T_{uw}+(\alpha^2+1/[4(u+w)^2])T=0\)。在每段紧路上 (1) 的两条指数差也有统一正下界，故局部可固定射线角而让 z 作小的复扰动。此结论只指定伴随核的支，不把未知场在不同路径上的值等同。
