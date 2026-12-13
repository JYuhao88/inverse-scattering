# 第四十五轮　双壁导数配对的末端秩和正负谱下界

[前轮标量迹平衡](round-forty-four-coupling.md) · [前轮实轴增长](round-forty-four-growth.md) · [成对惯性](round-forty-three-inertia.md) · [完整远场向量](round-thirty-two-joint.md)

**能直接排除的情形。** 对固定的严格嵌套双壁，不输入入射方向，也不寻找与总场对应的实基。若完整夹层重数为二，取任意固定实基并只看双壁配对矩阵的一个实线性组合。去掉常数列，保留到 \(N\) 阶的列和 \(2N\) 阶的行。如果沿无界的 \(N\) 序列，每次哪怕只多出一个实核向量，则全体真实方向都不可能同测。所取线性组合可以随阶数改变，但不能同时把实部和虚部系数取零。可把行数降到比列数仅多 \(O(1/\log N)\) 的相对比例，代价是阈值常数依赖固定实验。

更一般地，完整重数为任意 \(m\) 时，每个 \(K\) 阶实方阵铅笔都必须有至少 \((1-o(1))K^2\) 个严格正特征值和至少这么多个严格负特征值。此前只知匹配相位平面上正负惯性相等，整块为零也满足那条等式。这里控制了有多少对必须严格离开零。

二重版见 [Danus 事实 37086bc08d2ab3a6](../../experiments/danus/signed-runs/round45-coupling/37086bc08d2ab3a6.md) · [核验 7a7f5573e7b08cc8](../../experiments/danus/signed-runs/round45-coupling/verification.json) · [回执](../../experiments/danus/signed-runs/round45-coupling/receipt.json)。

任意重数版见 [Danus 事实 457a38c57f00d04e](../../experiments/danus/signed-runs/round45-count/457a38c57f00d04e.md) · [核验 5a36f0ff23f25839](../../experiments/danus/signed-runs/round45-count/verification.json) · [回执](../../experiments/danus/signed-runs/round45-count/receipt.json)。两项均为 AI 文本审稿。

## 1　真实双壁输入

固定 \(k>0\)。取三维光滑有界连通声软域 \(I\Subset O\)，各自的外域和夹层 \(Q=O\setminus\overline I\) 连通。称同测，指同一束 \(e_d(X)=e^{ikd\cdot X}\) 入射，\(d\) 为实单位向量，两总场均取零 Dirichlet 迹、散射修正满足 Sommerfeld 出射条件，按 \(e^{ikr}/r\) 归一的完整复远场相同。令 \(E\) 为 \(Q\) 在 \(k^2\) 处的完整实 Dirichlet 本征空间，维数 \(m\)。不假设 \(k^2\) 避开 \(I,O\) 自身的内谱。

取 \(E\) 的任一固定实基。对实常系数微分多项式 \(P\)，从夹层侧取
\[
 p_i(P,w)=\gamma_i(Pw),\qquad s_i(P,w)=\partial_{\nu_i}(Pw),\qquad i=I,O.
\]
法向指向各实体外部，\(\Lambda_i\) 为同向出射外 DtN。用复双线性配对
\[
 C(P,w;R,v)=\int_{\Gamma_I}p_I(P,w)\{\Lambda_I p_I(R,v)-s_I(R,v)\}
                 -\int_{\Gamma_O}p_O(P,w)\{\Lambda_O p_O(R,v)-s_O(R,v)\}.
 \tag{1}
\]
所有积分都不加共轭。以 \(p(\theta)=P(ik\theta)\) 作为球面符号，去掉均值，按球面面积赋予 \(L^2\) 内积。实系数给出 \(p(-\theta)=\overline{p(\theta)}\)，实维数为 \(h_N=(N+1)^2-1\)，复化后是全体至多 \(N\) 阶、均值为零的复球面多项式。零符号在 Helmholtz 解上作用为零。

在正交归一的实符号坐标中，以 \(P,w\) 为列，到 \(N\) 阶，以 \(R,v\) 为行，到 \(K\) 阶，构成 \(C_{K,N}\)，取
\[
 M_{K,N}(\phi)=\Re(e^{-i\phi}C_{K,N})\in\mathbb R^{m h_K\times m h_N}.
\]
方阵用相同的行列基。这里选的一种 \(\phi\) 作用于整个矩阵，可以随 \(N,K\) 任意改变。

## 2　二重版精确界

若 \(m=2\) 且同测，则存在 \(a,C_*>0\)，对全部充分大的 \(N\) 和
\[
                  N+\lceil aN/\log(N+1)\rceil\le K\le 2N              \tag{2}
\]
有以下结论，常数与 \(\phi,N,K\) 无关。

* \(M_{K,N}\) 满实列秩。\(C_{K,N}\) 的复零空间恰为 \(h_N\) 维，即把任意零均值符号乘在同一匹配总场的夹层坐标上。复零空间多一维也会违反必要条件。
* 对降序实奇异值，记 \(\ell=\lceil\sqrt{j}\rceil\)。有
\[
 \frac{C_*^{-\ell}}{(\ell!)^2}\le s_{2j}(M_{K,N})\le s_{2j-1}(M_{K,N})
              \le\frac{C_*^\ell}{(\ell!)^2},\qquad 3\le j\le h_N.    \tag{3}
\]
* 若反向入射背散射差 \(A_I(d;-d)-A_O(d;-d)\ne0\)，前两个奇异值为 \(\asymp N^2\)，紧接着两个为 \(\asymp1\)。若该差为零，则前四个全为 \(\asymp N\)。这项二择用于解释谱头部，检验满列秩不必知道 \(d\)。
* 于是
\[
 \log\det(M_{K,N}^{\mathsf T}M_{K,N})
                 =-\tfrac{16}3 N^3\log N+O(N^3).                  \tag{4}
\]
相同的实基必须贯穿各阶，否则改变归一化本身也可改变增长率。

## 3　从相位平面还原角向矩

为证明必要性，暂取物理基 \(x=\Re U|_Q,\ y=\Im U|_Q\)，其中 \(U\) 为内体总场。由 Rellich 引理，\(U\) 在外体之外等于外体总场。两实模态独立，否则延拓至无穷远会让两个相反的平面波的非平凡组合衰减。高重数时把它们补成实基。

记 \(S_i^+\) 为正号出射单层势，\(q_i(w)=\partial_{\nu_i} w\)，\(F_w=S_O^+q_O(w)|_O\)，\(N_i=\partial_{\nu_i}-\Lambda_i\gamma_i\)。用
\[
 B(H,J)=\int_{\Gamma_O}H N_O J-\int_{\Gamma_I}H N_I J .
\]
由[前轮配对恒等式](../../experiments/danus/signed-runs/round44-coupling/e94927a9a859ca6d.md)，\(B\) 对称，\(C(P,w;R,v)=B(PF_w,RF_v)\)，且 \(B\) 对任一 \(F_w\) 与光滑 Helmholtz 解配对为零。

记 \(A\) 为共同散射幅，\(W(\theta)=\overline{A(-\theta)}\)，\(\tau=ik/(2\pi)\)，\(H_g=\int e_\theta g(\theta)\,dS_\theta\)。由[实轴增长定理的层势公式](../../experiments/danus/signed-runs/round44-growth/28e86db4540e3afb.md)，
\[
 F_x+i F_y=e_d,\quad L=F_x-i F_y=e_{-d}-\tau H_W,\quad
 PL=p(-d)L-\tau H_g,\quad g=W[p-p(-d)] .
\]
设 \(F\) 为内体减外体的 Herglotz 远场算子，\(Y=Fg\)。正号单层势的幅为正号 Fourier 积分除以 \(4\pi\)，实际散射修正为它的负值。故 \(B(H_g,e_\theta)=4\pi Y(-\theta)\)。在两相压缩中
\[
 C_{K,N}|_{x,y}=\begin{pmatrix}D&iD\\iD&-D\end{pmatrix},\qquad
 D(R,P)=\pi\tau^2\int_{S^2}W(\theta)Y(-\theta)
                           [r(\theta)-r(-d)]\,dS_\theta,\qquad
 r(\theta)=R(ik\theta).                                            \tag{5}
\]
这是由 \(4D(R,P)=B(PL,RL)\) 得出的复双线性公式。实铅笔在两实块合写成复坐标后，正是 \(z\mapsto\overline{e^{-i\phi}Dz}\)，即使行列不同，其奇异值也恰把 \(D\) 的奇异值各重复两次。换固定实基只引入两侧范数及逆范数一致有界的变换。

## 4　从完整远场恢复到接近方形的有限行

以下先取 \(m=2\)。由[第三十二轮向量谱定理](../../experiments/danus/signed-runs/round32-galerkin/d0979cb07a0a71c8.md)，其 \(\Delta_N(x)p=(\tau/2)Y\)。以 \(C\) 表示可增大的固定常数，球面范数未注明时为 \(L^2\)。有
\[
 \|p\|\le C^N(N!)^2\|Y\|,\qquad \|g\|\le C(N+1)\|p\|.             \tag{6}
\]
第二式由球谐加法公式给出。若直接用 \(H_g\) 生成 \(Y\)，第一式中有两份 \(N!\)，不能据此把余项压到 (2) 的范围。关键在于先从 \(H_g\) 减掉一份夹层场。

设 \(Q_Og=N_OH_g\)，\(T=q_O(E_{\mathbb C})\subset H^{-1/2}(\Gamma_O)\)。由[相对散射铅笔强制性](../../experiments/danus/signed-runs/round32-pencil/e5ed33f332f147fb.md)在共振点的公式，
\[
             \operatorname{dist}(Q_Og,T)^2\le C\|Fg\|\|g\|.        \tag{7}
\]
取最近的 \(t\in T\)，令 \(Z=S_O^+(Q_Og-t)|_O\)。因 \(S_O^+Q_Og|_O=H_g\)，两者之差在 \(B\) 的根空间内，且
\[
 Y(-\theta)=\tfrac1{4\pi}B(Z,e_\theta),\qquad
 \|Z\|_{H^1(O)}\le C\sqrt{\|Y\|\|g\|}\le C^N N!\|Y\|.             \tag{8}
\]
最后一步仅剩一份阶乘。

写 \(V(\theta)=W(\theta)Y(-\theta)\)。对 \(Y(-\cdot)\) 及 \(V\) 同时作 \(L_0\) 次球面多项式逼近，最大误差不超过
\[
                 C^{L_0+1}\|Z\|_{H^1(O)}/L_0!.
\]
事实上用 \(B\) 的对称性，把指数函数放在边界积分的第一槽。Taylor 余项在每张紧壁上连同一次空间导数都有这个阶，因此可与 \(H^{-1/2}\) 法向数据配对。乘 \(W\) 时先把它也写成固定光滑物理密度的壁面积分，再对两个指数的乘积统一截断，次数不翻倍。由 (8)，取 \(L_0=N+\lceil bN/\log(N+1)\rceil\)，\(b\) 充分大，误差至多 \(e^{-N}\|Y\|\)。球谐加法公式于是给出 \(\|Y\|_\infty\le CN\|Y\|\)。

\(W\) 实解析且非恒零，否则 Rellich 引理与平面波壁值矛盾。于是有 \(|\{|W|<u\}|\le C u^\delta\)，其中 \(\delta>0\)。在每个零点小坐标片内，选取实部或虚部的一根坐标方向，使某个有限阶 \(j\) 导数绝对值有正下界。一条坐标线上的次水平集若长 \(s>0\)，可选 \(j+1\) 个间距至少 \(c_j s\) 的点，\(j\) 阶差商至多 \(C_j u/s^j\)，而中值定理给出正下界。沿线积分并取有限覆盖即可。令 \(u=N^{-B_0}\)，\(B_0\delta>2\)，舍弃次水平集损失不了一半的 \(\|Y\|^2\)。因此
\[
                           \|V\|\ge cN^{-B_0}\|Y\|.                  \tag{9}
\]

式 (5) 的泛函消去常数，故去均值的行限制不改变其范数。现在只取 \(r(-d)=0\) 的行。对次数至多 \(L_0\) 的 \(v\)，在次数至多 \(K\) 的这些行上，\(r\mapsto\int vr\) 的范数至少为
\[
                 \sqrt{1-\frac{(L_0+1)^2}{(K+1)^2}}\ \|v\|.
\]
这是把 \(\bar v\) 正交投影到点值泛函的核，点值泛函的范数为 \((K+1)/\sqrt{4\pi}\)。当 (2) 取 \(a=2b\) 时，根号至少 \(c/\sqrt{\log(N+1)}\)。代入 \(V\) 的近似多项式及 (9)，指数余项可以吸收。得到
\[
                       \|Dp\|\ge cN^{-B_1}\|Y\|                    \tag{10}
\]
对某个固定 \(B_1\) 成立。这也是不能直接宣称 \(K=N\) 时最后一列仍受控制的地方。

## 5　每个奇异值与实 Gram 行列式

(6)、(10) 证明 \(D\) 单射。式 (5) 的块结构给出所声称的复零空间。对 \(j\ge2\)，先把列限制到 \(n=\min(N,\max(N_0,\ell))\)，其中 \(N_0\) 足够大，必要时把行限制到 \(2n\)。此时仍满足 (2)，且 \(h_n\ge j\)。用 (10) 和第三十二轮向量谱定理在这块上估计第 \(j\) 个奇异值，扩大 \(C_*\) 吸收 \(n^{-B_1}\) 即得下界。扩回原矩阵不会减小奇异值。

式 (5) 在 \(Y\) 之后的乘法和球谐投影一致有界，减去点值项只增加秩一。故 \(j\ge3\) 时上界由向量谱的第 \(j-1\) 个奇异值给出。两个头部由[上一轮增长定理](round-forty-four-growth.md)的 \(N,N\) 与 \(K,K\) 方阵夹住，零阶的常数行列均为零。增长定理中的非消失条件来自 \(W\ne0\) 及第 3 节的两份层势恒等式。最后将每对实奇异值各自的对数
\(-\sqrt j\log j+O(\sqrt j)\)
累加到 \(h_N\)，再为 Gram 行列式乘二，便得 (4)。

## 6　任意完整重数下，每个实方阵都要有两组大维数的严格符号

若 \(m>2\)，只把矩阵压到 \(x,y\) 所张的两相。保留完整空间定义的 \(T\)，记 \(T_0=\operatorname{span}_{\mathbb C}\{q_O(x),q_O(y)\}\)。令输入符号满足
\[
                  Q_O g\perp T\cap T_0^\perp .
\]
这至多花去 \(m-2\) 个复维度。在这个子空间内，式 (7) 左边的距离等于到 \(T_0\) 的距离。

现在核对二重版中利用重数的地方。第三十二轮估计到 \(T_0\) 的距离时只用其两份相位的原子表示
\[
 T_0=\left\{Q_O a_\beta:\,
 a_\beta=\beta_1\delta_d+\beta_2(\delta_{-d}-\tau W\,dS),\
 \beta\in\mathbb C^2\right\}.
\]
让 \(\|p\|=1\)。在一块 \(|W|\) 有正下界的开球冠上，球面多项式沿大圆插值给出 \(\|g\|\ge C_0^{-N}\)，详见[第三十二轮证明](../../experiments/danus/signed-runs/round32-galerkin/d0979cb07a0a71c8.md)。取球谐投影 \(\Pi_j\)，把原点移入 \(O\) 内。平移和入射相位重归一只使角密度乘共同的单位模线性相位，\(p\) 不变，\(T_0\) 及目标法导随之平移。通过 \(O\) 内一个球上单层恢复入射场、球 Bessel 正交，得到
\[
 \|\Pi_j(g-a_\beta)\|\le C^j j!\|Q_O(g-a_\beta)\|_{H^{-1/2}}.
\]
令 \(L_1=\lceil b_1N/\log(N+1)\rceil,\ j=N+2L_1\)，取 \(b_1\) 足够大。因 \(W\) 可按阶乘精度逼近，\(g\) 在 \(N+L_1\) 阶之后的尾部范数至多 \(\epsilon=C_0^{-N}N^{-5}\)。在 \(N+L_1<\ell\le j\) 的频带，两点值列的 Gram 对角量级为 \(NL_1\)，非对角因反足交替求和仅为 \(O(N)\)。光滑 \(W\) 修正的范数有界，故
\[
  \sqrt{NL_1}\,|\beta|\le C(\|\Pi_j(g-a_\beta)\|+\epsilon).
\]
又 \(\|\Pi_j a_\beta\|\le C(N+1)|\beta|\)。由 \(\|g\|\) 的下界，\(\|\Pi_j(g-a_\beta)\|\ge C_1^{-N}\) 对所有 \(\beta\) 成立。用 \(j!/N!\le C_2^N\)，得到
\[
                  \operatorname{dist}(Q_O g,T_0)\ge C_3^{-N}/N!.
\]
代入 (7) 就在这个子空间上恢复了 (6)。这里没有假设整个 Herglotz 远差算子单射。第 4 节余下论证逐向量适用，故 \(D\) 至少有 \(h_N-m+2\) 个奇异值不小于 \(C_*^{-N}/(N!)^2\)。

一方面，未压缩矩阵 \(M_{K,N}\) 至少有 \(2(h_N-m+2)\) 个奇异值达到该下界，允许扩大固定常数。另一方面，补齐列到 \(K\) 阶时，两相方阵的 \(D\) 复对称，实化矩阵与乘 \(i\) 反交换。故它至少有 \(h_N-m+2\) 个特征值达到该正下界，另有同样多个达到相反的负上界。对应实子空间嵌入完整实方阵时只改变固定基常数。取 \(N=K-\lceil 2a K/\log(K+1)\rceil\)，得到
\[
            \liminf_{K\to\infty}\ \inf_{\phi\in\mathbb R}
                   \frac{n_\pm(M_{K,K}(\phi))}{K^2}\ge1              \tag{11}
\]
对两种严格符号分别成立。

## 7　检验边界

* 只需一条无界阶数序列上违反必要条件，便可排除所有真实方向。有限个阶数的数值零不能替代严格秩证明。按 (3) 末端奇异值已经小到 \(\exp[-2N\log N+O(N)]\)，直接用固定数值容差会造成误判。
* 在 \(m=2\) 时，(11) 还说明方阵的零空间维数为 \(o(K^2)\)。它允许有零特征值。第 2 节的满列秩结论使用额外的行数。
* 这些结论没有证明必有一阶或无穷多个阶数失败，没有证明所有真实重数二的夹层都不能匹配。若有一阶共同复零空间，本篇提供检验该空间是否为物理匹配所容许的额外条件。未对横交双壁使用严格嵌套的相对散射强制性，也未进行 Lean 内核形式化。
