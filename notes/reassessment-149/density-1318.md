# 第 1318 轮　无面积界时外壁压力测度的方向、密度与零集

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [290 两源整流性](planes-290.md) · [1007 正源](common-1007.md) · [1316 角弧估计](sector-1316.md) · [1316 射线](rays-1316.md)

## 一　严格嵌套的极限命题

固定 \(k>0\)，考虑一列原题的不同同测对，内件 \(I_j\Subset O_j\) 严格嵌套，外件在固定球 \(B_R\) 中。取
\[
 W_j=O_j\setminus\overline I_j,\qquad E_j=\partial O_j,\qquad
 L=\Delta+k^2,\qquad \Phi(x)=\frac{e^{ik|x|}}{4\pi|x|}.
\]
公共总场 \(V_j\) 在外件内补零。内件总场在 \(W_j\) 中的限制为 \(u_j\)，在室外补零。外壁上
\(q_j=\partial_n u_j\)，n 从室内指向公共流体。因内件总场在外壁两侧光滑，q 也正是公共总场从外壁向公共流体的法导。**从壁进入室内的首项方向是 \(-q_j\)**。

假定
\[
    \|u_j\|_{L^2(W_j)}\le M,\qquad
                    \lambda_1^D(W_j)\longrightarrow k^2 .             \tag{1}
\]
不假定任何面积、曲率、法管半径、压强下界或两件间距的一致控制。入射方向可变，取子列使 \(d_j\to d\)。定义 \(\overline B_R\times S^1\) 上的正测度
\[
    \int F\,d\Gamma_j
       =\int_{E_j\cap\{q_j\ne0\}}
                F(x,q_j/|q_j|)\,|q_j|\,dS,\qquad
          \Lambda_j=(\operatorname{pr}_x)_*\Gamma_j .
\]
取子列有 \(\Gamma_j\rightharpoonup\Gamma,\ \Lambda_j\rightharpoonup\Lambda\)。
两场分别局部弱 \(H^1\)、强 \(L^2\) 收敛到 \(V,u\)，且 \(V_j\) 局部一致收敛。设 N 为固定球 \(B_R\) 不高于 \(k^2\) 的 Dirichlet 根数，计重。则

1. 存在两两不同的 \(\theta_i\in S^1,\ 1\le i\le m\le N\) 及非零正测度 \(\mu_i\)，使
   \[
       \Gamma=\sum_i\mu_i\otimes\delta_{\theta_i},\qquad
       \Lambda=\sum_i\mu_i,\qquad \mu_i\perp\mu_l\quad(i\ne l).
                                                                    \tag{2}
   \]
   \(\mu_i\) 为沿外法导方向 \(\theta_i\) 的压力模极限。有限方向来自 \(-u\) 的非零取值。这里的互奇在测度意义，不要求闭支撑不交。
2. 有逐点公式
   \[
       LV=\sum_i\theta_i\mu_i,\qquad |LV|=\Lambda,\qquad
       V(x)=e^{ikd\cdot x}-\sum_i\theta_i\int\Phi(x-y)\,d\mu_i(y).
                                                                    \tag{3}
   \]
   第一式按分布，末式的积分处处绝对收敛。\(V=0\) 于 \(\operatorname{supp}\Lambda\)，且 \(\Lambda\ne0\)。
3. \(\Lambda\) 集中在可数二维整流集上，对 \(\mathcal H^2\) 绝对连续。在 \(\mu_i\) 几乎处处
   \[
       0<\lim_{r\downarrow0}\frac{\mu_i(B_r(x))}{\pi r^2}
         =\lim_{r\downarrow0}\frac{\Lambda(B_r(x))}{\pi r^2}<\infty . \tag{4}
   \]
   更逐点地，只要 \(\limsup_{r\downarrow0}r^{-2}\Lambda(B_r(x))>0\)，就有
   \[
       \limsup_{r\downarrow0}
       \frac{|\{V=0\}\cap B_r(x)|}{|B_r|}>0 .                         \tag{5}
   \]
   正下密度相应给正下体积密度。因此任一 \(\mu_i\) 的正上密度点也满足 (5)。

证明将先在每个 j 上建立区域角弧不等式。它允许球心不在壁上，避免把趋零的点压力乘以不可控的面积。

## 二　场与正测度

零迹和方程给
\[
 \int|\nabla u_j|^2=k^2\int|u_j|^2,\qquad
 LV_j=q_j\,dS|_{E_j},\qquad
                     \Lambda_j\le L|V_j|,\quad \Lambda_j\le L|u_j| .  \tag{6}
\]
后两式可由 [1007 §二](common-1007.md) 的单相正负部测试再对投影平均得到。更具体地，对任一实单位向量 \(a\in\mathbb C=\mathbb R^2\)，
\[
           L(a\cdot(-u_j))_+\ \ge\ (a\cdot q_j)_+\,dS|_{E_j}.        \tag{7}
\]
确实正负部各给正测度，两者之差在外壁为 \(a\cdot q_j\,dS\)，由 Jordan 分解得 (7)。这里用 \(Lu_j|_{E_j}=-q_j\,dS\)。取在 \(\overline B_R\) 邻域为一的紧支测试即有
\(\Lambda_j(\mathbb R^3)\le k^2\int |u_j|\le k^2|B_R|^{1/2}M\)。

由出射单层表示
\[
 V_j=e^{ikd_j\cdot x}-\Phi*(q_j\,dS|_{E_j})
\]
以及 \(|x|^{-1}\) 的局部平方可积性，\(V_j\) 的局部二范数有统一上界。用乘光滑截断平方的 \(V_j\) 在公共流体测试零迹方程，得局部一阶界。取所述弱极限及强二范数极限。四维函数 \(e^{kt}|V_j(x)|,e^{kt}|u_j(x)|\) 非负次调和，故两场亦有局部一致模上界。传递 (6) 得
\[
   |u||V|=0\ \text{几乎处处},\qquad
   \Lambda\le L|u|,\quad\Lambda\le L|V|,\qquad
             LV=(\operatorname{pr}_x)_*(\theta\,\Gamma).             \tag{8}
\]
此时尚未认定 \(|LV|=\Lambda\)。

## 三　区域压力给出起始尺度

以下常数可依赖 \(k,R,M\)。定 \(b=\min(1,k^{-1})\)，球心 \(x\in\overline B_{R+1}\)。用四维局部坐标 \(z=(y,s)\) 写
\[
  f(z)=e^{ks}|V_j(x+y)|,\quad w(z)=e^{ks}|u_j(x+y)|,\quad
  E_F(t)=\int_{B_t^4}|z|^{-2}|\nabla F|^2,\quad J_F(t)=t^{-2}E_F(t).
\]
下文各四维次调和函数均非负，且对固定 j 局部 Lipschitz。在 \(0<t\le b/4\) 有
\[
 J_F(t)\le Ct^{-6}\int_{B_{2t}^4}F^2
           \le Ct^{-2}\|F(2t\,\cdot)\|_{L^2(S^3)}^2,\qquad J_F(t)\le Ct^{-2}
                                                                    \tag{9}
\]
（末式用于下文局部一致有界的函数）。若 \(F_1 F_2=0\)，则
\(J_{F_1}J_{F_2}\) 不减。这些均为 [1316 §§二至四](sector-1316.md) 的球面积分与重排结论。此处不要求球心为公共零点。推导球面分部式时用 \((|z|^2+\epsilon^2)^{-1}\) 替代核，丢掉的 Laplace 项非正，即使中心值非零仍成立。若某个 J 为零，在乘积变为正之前单调性自动成立，正后照常取对数导数。

设三维正测度 \(\lambda\) 满足
\(\Delta_4 F\ge e^{ks}\,d\lambda(x+y)\,ds\)，其中 \(d\lambda(x+y)\) 表示将源平移到以 x 为原点的坐标。对 \(0<r<b/16\)，在 \(B_{3r}^4\) 取非负截断 \(\chi\)，于 \(B_{2r}^4\) 为一，梯度界 \(C/r\)。有
\[
  cr\lambda(B_r(x))\le\int\chi\,\Delta_4 F
          \le C r\|\nabla F\|_{L^2(B_{3r}^4)},\qquad
  J_F(3r)\ge c\left(\frac{\lambda(B_r(x))}{r^2}\right)^2 .             \tag{10}
\]
左端只积分 \(|y|<r,\ |s|<r\)。对 \(f,w\) 取 \(\lambda=\Lambda_j\)，由不交性、单调性和 (9) 得
\[
        \Lambda_j(B_r(x))\le Cr^2,\qquad \Lambda(B_r(x))\le Cr^2 .   \tag{11}
\]
第二式用开球的弱收敛下极限。结合总质量界，常数可扩大到任意球心、半径。

由 (11) 二进分环，\(|x-y|<r\) 内的单层绝对值积分至多 \(Cr\)。当两评价点距离 \(h\) 很小时，先去掉距离任一点 \(2h\) 内的部分，再用核梯度界 \(C(|x-y|^{-2}+k|x-y|^{-1})\) 逐环求和，得局部模连续性 \(Ch(1+|\log h|)\)，对 j 一致。连续截断掉核的奇点后用弱收敛，再让截断半径趋零，即得局部一致收敛及
\[
                  V=e^{ikd\cdot x}-\Phi*((\operatorname{pr}_x)_*(\theta\Gamma)).
\]
原来的单层分布公式在各 j 也因此逐点成立。因 \(\Lambda_j\) 支于 \(V_j=0\)，局部一致收敛给 \(V=0\) 于 \(\operatorname{supp}\Lambda\)。若 \(\Lambda=0\)，极限为模恒一的入射场，但每个 \(V_j\) 在固定闭球内有零点，矛盾。

## 四　二维密度与正体积零集

令 \(A=|V|,\ B=|u|\)，使用准连续代表。两者在 \(H^1_{\rm loc}\cap L^\infty_{\rm loc}\)，且 \(AB=0\) 容量准处处。正测度 \(LA,LB\) 局部在 \(H^{-1}\)，不收容量零集。对非负紧支光滑函数 \(\psi\) 有
\[
          \int \psi B\,d(LA)
       =-\int\nabla A\cdot\nabla(\psi B)+k^2\int A\psi B=0 .
\]
这是 \(H^1\) 测度配对，可用有界光滑逼近及准处处收敛验证。等号用到梯度在相应零集上几乎处处为零。交换 A、B 亦然。故 \(\Lambda\) 集中于 \(A=B=0\)。

取 \(F=A-B\)，则 \(F^+=A,F^-=B\)，\(\Delta F^\pm\) 分别为正的局部 \(H^{-1}\) 测度减去 \(k^2 F^\pm dx\)。在共同零集上后项为零，故 \(\Lambda\ll|\Delta F^+|\) 且 \(\Lambda\ll|\Delta F^-|\)。这正符合 [290 §一](planes-290.md) 的三维版本。它将准连续两相截成真正不交开域上的零迹函数，再用 [Azzam、Mourgoglou、Tolsa、Volberg 定理 1.1](https://arxiv.org/pdf/1609.06133#page=1) 对共同调和测度的整流性结论。无需把两极限场的非零集预设为开域。于是 \(\Lambda\) 对二维 Hausdorff 测度绝对连续并集中于可数二维整流集。在 \(\Lambda\) 几乎处处，\(r^{-2}\Lambda(B_r(x))\) 有正有限极限。具体可将整流集按可数 Lipschitz 图作不交分片，在每片上用面积公式与密度微分，再用相对于 \(\Lambda\) 的测度微分去掉其余片。

另证逐点断言 (5)。令 \(D=r^{-2}\Lambda(B_r(x))>0\)。对这个固定球，充分大的 j 有 \(\Lambda_j(B_r(x))\ge Dr^2/2\)。由 (10) 得 \(J_f(3r)\ge cD^2\)，从而 \(J_w(3r)\le C/D^2\)，因为乘积在 \(b/4\) 有统一上界。在 \(B_{2r}^3\times(-r,r)\subset B_{3r}^4\) 只计空间梯度，得
\[
           \int_{B_{2r}(x)} |\nabla|u_j||^2 \le Cr^3/D^2 .
\]
弱下半连续给 B 同样的界。取三维非负截断，在 \(B_r(x)\) 为一，支于 \(B_{2r}(x)\)，梯度界 \(C/r\)。用 (8) 测试，再记 \(T=B_{2r}(x)\cap\{B>0\}\)，即有
\[
        Dr^2\le C r^{1/2}D^{-1}|T|^{1/2}+C|T| .
\]
这里梯度在 \(B=0\) 上几乎处处为零，B 也有局部一致模界。故沿 \(D\ge d_0>0\) 的充分小尺度，\(|T|\ge c(d_0)r^3\)。由 \(AB=0\) 得 (5)，且若 D 在所有充分小尺度离零就有正下体积密度。此步没有用典型点处的切面存在性。

## 五　将球内压力测度代入角弧估计

固定 \(\xi\in S^1,\ 0<\delta\le\pi/4\)，用 \(I_\delta\) 表示中心 \(\xi\)、角半宽 \(\delta\) 的开弧。定义
\[
 D_j(r)=r^{-2}\Gamma_j(B_r(x)\times I_{\delta/2}),\quad
 Q_j=\delta D_j(r)^2,\qquad
 m_j^2=\int_{\{-u_j\ne0,\ -u_j/|u_j|\in I_\delta\}} |u_j|^2 .
\]
有绝对指数 \(\eta>0,\ a=\eta/(7+\eta)\)，使对 \(0<r<b/16\)
\[
               Q_j\le C\left(m_j^a+(r/b)^{\eta/2}\right).             \tag{12}
\]
这里 \(m_j\) 用原场，不除局部二范数，常数仍允许依赖 \(k,R,M\)。\(\eta\) 取 [1316 球面式 (3)](sector-1316.md) 的角指数间隙。

为证此式，保留第三节的 f，置 \(a_\pm=\sin\delta\,\xi\pm\cos\delta\,i\xi\)，
\[
 g(z)=e^{ks}\big(a_+\cdot(-u_j(x+y))\big)_+,\qquad
 h(z)=e^{ks}\big(a_-\cdot(-u_j(x+y))\big)_+ .
\]
有 \(fg=fh=0\)，且
\(\min(g,h)\le\sin\delta\,w\,\boldsymbol1_{\{-u_j/|u_j|\in I_\delta\}}\)，在零点指标取零。对 \(I_{\delta/2}\) 内的单位方向，两投影均至少 \(\sin(\delta/2)\)。由 (7)、(10) 得
\[
    J_f(3r)\ge cD_j(r)^2,\qquad
    \min(J_g(3r),J_h(3r))\ge c\delta^2D_j(r)^2 .
\]
故对 \(3r\le t\le b/4\)
\[
     \min(J_fJ_g,J_fJ_h)(t)\ge c Q_j^2,\qquad
                   \mathcal J(t)=J_f^2J_gJ_h(t)\ge c Q_j^4.          \tag{13}
\]
最后一个乘积各因子均在 t 取值。此下界从 \(3r\) 开始，它不要求中心存在任何压强迹。

设 \(Q_j>0\)。先考虑 \(6r<b/4\)。在 \(6r\le t\le b/4\) 用 (13) 于 \(t/2\) 并用 (9)，得
\[
 \min\big(\|g(t\,\cdot)\|_2^2,\|h(t\,\cdot)\|_2^2\big)
                                          \ge c Q_j^2 t^4
\]
（范数在 \(S^3\)）。在这段半径选出两球迹各自除以二范数后，最小值平方积分大于 [1316 式 (3)](sector-1316.md) 阈值的集合 \(\mathcal B\)。在 \(\mathcal B\) 上 \(\int_{S^3}\min(g,h)^2(t\,\cdot)\ge cQ_j^2t^4\)。故对 \(6r\le l<b/4\)
\[
   \int_{\mathcal B\cap[l,b/4]}\frac{dt}t
        \le C\delta^2 Q_j^{-2}
             \int_{l<|z|<b/4}w^2\boldsymbol1_{\{-u_j/|u_j|\in I_\delta\}}
                           |z|^{-8}\,dz
        \le C Q_j^{-2}l^{-7}m_j^2 .
\]
第二式用 \(|(y,s)|^{-8}\boldsymbol1_{|(y,s)|>l}\) 对第四坐标的积分至多 \(Cl^{-7}\)。在其余半径上，球面间隙给 \(t(\log\mathcal J)'\ge2\eta\)，在 \(\mathcal B\) 上仍非负。

取 \(l=\max(6r,(m_j/Q_j)^{2/7})\)。若 \(l<b/4\)，坏半径的对数长度有统一上界，故
\[
                  cQ_j^4\le\mathcal J(l)\le C(l/b)^{2\eta}.
\]
分别代入最大值两种取法，即得 (12)。若 \(6r\ge b/4\)，直接用 (11)；若 \((m_j/Q_j)^{2/7}\ge b/4\)，有 \(Q_j\le C m_j\)，且 \(m_j\) 一致有界。这样也覆盖了未进入积分区间的情形。

## 六　有限方向与无相消

先证明 \(-u\) 的非零取值几乎处处落在至多 N 条射线上。置 \(\rho_j=|u_j|\)，局部写 \(-u_j=\rho_j e^{i\alpha_j}\)，相位能量在零点为零。由 (1)
\[
       \int\rho_j^2|\nabla\alpha_j|^2
                \le (k^2-\lambda_1^D(W_j))\|u_j\|_2^2\longrightarrow0 .
\]
对任意实光滑周期函数 h，由 [1316 射线稿式 (3)](rays-1316.md)，
\[
 \int \big(|\nabla(\rho_jh(\alpha_j))|^2-k^2\rho_j^2 h(\alpha_j)^2\big)
       =\int ((h')^2-h^2)(\alpha_j)\rho_j^2|\nabla\alpha_j|^2 .
\]
左侧试验函数强二范数收敛到 \(|u|h(\arg(-u))\)，因该一次齐次复合为 Lipschitz。极限在 \(H^1_0(B_R)\) 中，Rayleigh 商至多 \(k^2\)（限非零者）。若 \(|u|^2dx\) 按 \(-u/|u|\) 的推前有超过 N 个支撑点，就能选 \(N+1\) 个互不相交的小角弧及光滑截断，得到 \(N+1\) 个互不相交的非零极限函数。其梯度交项也为零，由球上极小极大得矛盾。

记这有限个方向的集合为 \(\Theta\)。对任一 \(\overline I_\delta\cap\Theta=\varnothing\)，第五节 \(m_j\to0\)。可用在 \(\overline I_\delta\) 上为一且避开 \(\Theta\) 的光滑角截断直接验证。由 (12) 对固定 r 取下极限，开球与开半弧给
\[
    r^{-2}\Gamma(B_r(x)\times I_{\delta/2})
                         \le C\delta^{-1/2}(r/b)^{\eta/4}.             \tag{14}
\]
左边所用空间测度受 \(\Lambda\) 控制。若其非零，在这份测度的几乎处处由第四节及测度微分必有正有限二维密度，违反 (14)。用可数半弧覆盖 \(S^1\setminus\Theta\)，即得有限方向分解，略去零测度方向。

最后取两个不同方向 \(\theta_i,\theta_l\)，选实单位 a 使 \(a\cdot\theta_i>0>a\cdot\theta_l\)，并各取一小开弧使对应严格符号及正的模下界保留。在第五节改用
\[
     g=e^{ks}\big(a\cdot(-u_j(x+y))\big)_+,\qquad
     h=e^{ks}\big(a\cdot(-u_j(x+y))\big)_- .
\]
此时 \(f,g,h\) 两两不交。若两开弧各自在 \(B_r(x)\) 中的 \(\Gamma_j\) 质量均至少 \(d_0 r^2\)，其中 \(d_0>0\)，则由 (7)、(10) 在 \(3r\) 三个 J 均有正下界，只依赖 \(d_0\) 及所选投影下界。另一方面所有更大半径至 \(b/4\) 上均有球面间隙，故
\(\mathcal J(3r)\le C(3r/b)^{2\eta}\)。若两份 \(\mu_i,\mu_l\) 不互奇，第四节的密度和测度微分给出一点 x，两份在所有充分小球中的质量均至少 \(2d_0r^2\)。先选充分小 r 再令 j 足够大，开球、开弧弱收敛与上式矛盾。这就证明互奇性，也给出 (4) 中两极限相等。由 (8) 得 (3)，所有结论得证。

**适用范围。** 区域压力估计和整流步骤不依赖首根贴近。贴近只用于使极限室场的角向支撑有限。上述结果没有将测度互奇提升为不同方向相隔正距离，也没有推出极限 V 解在整个闭支撑之外的每一分量都与无穷远连通。它本身尚未排除 (1)。

## 七　扩张到含公共隐藏流体口袋的 X

现在允许任意不同同测对。以 [1315 §一](gap-1315.md) 的记号取 \(G_j\) 和所有**有公开开面**的连通室 \(W_{j,l}\)。令 \(u_{j,l}\) 为该室的真实单侧场补零，\(V_j\) 是公共场补零。用以下条件代替 (1)
\[
     \sum_l\|u_{j,l}\|_2^2\le M^2,\qquad
     \max_l\gamma_{W_{j,l}}\longrightarrow0,\qquad
     \gamma_W=\frac{\||u_W|\nabla\arg u_W\|_{2,W}}{k\|u_W\|_{2,W}} .   \tag{15}
\]
不设首根条件，也不要求控制无公开开面的室。同一件的室不交，来自不同件的两间室允许空间重叠。所有公开开面上仍按指入 G 的法导记录 \(q_j\)。沿交棱没有面积荷，按 [1312 横交室](vector-1312.md) 的分部，逐个固定 j 去棱管后取极限即可。公开开面逐片只邻接一间室，外壁面荷正好按该标记分解。

在这些条件下，第一节各项关于 \(\Gamma,\Lambda,\mu_i,V\) 的结论仍成立，方向来自各 \(-u_l\) 的非零取值，\(m\le 2N\)。这里 \(u_l\) 是各标记室场分别取得的极限。没有将重叠处的两个复场当作单个室场。

证明如下。每一侧不超过 N 间室，因为各取一非零实模补零到固定球，线性组合的 Rayleigh 商均为 \(k^2\)。传到子列可固定室数和分侧标记，各室分别取强二范数及弱一阶极限，同时取按室标记的外壁联合测度极限 \(\Gamma^{(l)}\)，其和是 \(\Gamma\)。置
\[
      B_j=\sum_l|u_{j,l}|,\qquad B=\sum_l|u_l| .
\]
有
\[
 \Lambda_j\le L|V_j|,\qquad \Lambda_j\le LB_j,\qquad
 |V_j|B_j=0,\qquad
 \|\Lambda_j\|_{\rm TV}\le k^2\int B_j
                    \le k^2(2|B_R|)^{1/2}M .
\]
第二式逐室只取公开面部分再求和，每室其余正源无需扣除。最后一步用两侧分别不交。故第二至四节可直接把 \(|u_j|,|u|\) 换成 \(B_j,B\)，包括 \(J_w\) 反控梯度的步骤。所有需要的非负次调和性对和成立，梯度估计在极限只涉及 B 本身。于是 (5)、(11)、V 的局部一致收敛及 \(\Lambda\) 的整流性均保留。

对每一份 \(\Gamma^{(l)}\)，第五节仍取 \(f=e^{ks}|V_j|\)，另两份投影只取本室的 \(-u_{j,l}\)，把 (12) 的小球质量和角向二范数均限于该标记。初始下界只用了这三份正源在所标记公开面上的共同贡献，故不受别室影响。由 (15) 每份室场的未归一相位能量均趋零，第六节的角截断极小极大照用。对同一件各室合起来计数时，不同室截断的极限仍不交，由强二范数收敛即可。故每一侧所有室的极限场合起来至多有 N 个方向。又 \((\operatorname{pr}_x)_*\Gamma^{(l)}\le\Lambda\)，所以 (14) 逐室排除各自的其余方向。

为排除来自**不同件**的两个方向在同一点有共同正密度，最后一次三相比较改取
\[
      f=e^{ks}B_j(x+y),\qquad
      g=e^{ks}(a\cdot V_j(x+y))_+,\qquad
      h=e^{ks}(a\cdot V_j(x+y))_- .
\]
它们仍两两不交，且 \(L(a\cdot V_j)_\pm\ge(a\cdot q_j)_\pm\,dS\) 于全部公开开面，由 (7) 的正负部论证及 \(LV_j=q_j\,dS\) 得到。于是第六节末的三相矛盾对总联合测度成立。合并相同方向后得到 (2) 至 (4)。这里没有要求来自不同室的同方向荷互奇。此扩张也说明严格嵌套时只需 (15) 的单室版本。
