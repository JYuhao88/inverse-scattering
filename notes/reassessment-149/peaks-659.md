# 第 659 轮　一次纯平面波迫使任意内件逐圈抵达非凸外壁的峰点

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [658 路径与选根](sign-658.md) · [旧多项式经线](../radial-layer-escape.md) · [旧振荡族](../oscillating-outer-trace.md) · [凸支撑](../measured-inner-pocket-penetration.md)

## 一　全频定理

固定球面上一个严格正的实多项式限制 \(f\)，无对称要求。固定 \(0<\epsilon<\min f\)。写
\[
 F=f+\epsilon,\qquad E=\{r\omega:0\le r\le F(\omega)\},\qquad
 R_m(\omega)=f(\omega)+\epsilon T_m(\omega_3).
\]
\(T_m(\cos s)=\cos(ms)\)，原题障碍物 \(D_m\) 的径向函数为 \(R_m\)。称
\(P_m=\{F(\omega)\omega:T_m(\omega_3)=1\}\)
为峰圈族，含取到一的极点。峰相对背景 \(f\) 而言，不要求 \(R_m\) 驻定。

存在 \(C,m_0\) 只依赖于 \(f,\epsilon\)，使对每个 \(m\ge m_0\) 及每个**单独固定**的 \(k>0,d\in S^2\) 有以下结论。

1. 若同测体 \(O\) 的闭包包含于 \(E\)，则
\[
                  \sup_{x\in P_m}\operatorname{dist}(x,\bar O)\le C/m^2 .       \tag{1}
\]
包括全部严格嵌套内件及外壁在谷中相交但不超出包络的比较件。没有对 \(O\) 的径向图、可见性、曲率、尺度下限或高频场界的要求。
2. 记 \(K_A\) 为这一次复远场的凸散射支撑，\(h\) 为支撑函数，则
\[
            h_E(n)-C/m^2\le h_{K_A}(n)\le h_{\bar D_m}(n)\le h_E(n)
                 \qquad(n\in S^2).                                           \tag{2}
\]
所以任意同测体，无论尺寸和位置，都满足 \(h_{\bar O}\ge h_E-C/m^2\)。

(1) 也适用于任意非空紧连通载体 \(K\subset E\) 代替 \(\bar O\)，只要出射散射场能从远区单值延拓至其补集。峰点到 \(K\) 距离为正时，径向向外的开射线避开 \(\bar D_m,K\)，邻近小片的外射线也避开 \(K\)。唯一延拓和真实声软迹给这份场在该片的完整复抵消。对于 (2)，若 \(n\cdot x>h_{K_A}(n)\) 且 \(n\cdot x>0\)，同样利用径向射线。使用[凸散射支撑的交与延拓性质](https://sites.math.washington.edu/~sylvest/papers/rangetest.pdf#page=6)。任意两凸载体的交叠外域连通，从每个外点可作同时不靠近两个分离平面的射线。逐对粘合即得最小载体外的场。若最小载体空，整空间出射场为零，与真实零迹矛盾。

## 二　从实峰点出发的复路径

取任意经线 \(u(t)=e\sin t+e_3\cos t\)，其中 \(e\) 是单位水平向量。令 \(s=2\pi j/m\)，\(u=u(s),v=u'(s)\)，\(x=F(u)u\)。用双线性点积。沿 \(t=s+i\tau,\ \tau\ge0\) 写
\[
 r=f(u(t))+\epsilon\cos mt=a+ib,\qquad X=r u(t)=A+iB,
\quad A=a u\cosh\tau-bv\sinh\tau,\quad B=bu\cosh\tau+av\sinh\tau .
\]
取任意固定充分小的 \(\tau_0>0\)。对 \(\tau\ge\tau_0\)，甚至允许实部任意，因背景次数固定且系数一致有界，
\[
 |r| e^{-\tau}\ge e^{-\tau}\big(\epsilon\sinh(m\tau)-C_f e^{(\deg f)\tau}\big)>\max F+1
\]
对充分大 \(m\) 一致成立。实特征圆 \((X-y)^2=0\) 上 \(|y|\) 的最小值恰为 \(|r|e^{-\tau}\)。这是 [旧经线式 (1)](../radial-layer-escape.md)，也可在平面内取 \(A\pm J B\) 两交点，\(J\) 为直角旋转。因而此段不遇 \(K\subset E\) 或 \(K_A\subset\operatorname{conv}E\)。

在高度 \(\tau_0\) 把实部移至 \(s+\beta/m\)，\(\pi/8<\beta<3\pi/8\)，再令虚部趋于无穷。此处固定 \(m>\max(1,\deg f)\)。有
\[
 r\sim (\epsilon/2)e^{m\tau-i\beta},\qquad X\cdot X=r^2,\qquad
 L=|A|+|B|\asymp e^{(m+1)\tau},\qquad L=o(|r|^2),\quad |r|^2=o(L^2).
\]
若 \(d\) 在经线平面投影非零，选 \(\beta\) 使 \(|d\cdot B|\asymp L\)。首项正比于
\(-\sin((1+1/m)\beta)d\cdot u+\cos((1+1/m)\beta)d\cdot v\)，故可选。对所有载体点有 \(|(X-y)^2|\asymp |r|^2\)。若 \(d\) 垂直于平面，\(d\cdot B=0\)，且 \(2(A-y)\cdot B=\Im(r^2)+O(L)\) 一致有严格负号，模远大于 \(L\)。两种情形分别用 [658](sign-658.md) 第二、三项。这里实曲线全纯参数化，反射路径来自同一零芽。因此有可达零迹时，必在 \(0\le\tau\le\tau_0\) 的原段遇到载体上的实特征圆点。全程不需预设固定割线。

## 三　短段的两种定位

此段有 \(|b|\le C\tau\)，
\[
 a=F(u)+\epsilon(\cosh(m\tau)-1)+O(\tau^2)>0,\qquad
 |y-au|\le |A-au|+|B|\le C(1+a)\tau
\]
对每一实特征点 \(y\) 成立。若 \(|y|\le\max F\)，取 \(\tau_0\) 小便有 \(a\) 一致有界，且 \(|y-au|\le C\tau\)，\(|y|\) 一致正。

对于 (1)，取 \(x\notin K\)，第二节迫使某个 \(y\in K\subset E\) 出现。于是
\[
 a\le |y|+C\tau\le F(y/|y|)+C\tau\le F(u)+C'\tau .
\]
由 \(\cosh t-1\ge t^2/2\) 得 \(\tau\le C''/m^2\)，又 \(a\ge F(u)-C\tau^2\)，所以 \(|x-y|\le C'''/m^2\)。若 \(x\in K\) 则无需论证。

对于 (2)，在给定 \(n\) 下取 \(F(\omega)n\cdot\omega\) 的最大点，沿过该点的经线把实角移到最近的 \(2\pi j/m\)。允许越极点。因一阶导数为零、二阶导数一致有界，
\[
 n\cdot x\ge h_E(n)-C/m^2,\qquad q=n\cdot u\ge c>0
\]
由 \(\min F>0\) 可统一选 \(c\)。若 \(n\cdot x>h_{K_A}(n)\)，上述碰撞点 \(y\in K_A\) 满足
\[
 h_{K_A}(n)\ge n\cdot y\ge a q-C\tau
               \ge n\cdot x+c\epsilon m^2\tau^2/2-C'\tau
               \ge n\cdot x-C''/m^2 .
\]
另一情形已有所需不等式。这也说明 (2) 不能直接推回 (1)，一般凹处没有这样的支撑法向。

## 四　逐点内球排除

若 \(\bar O\subset\bar D_m\)，在每个 \(x\in P_m\) 选 \(\bar O\) 上的最近点 \(z\)，必在 \(\partial O\)，因 \(x\) 不在 \(O\) 内。此点任一内切球半径 \(R\le C/m^2\)。确实令 \(\delta=m^{-2},t=\min(R,t_0)\)，按切点缩球。半径 \(t\) 球上每点 \(y\) 到 \(x\) 距离至多 \(C\delta+2t\)，所以以 \(\theta\) 记极角有
\[
 \epsilon(1-\cos(m\theta))\le F(y/|y|)-|y|\le C'(\delta+t).
\]
故极角落在间距 \(2\pi/m\)、半宽 \(C''\sqrt{\delta+t}/m\) 的格点区间内。取 \(t_0\) 充分小使区间分离。球连通，极角只落入一个区间。另一方面沿球心所在经线在球心半径上往远离最近极点的方向转 \(ct\)，弦长小于 \(t\)，包括球心在轴上的情形。故 \(ct\le 2C''\sqrt{\delta+t}/m\)，即 \(t=O(\delta)\)，大 \(m\) 时必为 \(R\)。此结论在峰圈处逐点成立，不能用别处的一个大内球排除。

## 五　增量与限制

[第 23 轮](../audit-20261212/round-twenty-three-carrier.md) 已有在光滑开集中构造解析壁使支撑接近凸包的定性结果。[旧振荡族](../oscillating-outer-trace.md) 用衰减振幅处理有界频带和特定内件，并允许扰动。本轮的固定振幅随 \(m\) 增加会使斜率变大。这里得到明确多项式壁、所有单束统一的二阶距离及凹处实际内件位置。给定一对时，只要有一个峰点不满足 (1) 就排除最后一个方向。允许比较体在所有峰圈附近都有薄结构，尚不能由此推出同域。
