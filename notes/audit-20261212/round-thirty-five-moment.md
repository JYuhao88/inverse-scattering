# 第三十五轮　任意局部挖入的正奇次矩与外场读数

[本轮报告](round-thirty-five.md) · [同号小图](round-thirty-five-inner.md) · [单相分布](round-thirty-five-phase.md) · [上一轮能量尺度](round-thirty-four-criterion.md)

## 1　问题与量词

\(D,C\) 为题设两个不同实体，在实实验 \(k_0>0,d_0\in S^2\) 下完整复远场相同。令
\(z=(k-k_0,\theta_1,\theta_2)\)，用光滑实角坐标，记
\[
 F(z)=4\pi(A_D-A_C)(z),\qquad J=DF(0).
\]
假定 \(J\) 在三个实参数上单射。这里的 \(J\) 是实验微分，下面带下标的 \(J_i\) 是实数矩。令 \(q_d(x;k)=\partial_\nu U_D(x;k,d)\)，法向指向旧实体的外侧。指定 \(p\in\partial D\) 是入射压力的简单复零点，指 \(q_{d_0}(p;k_0)=0\) 且其实部、虚部的壁内微分独立。允许 \(D'\subsetneq D\) 为任意满足原题光滑性及连通性、仅在 \(B_r(p)\) 内有改变的实体。无曲率、一致斜率、最小厚度、图形或同胚要求。没有处理同时加料和挖入。

固定包围球 \(B\)。在新流体 \(B\setminus\overline{D'}\) 上取零 Dirichlet 的 \(-\Delta\) Green 核，限制于新外域露出的旧壁
\(\Gamma=\partial D\setminus\overline{D'}\)，记为 \(S\)。以下积分默认用面积测度。令
\[
 P=S1,\quad X=|x-p|,\quad Y=|y-p|,\quad
 d\mu=S(x,y)dS_xdS_y,\qquad J_i=\int X^i P(x)dS_x .
\]
因新外域连通，从挖入部分可走到无穷远，必有非空相对开片 \(\Gamma\)。核非负、对称、半正定，所有 \(J_i>0\)。所得下界相对于真实改动的矩，不能换成仅依赖 \(r\) 的固定幂次。

## 2　跨符号的三次矩

[完整屏障证明 c46a29d30f90e513](../../experiments/danus/signed-runs/round35-barrier/c46a29d30f90e513.md) · [文字核验](../../experiments/danus/signed-runs/round35-barrier/receipt.json)

任意单位切向 \(e\)，写 \(t=e\cdot(x-p)\)。固定奇数 \(m\ge3\)，充分小的 \(r\) 对全部改动及 \(e\) 一致有
\[
 \int t^m S(t)\ge 10^{-3}\int |t|^{m+1}P .\tag{1}
\]
\(S\) 半正定本身不给两个不同次幂的正配对。要控制穿过 \(t=0\) 的核，先造一个恰在测试侧消失的上解。

取 \(R=9/4,\ a=(3-R)/4=3/16\)，在 \([-R,1]\) 上定义
\[
 b(t)=\tfrac14(1-t)\sqrt{(1-t)(t+R)}
\]
并在其余处置零。令 \(g\) 仅在 \(v>R\) 时有
\(g(-v)=\sqrt{(v+1)/(v-R)}[v-(3R-1)/4]\)。半平面出法向算子为 Fourier 乘子 \(|\partial|\)。对根号因子的 Hilbert 变换求导给
\[
 2|\partial|b(t)\ge a-t-g(t).
\]
直接验算可令 \(c=(1-R)/2,\rho=(1+R)/2\)，该根号因子变换为 \(t-c-\Re\sqrt{(t-c)^2-\rho^2}\)，根在无穷远取与 \(t-c\) 同号的支。乘 \(1-t\) 只多出一个求导后消失的常数。端点奇性可积。

用支于 \([-\delta,\delta]\) 的偶概率核磨光。在旧壁两侧调和延拓 \(\sigma^2 b_\delta(t/\sigma)\)，外球给零值。两侧出法导之和在 \(\Gamma\) 一致等于 \(2\sigma|\partial| b_\delta(t/\sigma)+o(\sigma)\)，\(0<\sigma\le r\)。这是在**旧壁**作尺度 \(\sigma\) 的吹起，除以 \(\sigma^2\) 后函数一致有界。壁图光滑趋于平面，中心横坐标比有界时到平移半空间解，无界时到零。边界估计给出法导收敛，极限唯一性由奇反射和 Liouville 定理给出。无需控制新壁。

在新实体上延拓函数非负。在 \(t>(1+\delta)\sigma\) 上其迹零。最大值原理给
\[
 S t\ge(a-\epsilon)\sigma P-S[\sigma g_\delta(t/\sigma)] .
\]
在另一侧换 \(t\) 的符号。以权 \(m(1+\delta)^m\sigma^{m-1}\) 积到 \(|t|/(1+\delta)\)。记 \(x_*=|t(x)|,\ y_*=|t(y)|\)。主项系数为
\(A=(a-\epsilon)m/((m+1)(1+\delta))\)，负项限于异号对，为
\[
 \int_{\rm opp} y_*^{m+1}B_\delta(x_*/y_*)d\mu,\qquad
 B_\delta(w)=m(1+\delta)^m\int_0^{w/(1+\delta)}u^m g_\delta(-1/u)\,du.
\]
零分母处按零计。积分核在 \(u=0\) 附近由 \(Cu^{m-1}\) 控制，离零由局部 \(L^1\) 收敛控制，故 \(B_\delta\to B_0\) 一致。

对 \(m=3\)，由 \(\sqrt{1+u}\le1+u/2\) 积分得 \(B_0(\infty)<0.151\)，在 \(w\le1/3\) 上又有 \(B_0(w)<0.075\)。取小 \(\epsilon,\delta\)，使 \(A>0.140,\ B_\delta(w)\le0.139+0.12w^2\)。对 \(\operatorname{sgn}(t)t^2\) 用半正定性，
\[
 \int_{\rm opp} x_*^2 y_*^2 d\mu
 \le \int_{\rm same} x_*^2 y_*^2 d\mu
 \le \int_{\rm same} x_*^4 d\mu .
\]
这样常数损失只算在异号对，二次损失可放在同号对，总损失至多 \(0.139\int x_*^4d\mu\)。对 \(m\ge5\)，用
\(B_0(\infty)\le(m/3)R^{3-m}0.151<0.051\) 即可。

## 3　一次矩和出射核的相对误差

[完整证明 8a1feff9995d27e7](../../experiments/danus/signed-runs/round35-kernel/8a1feff9995d27e7.md) · [文字核验](../../experiments/danus/signed-runs/round35-kernel/receipt.json)

记 \(L\) 为新实体外域的出射 \(-\Delta-k^2\) Green 核在 \(\Gamma\) 上的限制。由[第 34 轮单壁加载](round-thirty-four-wall.md)有精确公式
\[
 4\pi(A_{D'}-A_D)(\omega;k,d)=\int_\Gamma q_{-\omega}(x;k)(Lq_d)(x),\qquad
 \int_\Gamma |(L-S)(x,y)|\,dS_y\le CrP(x).\tag{2}
\]
第一式为复双线性配对。第二式在紧正频带一致。把体内 Laplace 核 \(S_y\) 在球外延零。它由 Newton 核控制，体 \(L^2\) 范数及外球法导一致有界。在较大固定球上，出射核与它的差由体源 \(k^2 S_y\) 和负的外球法导面源加载，前轮的一致变分逆给 \(H^1\) 界。外球附近对完整出射核用内估计，球内再用 Laplace 比较及 Newton 核的 \(L^2\) 界，得 \(|L_y(z)|\le C+1/(4\pi|z-y|)\)。

把差核的 Poisson 方程按 \(y\) 积绝对值上界，体源为 \(O(r)\)，外球值为 \(O(r^2)\)。只须估计体源一、外球值一、新壁零的解 \(w\)。先在旧壁两侧分别解同一问题、旧壁零，拼接后体源一且壁源有界。加上常数倍的 \(S1\) 体势后成为上解，在 \(\Gamma\) 上为 \(CP\)，从而 \(w|_\Gamma\le CP\)。这一步使余项能随任意小的实际开口一起缩小。

以 \(\xi\) 表示旧壁到切平面的正交投影坐标。对任意两个独立实切向线性形式 \(t_1,t_2\)，有
\[
 \sum_{\ell=1}^2\int t_\ell^m S(t_\ell)\ge c_m J_{m+1}
 \qquad (m=1,3,5,\ldots).\tag{3}
\]
高阶由 (1) 得到。一次时固定 \(x\ne p\)，令 \(s=X/4\)。对 \(Y<\epsilon X,\ \epsilon<1/4\) 的单位载荷，势在 \(B_s(x)\) 内新流体调和，局部球面上为 \(O(\epsilon^2 X)\)。用旧壁有符号距离 \(\tau\) 造上解
\[
 v(z)=\frac{|z-x|^2-5\tau^2}{s^2}+\frac{6|\tau|}{s}+\frac{12}{s}(S1)_{\rm vol}(z).
\]
前两项非负，在球面至少一，两侧 Laplace 至多 \(-4/s^2+O(1/s)\)。旧壁上的负源被最后一项抵消。中心比较给
\(\int_{Y<\epsilon X}S(x,y)dS_y\le C\epsilon^2P(x)\)。故 \(\iint XY\,d\mu\ge cJ_2\)。写 \(X=\sum a_\ell t_\ell\)，用 \(a_\ell=X t_\ell/(t_1^2+t_2^2)\) 在远离切向的角度截断。梯度至多 \(C/X\)，三维 Hardy 不等式使它成为零延拓梯度空间的有界乘子并保持实体上零值。实载荷 \(f\) 的对偶范数平方正是 \(\int f S f\)。三角不等式完成 (3)。

最后，核的自相互作用在 \(X,Y\le s\) 上至多 \(Cs^3\)。余下部分用对称性得
\(J_0\le Cs^3+2s^{-l}J_l\)。优化并用 Hölder，有
\[
 J_i\le C_l J_l^{(i+3)/(l+3)}\ (0\le i\le l),\quad
 J_{i+1}\le r J_i,\qquad J_0\le Cr^3 .\tag{4}
\]
权 \(X^aY^b\) 的绝对积分对 \(S\) 至多 \(J_{a+b}\)，对 \(L-S\) 至多 \(CrJ_{a+b}\)，由加权均值不等式和对称性得到。

## 4　有限观测与两组可能的阶次

[必要条件 6b402d927ba41022](../../experiments/danus/signed-runs/round35-grade/6b402d927ba41022.md) · [文字核验](../../experiments/danus/signed-runs/round35-grade/receipt.json)

在任意预先指定的非空开观测片中定义
\[
 H(\xi,k)(\omega)=q_{-\omega}(x(\xi);k),\quad
 H_\gamma(k)=\partial_\xi^\gamma H(0,k)/\gamma!,\qquad
 T_j=\operatorname{span}_{\mathbb C}\{H_\gamma(k_0):|\gamma|\le j\}.
\]
以下把 \(T_j\) 视为实空间，\(T_{-1}=0,\ V=\operatorname{im}_{\mathbb R}J\)。单壁不同点及不同阶的列[同时复线性无关](round-thirty-four-wall.md)。在观测片选有限个方向，使取值在 \(V+T_8\) 单射，只须依次消去核维数。

**定理。** 除非 \(\dim_{\mathbb R}(V\cap T_j)\) 恰好在
\[
                      (0,1,3)\qquad\text{或}\qquad(1,3,5)
\]
各增加一维，否则有 \(c,r_0>0\)，对所有 \(0<r<r_0,\ |z|<r_0\) 及全部上述挖入成立
\[
         \max_{\omega\ {\rm selected}} |4\pi(A_{D'}-A_C)(\omega;z)|\ge cJ_8.\tag{5}
\]
即使有例外也至多在该旧壁的一个点，因为两式都迫使 \(V\subset T_5\)，两点处的 \(T_5\) 交为零。常数及取样可依赖该点和原匹配。这里没有给扰动前的 \(F(0)\) 正下界。

若 (5) 不成立，可取 \(h=|z|\to0,r\to0\)，新残差为 \(o(J_8)\)。定义
\[
 a(Q)=\iint Q(\xi(x))L(x,y)q_d(y;k)\,dS_x dS_y,\qquad a_\gamma=a(\xi^\gamma).
\]
对 \(j\) 次齐次多项式有 \(a(Q)=O_Q(J_{j+1}+h J_j)\)。将 (2) 的接收列按壁点 Taylor 展开，新远场差乘 \(4\pi\) 等于
\[
 F(z)+\sum_{|\gamma|\le j}H_\gamma(k)a_\gamma+O(J_{j+2}+hJ_{j+1}).\tag{6}
\]
改变总量为 \(O(J_1+hJ_0)\)，旧实验单射给 \(h=O(J_1)\)。取 \(j=0\)，由零阶列非零得到 \(a_0=O(h+J_2)\)。故 \(j\ge1\) 时，将所有 \(H_\gamma\) 冻结在 \(k_0\) 并将 \(F\) 换成 \(Jz\) 只需 \(O(h^2+hJ_2)\) 的误差。

令 \(t_1,t_2\) 为旧入射压力的实、虚线性首项。对 \(\beta=1,3,5,7\)，由 (2)–(4) 得
\[
 \Re[a(t_1^\beta)-i a(t_2^\beta)]
 \ge c_\beta J_{\beta+1}-C(r J_{\beta+1}+J_{\beta+2}+h J_\beta).
\]
括号是 \(o(J_{\beta+1})\)。故每个指定奇次的系数向量至少有 \(cJ_{\beta+1}\) 的量级。

只要 \(h^2+hJ_2=o(J_{\beta+1})\)，就将 (6) 截到 \(\beta\) 阶并模去 \(V+T_{\beta-1}\)。若这一阶交维数没有增加，则该阶列到商空间的映射单射，有限维下界与残差矛盾。由 (4)，\(J_1^2=o(J_4)\)，所以阶数 1 和 3 必须有增量。若 0 阶也有增量，三维已经用尽。否则把零阶展开模去 \(T_0\)，此时 \(J\) 仍单射，吸收小项得 \(h=O(J_2)\)。由 \(J_2^2=o(J_6)\)，阶数 5 也必须有增量。结论成立。

## 5　把实际的两壁条件带回

* 若 \(\operatorname{int}K\setminus\overline C\) 有非空差异室，\(K\) 为无界公共外域的补集，则 (5) 对指定壁 \(D\) 的每个简单复零点成立。确实，由[另一侧无点源的频率测试](round-thirty-four-public.md)，仅由 \(D\) 上有限点源表示的任何参数导数，频率分量为零。若 \(V\subset T_5\)，连 \(F_k\) 都有这种表示，矛盾。这包括互不包含两体的任一侧。仍需实微分单射。
* 若 \(D\) 严格嵌套在 \(C\) 内，夹层完整重数二，[局部长度](round-thirty-three-length.md)保证实单射。[单相点源论证](round-thirty-five-phase.md)排除了 \(V\cap T_0\ne0\)，并且 \(V\cap T_1\) 中任何非零元都必须带频率方向。故只余 \(1,3,5\)。这时两个纯角导数对应的复点源实虚部须张成四维实空间。这里不要求稳定空间维数恰为一。
* [小图估计](round-thirty-five-inner.md)在自己的假设下没有例外点，也允许有限型孤立零点。两种结论的适用范围互有扩展，不能把小图的无例外结论直接移给任意开口。

## 6　剩余 \(1,3,5\) 必须满足二阶抵消

[二阶条件 f5d262cae83f390e](../../experiments/danus/signed-runs/round35-quadratic/f5d262cae83f390e.md) · [文字核验](../../experiments/danus/signed-runs/round35-quadratic/receipt.json) · [首稿因前提未独立列出被退回](../../experiments/danus/signed-runs/round35-quadratic/original/verification.json)

设 \(u\) 为 \(J^{-1}T_1\) 的实单位生成元。唯一写成
\[
 Ju=\sum_{|\gamma|\le1}H_\gamma(k_0)\lambda_\gamma,\qquad
 Z=\tfrac12 D^2F(0)[u,u]-u_k\sum_{|\gamma|\le1}\partial_k H_\gamma(k_0)\lambda_\gamma .
\]
把有限采样改为在 \(V+T_8+\mathbb R Z\) 单射。若新残差能为 \(o(J_8)\)，必有
\[
 Z\in T_7\setminus T_6,\qquad
 J_8\asymp J_2^2,\qquad z=b u+O(J_4),\qquad |b|\asymp J_2.
\]
特别地，若 \(Z=0\) 也能排除。不能漏掉接收列的频率微分。

事实上，把 (6) 截到二阶，误差 \(O(J_4)\)。模去 \(T_2\)，由核恰为 \(\mathbb R u\) 得参数展开。再用列独立性得
\(a_\gamma=-b\lambda_\gamma+O(J_4)\) 对零、一次成立，二次全为 \(O(J_4)\)。一次矩给 \(|b|\gtrsim J_2\)。再把 (6) 截到七阶。冻结所有二次及以上列，保留零、一次列的频率一阶项，并保留实验二阶项。由 \(J_2J_4+J_2^3=o(J_8)\)，得到
\[
 Jz+\sum_{|\gamma|\le7}H_\gamma(k_0)a_\gamma+b^2 Z=o(J_8).
\]
模 \(T_6\)，七次项上下均为 \(J_8\) 的量级，故 \(Z\notin T_6\) 且 \(b^2\asymp J_8\)。再模 \(T_7\) 得 \(Z\in T_7\)。这给出原几何和改动尺度的独立限制，但尚未推出真实双壁不能满足它们。

## 7　形式化边界

[ExcavationMoments.lean](../../InverseScattering/ExcavationMoments.lean) 核验三次矩中的半正定误差分配、一次矩吸收、双实相合并、无增量时商空间的核、三维的两种增量模式以及不同点处的排他性。屏障、Hardy 乘子、Green 核和渐近误差仍为书面论证。
