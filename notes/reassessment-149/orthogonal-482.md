# 第 482 轮　整壁已有一份余弦型实零相时，排除所有频率的整 Neumann 波

[第 345 轮整除定理](division-345.md) · [第 338 轮同类 Dirichlet 排除](sheets-338.md) · [透射接入](switch-481.md)

## 1　新命题

按第一份实相的波数缩放。令 \(x=y+zd,\ d\in S^2,\ y\perp d\)，
\[
       R=\cos(z+\alpha)+H(x),\qquad
 H(x)=\int_{S^2} e^{i\omega\cdot x}h(\omega)\,dS_\omega .
\]
\(h\) 实解析，\(H\) 实值且非零。假设 \(R\) 在一个非空有界光滑体 \(D\) 的整壁上为零。那么任取 \(\ell>0\)，若
\[
 V(x)=\sum_{j=1}^J c_j e^{i\xi_j\cdot x}+K(x),\qquad
 |\xi_j|=\ell,\qquad K=\int_{S^2}e^{i\ell\omega\cdot x}g(\omega)\,dS_\omega
\]
在同壁满足 \(\partial_\nu V=0\)，则 \(V=0\)。这里 \(g\) 可为任意光滑复密度，原子有限且已合并重项。频率不必相同。不将此结论用于任意奇异连续测度、只在内域定义的 Neumann 模或单侧出射场。

**入口。** \(U=\nabla R\cdot\nabla V\) 为整函数，点乘双线性。壁上 \(\nabla R=\nu\partial_\nu R\)，故 \(U=0\)。直接用 345 的**整函数**版本，存在至多一个固定高度例外，在 \(R=0\) 的全部其他点上 \(U=0\)。不需要 \(\nabla R\cdot\nabla V\) 本身满足 Helmholtz 方程。

## 2　沿射线的精确零点与相位分离

定 \(t=\theta\cdot d>0,\ \theta\in S^2,\ \theta_T=\theta-td\)。写
\[
 z_0=\pi/2-\alpha,\quad z_m=z_0+m\pi,\quad s_m=z_m/t,\quad
 \epsilon_m=(-1)^m .
\]
对光滑角密度，沿射线有
\[
 H(r\theta)=r^{-1}\sum_{\sigma=\pm1} H_\sigma(\theta)e^{i\sigma r}
            +O(r^{-2}),\qquad
 \nabla H(r\theta)=r^{-1}\sum_\sigma i\sigma\theta H_\sigma(\theta)
                                      e^{i\sigma r}+O(r^{-2}).
\]
系数为 \(H_+=2\pi h(\theta)/i,\ H_-=-2\pi h(-\theta)/i\)。绕 \(\theta\) 取纬度平均，在轴向坐标 \([-1,1]\) 分部两次即得，端点平均光滑由切平面 Taylor 展开消去奇项。梯度将密度乘 \(i\omega\) 即可。\(K\) 同理，指数频率和梯度乘子改成 \(\sigma\ell\)，系数 \(K_\sigma=\sigma 2\pi g(\sigma\theta)/(i\ell)\)。

固定 \(\theta\) 时，由实隐根估计，在充分大 \(m\) 有
\[
 R(r_m\theta)=0,\qquad
 r_m=s_m+O(s_m^{-1}),\qquad
 \delta_m=t r_m-z_m=\epsilon_m H(s_m\theta)+O(s_m^{-2}).
\]
确实 \(R(s_m\theta)=O(s_m^{-1})\)，在邻近小区间射向导数接近 \(-t\epsilon_m\)，代回余弦及 \(H\) 给末式。这些点避开固定高度例外，故 \(U(r_m\theta)=0\)。

下文重复使用同一个分离规则。有限和 \(\sum c_j e^{i s_m\lambda_j}=o(1)\) 中把 \(\lambda_j\) 模 \(2t\mathbb Z\) 分组。每组连同固定初相的系数和为零，对相应指数作 Cesàro 平均即得。比较 \(\lambda=c+\theta\cdot u\) 时，仅当常数相同且向量差是 \(2d\) 的整数倍才会对开放方向同组。其余碰撞最多在可数个真平面截球上，下文在补集取方向，最后用连续性。因 \(H\) 实而非零、谱解析，两首系数同时非零的方向稠密且开。

## 3　原子只能留下同频轴向正弦

先看 \(U=0\) 的零阶，\(\partial_z V_{\rm at}(s_m\theta)=o(1)\)。按上节，原子只能按相同横向向量 \(\beta\) 分组。一组至多两个轴向频率，因同一球面强制它们是 \(\pm n\)。若有非零轴向频率，必须两者同组，故 \(n\) 为正整数。两导数项抵消恰说在 \(z=z_0\) 处轴向导数为零。横向单项按 \(n=0\) 计。因此
\[
             V_{\rm at}=\sum C_\beta e^{i\beta\cdot y}
                      \cos(n(z-z_0)),\qquad |\beta|^2+n^2=\ell^2.
\]
同一 \(\beta\) 不会有两个 \(n\)。在 \(z_m\) 的轴向因子为 \((-1)^{nm}\)。

再乘 \(s_m\) 看一阶。每项对 \(s_m U(r_m\theta)\) 的贡献为
\[
 C_\beta e^{is_m\theta\cdot\beta}(-1)^{nm}
       \sum_{\sigma=\pm1} (n^2-\sigma\theta\cdot\beta)
                         H_\sigma e^{i\sigma s_m}+o(1).               \tag{1}
\]
其中法向项来自 \(-\epsilon_m\) 乘 \(-n^2\delta_m\)，横向项来自 \(i\sigma\theta_T\cdot i\beta\)。其余含两份小量或相位偏移的误差均为 \(o(1)\)。连续谱贡献为
\[
           -\epsilon_m\sum_\sigma i\sigma\ell t K_\sigma
                                    e^{i\sigma\ell s_m}+o(1).          \tag{2}
\]
因 \((-1)^{nm}=e^{in(t s_m-z_0)}\)，(1) 的频率为 \(\sigma+\theta\cdot(\beta+nd)\)，(2) 的为 \(\sigma\ell+t\)。不同 (1) 项在一般方向不碰撞。(1) 与 (2) 碰撞要求 \(\ell=1,\ \beta=0,\ n\) 奇，故只余 \(n=1\)。其余系数中的 \(n^2-\sigma\theta\cdot\beta\) 不恒零，故所有非例外原子都消失。没有例外原子时 (2) 单独迫 \(g=0\)，用正半球上的两个符号及连续性覆盖整球。

## 4　同频退化不能停在首项

现在 \(\ell=1,\ V=b\sin(z+\alpha)+K\)。上两式恰给
\[
                    i\sigma t K_\sigma=b H_\sigma .
\]
因此两个球密度逐点相等，即 \(\partial_z K=bH\)，从而 \(\partial_z V=bR\) 在整空间精确成立。若 \(b=0\) 已结束。否则在上述零点还有
\[
                         \nabla_T H\cdot\nabla_T K=0
\]
（这里 \(T\) 是固定的 \(d^\perp\) 投影）。乘 \(s_m^2\) 后得到频率 \(2,0,-2\) 的有限和加 \(o(1)\)。一般方向上三项不同组，频率 \(2\) 的系数为
\[
                      -(1-t^2)H_+ K_+ .
\]
由上面的密度关系及 \(0<t<1,\ H_+\ne0\) 它非零，矛盾。证毕。

**适用边界。** 在有原题 P1 的任何单件上，任意频率的有限原子加光滑密度整波都不能给 Neumann 实现。不同于声软条件，这里不留第一份波自身的例外。核心依赖是 345 的全复整除，不能只从壁附近的局部商推出远处的正交性。
