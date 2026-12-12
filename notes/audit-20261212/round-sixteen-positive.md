# 第十六轮　把径向交数化成正的全纯交数

[本轮报告](round-sixteen.md) · [固定支撑点、符号和增长估计](round-sixteen-wind.md) · [有端点时的计数](round-sixteen-count.md)

采用固定支撑点稿第 1 节的原题量词、主支和约化共同零面 \(D\)。这一节先取 \(p\) 为支撑唯一的真壁点，\(n\) 其单位外法向，\(\mu=d\cdot n\ne0,\ \partial_nU(p)\ne0\)。假设没有 \(p+r(n+it)\in\overline D\)，其中 \(t\) 为实单位切向，\(0\ne r\in\mathbb C,\ \Re r\ge0\)。允许虚轴中心根。考虑
\[
 Z=p+R e^{i\theta}(n+i\lambda t),\qquad
 |\theta|\le\pi/2-\eta,\quad 0\le\lambda\le1 .
\]
最后一边由无端点条件向内截断。\(E\) 表示大 \(R\) 时以 \((\theta,\lambda)\) 定向的平面度，见[径向度定义](../../experiments/danus/signed-runs/round16-wind/9cc23b894741a1c5.md)。

**结论。** \(E\ge0\)。若 \(E=0\)，则存在统一大半径阈值，超过后所有 \(t\)、全部闭角区间、全部 \(\lambda\) 都无 \(\overline D\) 点。这一步由复交数得到，通常的度为零并不足以排除成对抵消的根。

## 1　安全区中的两条特征坐标

取
\[
 Z=p+z(n+i t)+w(n-i t),\qquad z=\rho e^{i\theta}.
\]
原截面为
\[
 z=\tfrac{1+\lambda}2 R e^{i\theta},\qquad w=bz,\qquad
 b=\frac{1-\lambda}{1+\lambda}.
\]
本页 \(b\) 表示两个特征坐标的比值，固定支撑点稿中用于远区估计的 \(1-\lambda^2\) 等于 \(4b/(1+b)^2\)。圆盘最低支撑高度为
\(\Re(z+w)-|\Re(z-w)|=2\min(\Re z,\Re w)\)。两实部正时严格安全，且距离根取主支。

令 \(\theta_0=-\arctan((d\cdot t)/\mu)\in(-\pi/2,\pi/2)\)。原截面若有任意大根，只能有 \(\theta-\theta_0\to0,\ b\to0\)，对 \(t\) 一致。取小 \(h>0\)，使每个 \(\theta_0\) 周围 \(4h\) 都在右半平面角区间内。以下只需考察
\[
 |\theta-\theta_0|\le h,\qquad
 w=bz e^{i\psi},\qquad 0\le b\le b_0,\quad |\psi|\le2h.
\]
两种边界在大 \(\rho\) 时无根。对源点 \(y\in I\)，距离根满足 \(u(y)^2=4zw+O(\rho+1)\)。

* 在两条角边，\(|d\cdot\Im Z|\ge \rho(|\mu|\sin h-b_0)\)。令 \(b_0\) 充分小，使括号大于 \(2\sqrt{b_0}\)。因 \(|u|\le2\rho\sqrt{b_0}+O(\sqrt\rho)\)，两提升中的较大入射项压过散射修正。平坦体源保证去除指数因子后积分一致有界。
* 在 \(b=b_0\)，\(u(y)\) 相对同一支 \(\sqrt{4zw}\) 的误差为 \(O(1)\)。统一符号用到了内体连通。两散射项的模积为 \(O(\rho^{-2})\)，共同零点却要求模积等于 1。

## 2　把正实比值变成二次全纯曲线

取足够大的 \(R_0\)，从原物理半径 \(2R_0\) 的面开始。用切除性只保留上述小扇区。先令 \(\psi=0\)，将 \(\rho=2R_0/(1+b)\) 滑到 \(R_0\)。\(b=0\) 边由无端点假设排除，另外三边由第 1 节排除。在这次紧同伦和固定 \(\rho=R_0\) 的全部允许相位上，\(b=0\) 附近均有统一无根带。以下均在安全区内做同伦。

任选 \(|\varphi-\theta_0|\le h\) 及充分小的 \(\varepsilon>0\)。把小边切在 \(b=\varepsilon R_0\)。先固定 \(\rho=R_0\) 将 \(\psi\) 从零变到 \(\theta-\varphi\)。再固定这个相位，令 \(\rho\) 线性滑到 \(b/\varepsilon\)。小边始终固定，其他三边仍无根。终面恰为
\[
 \boxed{\quad w=\varepsilon e^{-i\varphi}z^2,\qquad
 R_0<|z|<b_0/\varepsilon,\qquad|\arg z-\theta_0|<h.\quad}
\]

\(\lambda\mapsto b\) 递减，故 \((\theta,\lambda)\) 与 \((b,\theta)\) 同向，后者正是 \(z=(b/\varepsilon)e^{i\theta}\) 的正复定向。约化局部方程在这条全纯曲线上每个孤立根的度均为正。若包含整段，则解析延拓会碰到无根边界。故恰有 \(E\) 个交点，按重数计。整个同伦使用连续标架，终面的正号只在各点取局部全纯方程，无需全局全纯标架。

## 3　为什么零度在这里足够

若原截面有任意大半径根，取该根本身的 \(\varphi=\theta,\ \varepsilon=b/\rho\)。这些参数满足上面全部约束，该根落在终面内部，必有 \(E>0\)。这同时给出 \(E=0\) 时的实际排除和 \(E>0\) 时的根迹估计入口。后者见[固定支撑点稿第 4 至 5 节](round-sixteen-wind.md)。

[Danus 事实 3d427d155955101d](../../experiments/danus/signed-runs/round16-positive/3d427d155955101d.md) · [复核 c281fc9af41db0ac](../../experiments/danus/signed-runs/round16-positive/receipt.json)。此处的全纯交数和同伦是纸面证明。
