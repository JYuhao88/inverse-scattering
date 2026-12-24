# 第 1308 轮　任意内件的球迹放大迫使两个分离的 Robin 低模

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [853 辅助外球 Dirichlet 谱隙](trace-853.md) · [854 实际球定性结论](sign-854.md) · [1307 分段](order-1307.md) · [1307 球外式](outside-1307.md)

## 一　无需净距的单件结论

用给定球半径作长度单位，球心移到原点，去掉入射常相位。以 \(x=ka>0\) 记无量纲波数。任一合法内件 \(I\Subset B_1\)，任意实单位 d，取真实总场
\(U=e^{ix d\cdot X}+V\)，令 \(\Omega=B_1\setminus\bar I\)，球面面积测度归一为概率 \(\mu\)，设
\[
                     h=U|_{S^2},\qquad M=\int|h|\,d\mu .
\]
在 \(\Omega\) 上内壁取零迹，外球取实 Robin 条件 \(\partial_r u+\sigma u=0\)。记相应 Laplace 负算子的第二根为 \(\lambda_2^\sigma\)，计重。移过 \(x^2\) 后的型写成
\[
 B_\sigma(u)=\frac1{4\pi}\int_\Omega(|\nabla u|^2-x^2|u|^2)
                    +\sigma\int_{S^2}|u|^2\,d\mu .
\]

**定理。** 固定 x。存在 \(c>0\) 和 \(M_0(x)\)，对任意 I、d，当 \(M\ge M_0(x)\)，有一个相角 \(\theta\)，使同一真实实相 \(u=\Re(e^{-i\theta}U)\) 的正负两部分满足
\[
  B_\sigma(u_+)<0,\qquad B_\sigma(u_-)<0,\qquad
      \sigma=c\,\frac{\log M}{\log\log M},\qquad
      \int_{S^2}u_\pm\,d\mu\ge M/4 .                                \tag{1}
\]
这里 \(u_+=\max(u,0),\ u_-=\max(-u,0)\)。两者的型交叉项和质量交叉项都为零，故必有 **\(\lambda_2^\sigma<x^2\)**。c 可取绝对常数，门槛可在 x 的任意正紧带上一致选取。

因此对任何固定有限 \(\sigma_0\)，若
\[
                           \lambda_2^{\sigma_0}\ge x^2,             \tag{2}
\]
则 M 有与形状、入射方向和 \(I\) 到球面距离无关的上界。允许第一根共振、第二根取等。甚至只须不存在支集几乎处处不交的两个非负低能函数，且二者在球面上都非零。恢复原长时 Robin 系数为 \(\sigma_0/a\)，谱阈为 \(k^2\)。这里不要求第 853 轮球外另有一个固定厚度的无障碍领再到一张有 Dirichlet 谱隙的球。其允许多个严格低根的版本也未被本稿包含。不能在 (2) 中直接把有限 Robin 换成 Dirichlet。


## 二　出射性控制低阶和光滑余项

记 \(\Lambda\) 为球外出射解的增径 Dirichlet 到 Neumann 映射，\(q\) 为单位实心球在指定平面波下的真实总场法导。则
\[
        \partial_r U=q+\Lambda h,\qquad Q=\|q\|_\infty
\]
其中 Q 由转动不变性只依赖 x。用概率面积正交的球谐展开，\(h_l\) 表示整层分量。记 \(H_l\) 为第一类球 Hankel 函数。由 Wronskian 和实内壁的零净流，
\[
 \Lambda_l=xH_l'(x)/H_l(x),\qquad
 \sum_l b_l\|h_l\|_2^2
   =-\Im\int\bar h q\,d\mu\le QM,\qquad
 b_l=\Im\Lambda_l=1/(x|H_l(x)|^2)>0 .                               \tag{3}
\]
尤其均值模至多 \(\sqrt{QM/x}\)。这些式子也可由 \(H_0=-i e^{ix}/x,\ H_1=-(1+i/x)e^{ix}/x\) 和三项递推核对，\(x^2\Im(\bar H_l H_l')=1\) 由径向方程及无穷远归一得到。

设 N 在 l 层乘 l，是单位球内静态调和延拓的外法导。写
\[
               \Lambda=-1-N+R,\qquad |R_l|\le C_x/(1+l).            \tag{4}
\]
确实 \(R_0=ix,\ R_l=xH_{l-1}(x)/H_l(x)\)（\(l\ge1\)）。[1307 §二](order-1307.md) 正系数展开中定标 \(rH_l(xr)\) 的常数项模平方为 \(1/x^2\)，后续系数随 l 不减，故 \(|H_{l-1}|\le|H_l|\)。再用
\(H_l=(2l-1)H_{l-1}/x-H_{l-2}\) 得大 l 时 \(|R_l|\le x^2/(2l-1-x)\)。同一递推给
\[
             b_l^{-1/2}\le \exp\{l\log(l+1)+C_x(l+1)\}             \tag{5}
\]
因为逐步增长至多 \((2l-1)/x+1\)。Q 在正紧带上有界，例如平面波球谐列乘 (4) 后仍绝对一致收敛，由球面反复分部积分得之。

定义 \(\|g\|_s^2=\sum_l(1+l)^{2s}\|g_l\|_2^2\)，下标 s 在此句及下式指 Sobolev 阶。由球谐加法公式 \(\|h_l\|_{L^2}\le\sqrt{2l+1}\,M\)，于是
\[
          \|Rh\|_{-1/2}\le C_x\|h\|_{-3/2}\le C'_x M.              \tag{6}
\]
从此处起二范数下标 2 指普通 \(L^2(\mu)\)。证明没有给 h 的高阶导数加统一上界。


## 三　静态核对正部的下界

对实光滑 g，记 \(f=g_+\)，\(D(g)=\int f\,Ng\,d\mu\)。有
\[
 D(g)=\frac12\iint
  \frac{2(f(\omega)-f(\eta))(g(\omega)-g(\eta))}{|\omega-\eta|^3}
                             \,d\mu(\omega)d\mu(\eta)
       \ge \int f Nf\,d\mu .                                         \tag{7}
\]
这里 \(Nf\) 可按型理解。将球 Poisson 核
\((1-r^2)/|\omega-r\eta|^3\) 从恒等算子中扣去，除 \(1-r\) 后配对并对称化，令 \(r\uparrow1\) 得式。对称化后由 Lipschitz 性和 \(|\omega-r\eta|^2\ge r|\omega-\eta|^2\) 可支配。被积差的乘积逐点不小于 f 的差平方。

取整数 \(m\ge2\)，\(T_m(\cos\beta)=\cos(m\beta)\)，定义
\[
 K_m(t)=c_m\left(\frac{1-T_m(t)}{1-t}\right)^2,\qquad
            \int K_m(\omega\cdot\eta)\,d\mu(\eta)=1.
\]
它非负、次数 \(2m-2\)。以 \(\rho=|\omega-\eta|\) 记，有
\[
 K_m\le C\min(m^2,m^{-2}\rho^{-4}),\qquad
                 2\rho^{-3}\ge c_* m K_m\quad(c_*>0).               \tag{8}
\]
确实未归一化的核为 \([\sin(m\beta/2)/\sin(\beta/2)]^4\)，在 \(\beta\le1/m\) 上至少为 \(c m^4\)，其余处用 \(\min(m^4,16/\rho^4)\) 即可，所以 \(c_m\asymp m^{-2}\)。第二式按 \(m\rho\le1\) 与其反面区分。由 (7) 的非负性和 (8)，以同一符号记卷积算子，
\[
             D(g)\ge c_*m\big(\|f\|_2^2-\langle f,K_m g\rangle\big). \tag{9}
\]
特别注意右侧是 \(K_m g\)，保留了两种符号。

取 \(m=\lfloor\log M/(16\log\log M)\rfloor\)。卷积先截到 \(l\le 2m-2\) 结果不变，且是无穷范数收缩。由球谐加法公式及 (3)、(5)，
\[
 \|K_m h\|_\infty\le
 \sqrt{QM}\left(\sum_{l\le2m-2}(2l+1)b_l^{-1}\right)^{1/2}
 \le \sqrt{QM}\,(2m+1)\exp(2m\log(2m+1)+C_x(2m+1))=o(M).            \tag{10}
\]
估计对变动内件统一。

## 四　两份严格负方向

对 \(\theta\) 平均 \(\int|\Re(e^{-i\theta}h)|\,d\mu\) 得 \(2M/\pi\)。取至少为平均值的一个角，结合 (3) 的均值上界，该实相的正部和负部在 M 充分大时各有积分至少 \(M/4\)。取 \(v=u\) 或 \(-u\)，\(g=v|_{S^2}\)，\(f=g_+\)，则二者都有 \(\|f\|_2\ge M/4\)。由 (9)、(10)
\[
                  D(g)\ge(c_*m/2)\|f\|_2^2.
\]
在 \(\Omega\) 用 \(v_+\) 测试真实方程。由 (4)、(6)、(7)，有
\[
 \begin{split}
 B_\sigma(v_+)
 &\le(\sigma-1)\|f\|_2^2-D(g)
     +(Q+C'_x M)(\|f\|_2^2+D(g))^{1/2}\\
 &\le (\sigma-1/2)\|f\|_2^2-D(g)/2+C''_x M^2 .
 \end{split}
\]
边界余项先对整份 h 作用，再取实相，未把 R 与正部互换。因 \(M^2\le16\|f\|_2^2\)，取充分小的绝对 c 后，对 (1) 中的 \(\sigma\)，两式都严格负。这证明 (1) 与 (2) 的推论。


## 五　同一张球上的 Dirichlet 代价

设 \(\lambda_2^D\) 是内外都取 Dirichlet 的第二根。由 (1) 还有
\[
                  \lambda_2^D\le x^2+C_x\frac{\log\log M}{\log M}
                           \quad (M\ge M_0(x)).                     \tag{11}
\]
允许增大 \(M_0\)。这里两份低模还可分别留在上节正负相的区域内。

证明细节。对 (1) 中的两个符号分别在下列闭线性空间取 Robin 首根。要求内壁零迹，并在对应 \(u_\pm=0\) 的体积集上几乎处处为零。它含 \(u_\pm\)，且对取绝对值、正部封闭。紧嵌入给非负极小元 v，普通体积二范数归一，根 \(\lambda<x^2\)。在球内补零 I。对任意非负 \(H^1(B_1)\) 函数 \(\eta\)，有
\[
 \int_{B_1}\nabla v\cdot\nabla\eta
      +\sigma\int_{S^2}v\eta\,dS\le x^2\int_{B_1}v\eta .
\]
确实对有界 \(\eta\) 先用 \(\eta\min(1,v/\epsilon)\) 作允许测试，展开后多出非负梯度项。令 \(\epsilon\downarrow0\)，零集上梯度几乎处处零，得式。再截断移去有界性。

该弱次解满足 \(\|v\|_\infty\le C_x\)，常数只用完整单位球的 Sobolev 不等式。对 \(p\ge2\) 用 \(\eta=v\min(v,L)^{p-2}\) 测试，丢去非负球面项，以 \(w=v\min(v,L)^{p/2-1}\) 记，逐区链式法则给
\(\int|\nabla w|^2\le p^2x^2\int w^2\)。从 \(\|w\|_6^2\le C\int(|\nabla w|^2+w^2)\) 令 L 上升得
\(\|v\|_{3p}\le[C(1+p^2x^2)]^{1/p}\|v\|_p\)。按三倍迭代，因对数级数收敛得界。

取 \(b=C'_x(1-r^2+2/\sigma)\)，\(\sigma\ge1\)。有 \(-\Delta b=6C'_x\ge x^2v\)，在球面 \(\partial_r b+\sigma b=0\)。以上差用 \((v-b)_+\) 测试得 \(v\le b\)。故
\[
                    v_0=(v-2C'_x/\sigma)_+\in H^1_0(\Omega)
\]
并且 \(\|v_0\|_2\ge1-O_x(1/\sigma)\)，\(\|\nabla v_0\|_2^2\le x^2\)。两份 \(v_0\) 仍几乎处处不交，直接用极小极大得 (11)。这里无需正负开集有可控边界，也不依赖变域延拓常数。

## 六　固定对与最远点

设 \(I\) 与另一件同测，后者可横交或包住 I，记两件最大外半径为 L，按本稿单位计。则
\[
           L\le C_x(1+M).
\]
事实上球外 \(V|_{S^2}=h-P\)，对 \(|X|\ge2\) 由球外 Green 表示得 \(|X|\,|V(X)|\le C_x(1+M)\)。在表示中将 \(\Lambda\) 以双线性转置移到基本解在球面上的限制，(4) 给至多一阶增长，而乘 \(|X|\) 后的基本解及每个固定阶球面导数都一致有界，故所得核一致有界。若 \(L\ge2\)，在最远点沿向外射线落入 G，取极限得该处 \(U=0,\ |V|=1\)，即得所需结论。

特别地，若 \(\lambda_2^D\ge x^2+\delta,\ 0<\delta\le1\)，则
\[
            M+L\le\exp\left[C_x\,\delta^{-1}\log(2/\delta)\right]
\]
由 (11) 反解即得，增大常数包含小 M。若球面 Robin 第二根恰等 \(x^2\)，直接用 (2) 也有 M 和 L 的统一界。反向，L 极大时本件内两份互不交的真实正负部分均须通过 (1)，可把增长参数降为 \(c'\log L/\log\log L\)。

**仍缺。** 球面积分 M 的上界不直接控制贴球处的二范数。可先外推到半径 2 再用 [1307](outside-1307.md)。第二个 Dirichlet 根若恰好等于 \(x^2\)，(11) 单独没有矛盾。一般固定对还可能有许多低根，或两件尺度接近，未从本命题推出一般唯一性。
