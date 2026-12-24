# 第 1421 轮　负次阶占优时两条特征支的差及必需相消

[基本方程](ray-1421.md) · [正次阶占优](laurent-1421.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　问题和结论

采用[基本稿](ray-1421.md)的几何与波数 \(k>0\)。本稿只考察以下一族，未要求不相干的任意系数也沿同一实线延拓。
\[
 F(w)=R+\sum_{\substack{-M\le j\le N\\j\ne0}} a_j w^j,\qquad
 M>N\ge1,\qquad a_j\ge0,\quad a_N a_{-M}>0,\quad R>0 .
\]
假设图在 \(1\le |w|\le e^\ell\) 的邻域单叶，内外圆像按顺序嵌套，闭环带像实部正，\(f(s)=F(e^s)\) 满足 \(f'(0)>0\)。例如 \(F(w)=R+w+c w^{-M}\)，\(0<c<1/M,\ R>e^\ell+c\)，满足所有条件（负次差商模不超过 \(Mc\)，用沿 c 缩至零的同伦固定嵌套方向）。

令 \(u=\rho+iz,\ v=\rho-iz\)。假设有同测入射，其实方向有限复谱在北极有净原子。作方位平均、除以该原子，再取**复共轭的实际总场**，乘 \(\sqrt{\rho}\)，记为 Y。于是其整入射部分的主项为 \(\sqrt{\rho}\,e^{k(v-u)/2}\)，散射部分为入射辐射型。这一步只取实空间上的共轭，随后延拓所得的全纯芽。

固定 \(u_0=f(\ell)\)，写
\[
 g(s)=f(2\ell-s),\qquad
 p=\frac{M+N}{2},\qquad \beta=\frac pN>1,\qquad
                  \gamma=\frac pM<1 .
\]
当 \(v>u_0\) 时，\(g(h)=v\) 有两实解 \(h_-<\ell<h_+\)，因为 f 严格凸、两端趋无穷且在 \([0,\infty)\) 严增。\(h_-\to-\infty,\ h_+\to+\infty\)。物理特征延拓对应 \(h_-\)。沿虚角方向越过内壁再返回同一投影值所用的是 \(h_+\)。

以下给三条结论。记 D 为外壁一半的对数径向压力沿虚角的解析延拓，\(\mathcal R\) 为第三节定义的 Riemann 核。

1. 两支的差恰为
\[
 \mathcal J(v)=
 \int_{h_-}^{h_+}D(s)\mathcal R(u_0,v;f(s),g(s))\,ds,\qquad
 \frac{\mathcal J(v)}{\sqrt{(u_0+v)/2}\,e^{k(v-u_0)/2}}\longrightarrow 1 .
                                                                    \tag{1}
\]
回返支自身的 \(\log^+\) 为 \(O(v^\gamma)=o(v)\)。即使 \(v\) 终点已回到源盘外，仍不能把这份低增长界用在物理支。
2. 这个跳跃的**绝对值积分**满足
\[
 0<\limsup_{v\to+\infty} v^{-\beta}
     \log^+\!\left(\int_{h_-}^{h_+}
        |D(s)\mathcal R(u_0,v;f(s),g(s))|\,ds\right)<\infty .        \tag{2}
\]
正下界对每个非零且满足第二节角带增长的 D 都成立，不需要预设同测。故用绝对值控制换支项必然损失原子尺度。对假设真根，沿一列 v 需要相对 \(e^{-c v^\beta}\) 或更强的相消。
3. 双壁零迹要求 D 的每个非恒零实投影在正负两端每个长度 \(2\ell\) 的区间都变号。第六节给出只有局部零壁及低阶压力增长的检验模型，说明为什么单独使用这两项无法比较两支。

这些结论给出严格的换支公式及其障碍，没有排除实际压力发生上述相消，也没有构造同测根。

## 二　两端的虚角压力

按[基本稿第二节](ray-1421.md)，在 \(0\le x\le\ell\) 写
\[
    W(x,\phi,\tau)
       =Y(f(x+\tau+i\phi), f(x-\tau-i\phi)),\qquad
    V(u,v)=k^2/4+1/[4(u+v)^2] .
\]
右边只在 \(\tau=0\) 附近先作物理芽解释。解
\[
 W_{\tau\tau}=W_{xx}
      +4V(f(x+\tau+i\phi),f(x-\tau-i\phi))
               f'(x+\tau+i\phi)f'(x-\tau-i\phi)\,W
\]
配两壁零值、真实初位移及初速度 \(-i W_\phi\)。同一能量和全纯性证明在正负两端都适用。写
\[
           D(s)=\tfrac12 W_x(\ell,\Im s,\Re s-\ell).
\]
则 D 在 \(|\Im s|<\pi/M\) 全纯。在任一闭子带 \(|\Im s|\le\theta_0<\pi/M\)，
\[
                 \log^+ |D(s)|\le C_{\theta_0}
                                  (1+e^{p|\Re s|}) .               \tag{3}
\]
确实两参数和为
\[
        2R+2\sum_{j\ne0} a_j e^{j x}\cosh(j(\tau+i\phi)).
\]
当 \(\phi\tau\ne0\) 时每个非零项的虚部同号，因 \(\sinh(j\tau)\sin(j\phi)\) 的符号是 \(\operatorname{sgn}(\tau\phi)\)。其余情形由正实轴或真实环带实部正给出分离。无穷端由阶 M 严格主导，故闭子带上一致离零。势系数模至多 \(C e^{(M+N)|\tau|}\)。能量加上 \(e^{2p|\tau|}|W|^2\) 项得 \(E'\le C e^{p|\tau|}E\)（沿各自从零出发的时间方向），再用奇反射波公式取端点导数即得 (3)。\(D\not\equiv0\)，否则外壁实际 Cauchy 数据全零，内件外域总场恒零，与整入射有指定净原子矛盾。

## 三　两支及核的精确公式

对任意正实 \(u,v,a,b\)，定义
\[
 \mathcal R(u,v;a,b)=1-
           \int_a^u\int_b^v V(y,z)\mathcal R(y,z;a,b)\,dz\,dy .
                                                                    \tag{4}
\]
于是 \(\mathcal R_{uv}=-V\mathcal R\)，两条起始特征线上值为一。按有向积分迭代，分别排序给出两份阶乘分母，实正紧矩形可稍复化，所以解在四个参数上局部全纯。下文所有实积分都在 \(f\) 的正实最小值以上，故有固定上界 \(V\le C_0\)，从而
\[
   |\mathcal R|\le\exp(2\sqrt{C_0|(u-a)(v-b)|}).
\]
当 \((u-a)(v-b)\le0\) 时，各迭代项非负，由 \(V\ge k^2/4\) 有
\[
   \mathcal R\ \ge\ I_0(k\sqrt{|(u-a)(v-b)|})
       \ \ge\ c_0\exp((k/2)\sqrt{|(u-a)(v-b)|}).                   \tag{5}
\]
末式由 \(I_0\) 的实角平均在余弦至少 \(1/2\) 的弧上积分得到。

对所有实 q、h 令
\[
 \mathscr H(q,h)=\int_h^q D(s)\,
        \mathcal R(f(q),g(h);f(s),g(s))\,ds .                       \tag{6}
\]
这是从 \((\ell,\ell)\) 继续的外壁 Cauchy 解。直接微分，端点核为一，且在 \(v=b\) 有 \(\mathcal R_u(u,b;a,b)=0\)，故
\[
 \mathscr H_{qh}=-V(f(q),g(h)) f'(q) g'(h)\mathscr H,\quad
             \mathscr H(q,q)=0,\quad \mathscr H_q(q,q)=D(q).
\]
取 \(q=x+\tau+i\phi,\ h=2\ell-x+\tau+i\phi\) 时 \(\mathscr H_q-\mathscr H_h=W_x\) 于外壁。因而 (6) 在近外壁与实际总场芽一致。沿实参数的任意有限段都没有在 \(f'\) 或 \(g'\) 为零处作除法。沿 \(\phi=0\) 的整个实夹层 \(0\le x\le\ell\)，两式也一致。确实在外端有同一实时间 Cauchy 数据，可把 x 作时间、\(\tau\) 作空间，用一维波动方程在有限特征三角形上的唯一性接回。

## 四　哪一支由实际 Green 公式给出

固定 \(q=\ell\)。从 \(h=\ell\) 向下至 \(h_-(v)\) 时，\(g(h)\) 从 \(u_0\) 严格增加至 v，始终不碰共轭内盘。每个真实内壁源点的子午投影为 \(a=\rho_a+iz_a\)，\(\rho_a\le f(0)<f(\ell)\)。方位角差为 \(\eta\) 时，
\[
 \Re\!\left((u_0-a)(v-\bar a)
             +2\rho_a(u_0+v)\sin^2(\eta/2)\right)
     =(u_0-\rho_a)(v-\rho_a)+z_a^2+
                       2\rho_a(u_0+v)\sin^2(\eta/2)>0 .
\]
从实切片起，各核的距离取实部正的根即可。因源紧，散射项在此线上至多 \(C e^{C\sqrt v}\)，乘 \(\sqrt\rho\) 只添代数因子。共轭入射在实正 \(u_0,v\) 上除以主指数后，剩余纬度 t 的模至多 \(e^{-k(1-t)(v-u_0)/2}\)，因为柱径实正且 \(|J_0|\le1\)。用控制收敛，得
\[
      \frac{\mathscr H(\ell,h_-(v))}
           {\sqrt{(u_0+v)/2}\,e^{k(v-u_0)/2}}\longrightarrow1 .      \tag{7}
\]

反过来，\(h\) 从 \(\ell\) 增大到 \(h_+\) 时，投影 \(g(h)\) 起先下降，经过 \(g(2\ell)=f(0)\) 入内盘，过最小值后再返回。这里不把真实源层直接延到整条路，而用 (6)。有
\[
 h_-=-N^{-1}\log v+O(1),\quad h_+=M^{-1}\log v+O(1).
\]
在 \([\ell,h_+]\) 上 \(f(s)=O(v^{N/M})\)，\(g(s)\le v\)，(3) 与 (4) 给
\[
                   \log^+|\mathscr H(\ell,h_+)|=O(v^\gamma).
\]
相减立即得 (1)。在 \([h_-,h_+]\) 上改用 \(f(s)=O(v^{M/N})\)，\(g(s)\le v\)，并用 (3)，给出 (2) 的有限上界。真正多出的长段是 \([h_-,\ell]\)，它包含 \(f(s)\) 远大于 v 的点。

## 五　跳跃积分绝对量的严格下界

记 (2) 的积分为 J。证明只用 D 非零、(3)、实正核 (5)。反设
\(\log^+ J(v)=o(v^\beta)\)。取任意充分大的**固定**常数 B，对 \(x\to+\infty\) 令
\[
                         v=B e^{Nx}.
\]
在 \(-x\le s\le-x+1\)，有 \(f(s)-u_0\ge c_1 e^{Mx}\)，\(g(s)\le C_1 e^{Nx}\le v/2\)，且该段包含在 \([h_-,h_+]\)。由 (5)，
\[
 J(B e^{Nx})\ge c_2\exp(c_3\sqrt B\, e^{px})
                                  \int_{-x}^{-x+1}|D(s)|\,ds .
\]
其中 \(c_3>0\) 与 B 无关。因 \(N\beta=p\)，先选 B 再令 x 趋无穷，得到对每个 A 都有
\[
            \int_{-x}^{-x+1}|D(s)|\,ds\le\exp(-A e^{px})
                                      \quad(x\ge x_A).
\]
由 (3) 和固定小圆 Cauchy 估计，段上 \(|D'|\le\exp(C_2 e^{px})\)。若 \(|D(-x)|\ge e^{-A e^{px}}\)，则在起点长 \(\tfrac12 e^{-(A+C_2)e^{px}}\) 的一小段上，模仍至少为起点的一半。用前式取比 \(2A+C_2+1\) 更大的常数即得矛盾。故
\[
              |D(-x)|\le\exp(-A e^{px})\quad(x\ge x_A')
                         \qquad\text{对任意固定 }A>0 .              \tag{8}
\]

给出所需全纯唯一性的细节。选
\[
           \frac{\pi}{2p}=\frac{\pi}{M+N}
                    <\theta_1<\theta_0<\frac{\pi}{M}.
\]
对 \(u(z)=\log|D(-z)|\) 用次调和最大值原理。在平移矩形 \(z=x+s+iy,\ |s|\le1,\ 0\le y\le\theta_0\)，(3) 给 \(u\le C_4 e^{px}\)，下边由 (8) 得 \(u\le-A e^{-p} e^{px}\)。令
\[
       H(s,y)=\cos(\pi s/2)
        \frac{\sinh((\pi/2)(\theta_0-y))}{\sinh((\pi/2)\theta_0)}.
\]
它调和，三边零，下边介于零和一。于是
\[
           u(x+s+iy)\le (C_4-Ae^{-p}H(s,y)) e^{px}.
\]
在 \(s=0,\ 0\le y\le\theta_1\)，H 有严格正下界。下半矩形同理。固定 A 足够大，可得
\[
              u(x+iy)\le -e^{px},\qquad
                       x\ge x_0,\quad |y|\le\theta_1 .
\]
再在 \([x_0,T]\times[-\theta_1,\theta_1]\) 用调和上界
\[
    -e^{pT}\cos(\lambda y)
        \frac{\sinh(\lambda(x-x_0))}{\sinh(\lambda(T-x_0))},
                  \qquad \lambda=\pi/(2\theta_1)<p .
\]
在左、上、下三边为零，右边不小于 \(-e^{pT}\)，故确为上界。对每个内部实点令 \(T\to\infty\)，得 \(u=-\infty\)，迫使 D 恒零。矛盾证明 (2)。此处必须有角宽严格超过 \(\pi/(2p)\)，只知道正实射线上的压力大小不能作这一步。

## 六　真零壁的振荡约束与反模型

由内壁真零及 (6)，对每个实 h 有
\[
       0=\int_{h-2\ell}^{h}D(s)\,
             \mathcal R(f(h-2\ell),g(h);f(s),g(s))\,ds .           \tag{9}
\]
在充分正的一端 f、g 均递增，充分负的一端均递减。故在对应区间中 \((f(h-2\ell)-f(s))(g(h)-g(s))\le0\)，核由 (5) 至少为一。对任意角 \(\psi\) 取实投影 \(\Re(e^{i\psi}D)\)。若不恒为零，则由实解析性及正权积分为零，它在每个这样的区间上都取正值和负值。互换两壁得到内壁压力的同类结论。

只看局部外壁零迹并要求低阶增长时，模型 \(D\equiv1\) 的 (6) 已在外壁实切片附近给出真实解析的局部 Helmholtz 解。由邻域上的解析 Cauchy 唯一性，各小片可拼成外壁的一个领。取 \(v=Be^{Nx}\) 如上，\([-x,-x+1]\) 给 \(e^{c v^\beta}\) 量级正贡献。负贡献只可能来自 \(f(s)<u_0\) 的固定有界段，其核上界为 \(e^{C\sqrt v}\)。因此连带符号的跳跃也达 \(e^{c' v^\beta}\) 而非 \(e^{o(v)}\)。这个局部解没有满足 (9)，也没有要求真实散射辐射条件，不能作原题反例。它准确检验了只靠压力增长和一壁局部零迹来压低换支项的不足。

对实际双壁解，(1)、(2)、(9) 必须同时成立。剩下的问题是这些相消能否与出射的完整相位和内外两份 Cauchy 数据共存。式 (2) 排除了用绝对积分上界完成这一步的设想，未排除有符号相消。对于更一般的复 Laurent 系数，还不能沿本稿正实特征线使用正核和上述角带无零条件。
