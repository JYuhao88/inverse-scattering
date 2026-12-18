# 第 322 轮　轴向每片容量小时的实核估计与真实壁源总量

[第 321 轮细管实核](tube-321.md) · [补零总场的 Kato 正号](../audit-20261212/round-twenty-eight-kato.md)

## 1　独立引理

取 \(k=1\)，原题任意单件 \(D\) 及入射 \(p(Y)=e^{id\cdot Y}\)，\(|d|=1\)。取任意单位轴 \(e\)，写 \(Y=x+ze,\ x\perp e\)。假设 \(\overline D\subset\{|x|\le B,\ 0\le z\le L\}\)，其中 \(B\ge2,\ L\ge2\)。对每个整数 \(j\) 假设
\[
  \operatorname{cap}\big(\partial D\cap\{|z-j|\le2\}\big)\le\eta .               \tag{1}
\]
牛顿容量仍取球半径。没有要求各片在横向集中于同一点，也无比较件假设。取法向指向外域，定义
\[
 q=\partial_\nu U\,dS_{\partial D},\qquad
 Y_0(X)=\frac{e^{-|X|}}{4\pi |X|},\quad
 \Phi(X)=\frac{e^{i|X|}}{4\pi |X|},\qquad
 N^2=\|q\|_{H^{-1}(\mathbb R^3)}^2=\langle q,Y_0*q\rangle ,
\]
\[
 F=\Re\int e^{-id\cdot y}\,dq(y),\qquad
 T=B^2,\qquad K_T(z)=\frac{\cos z}{4\pi\sqrt{T^2+z^2}} .
\]
配对第一槽共轭，\(K_T\) 在三维只取纵坐标差。存在绝对常数 \(c_0>0,C<\infty\)，当 \(\eta\) 充分小且 \(\eta\log B\le c_0\) 时，
\[
 \boxed{\qquad
 F\ \ge\ \tfrac12 N^2+\langle q,K_T*q\rangle,\qquad
 \langle q,K_T*q\rangle\ge0,\qquad N\le C\sqrt{\eta L}.
 \qquad}                                                                 \tag{2}
\]
设 \(0<\epsilon<1/2\)，\(\chi\) 为 \([0,1]\) 上光滑函数，仅在 \([0,\epsilon]\cup[1-\epsilon,1]\) 可非零。则
\[
 \left|\int \chi(z/L)e^{-id\cdot y}\,dq(y)\right|
 \le C\big(\|\chi\|_\infty+L^{-1}\|\chi'\|_\infty\big)
                  \sqrt{\epsilon+L^{-1}}\,\eta L .                          \tag{3}
\]
其中 \(z=y\cdot e\)。先固定 \(\epsilon,\chi\) 再令 \(L\to\infty\)，除以 \(\eta L\) 的上极限至多 \(C\|\chi\|_\infty\sqrt\epsilon\)。

若还满足 \(\eta\log L\le P\)，其中 \(P\) 为任意固定常数，则
\[
                        \|q\|_{\rm TV}\le C_P\,\eta L .                       \tag{4}
\]
常数与壁面面积、曲率、入射方向均无关。以下各步均在有限的单件上进行。

## 2　把每片牛顿容量变成局部截断

写 \(\Gamma=\partial D\)。取非负光滑轴向单位分解 \(\theta_j(z)\)，支于 \(|z-j|<1\)，导数一致有界。只保留 \([-1,L+1]\) 中的整数，在 \([0,L]\) 上和仍为一。取光滑截断 \(0\le\zeta_j\le1\)，在 (1) 的壁片附近等于一，支于
\[
             \Omega_j=\{|x|<B+1,\ |z-j|<3\}.
\]
可同时做到
\[
       |\operatorname{supp}\zeta_j|\le C\eta^3,\quad
       \|\zeta_j\|_2\le C\eta^{3/2},\quad
       \|\nabla\zeta_j\|_2\le C\sqrt\eta .                                  \tag{5}
\]
确实按牛顿容量的 Dirichlet 能量定义，取片附近不小于一的紧支光滑实函数，梯度平方积分至多 \(8\pi\eta\)。三维 Sobolev 不等式给六范数至多 \(C\sqrt\eta\)。作一元光滑截断，在数值不超过 \(1/2\) 时取零，不小于 \(1\) 时取一，导数有界。支撑体积由六范数即得，再乘等于一于壁片附近、支于 \(\Omega_j\) 且一阶导有绝对界的几何截断即可。空片取零。这样控制了非齐次 \(H^1\) 范数，没有用大横截面的体积估计二范数。

记 \(\xi_j=\theta_j\zeta_j,\ \xi=\sum_j\xi_j\)。这些支撑重叠有绝对上界，\(\xi=1\) 于 \(\Gamma\)，\(0\le\xi\le1\)。特别地
\[
                \|\xi\|_{H^1}\le C\sqrt{\eta L}.
\]
由光滑真壁的迹定理先知 \(q\in H^{-1}\)，此处不使用统一迹常数。置 \(u=Y_0*q\)，则 \(q=u-\operatorname{div}\nabla u\)，\(\|u\|_{H^1}=N\)。令 \(n_j=\|u\|_{H^1(\Omega_j)}\)，有 \(\sum_j n_j^2\le C N^2\)。分解
\[
 \begin{split}
    q_j=\xi_j q=A_{0j}-\operatorname{div}A_{1j},\qquad
    A_{0j}=\xi_j u+\nabla\xi_j\cdot\nabla u,\qquad
    A_{1j}=\xi_j\nabla u,\qquad q=\sum_j q_j .
 \end{split}
\]
由 (5) 和 Cauchy 不等式，
\[
        \|A_{0j}\|_1+\|A_{1j}\|_1\le C\sqrt\eta\, n_j,\qquad
        \sum_j\|A_{1j}\|_2^2\le C N^2,\qquad
        \left\|\sum_j A_{1j}\right\|_2\le N .                                \tag{6}
\]
最后一项因为总和为 \(\xi\nabla u\)。各 \(A_{0j}\) 也在 \(L^2\)，不需二范数统一估计。

## 3　保留纵向正定长程核

写
\[
        \Re\Phi-Y_0=K_T(z)+R(X),\qquad X=x+ze,\quad r=|X|.
\]
\((T^2+z^2)^{-1/2}\) 是 \(e^{-s z^2}\) 对 \(e^{-T^2s}ds/\sqrt{\pi s}\) 的正平均。乘余弦相当于对正频谱向两侧平移一并取平均，故 \(K_T\) 对纵向推前的复测度正定。这也给出三维配对的非负性。

在 \(|x|\le2(B+1)\) 内，\(R\) 及其至二阶导数均受下式控制，只有二阶导需另加 \(C{\bf1}_{r<1}/r\)。
\[
     C w_T(z),\qquad
     w_T(z)=
       \begin{cases}
         (1+|z|)^{-1},& |z|\le T,\\
         T/(1+|z|)^2,& |z|>T .
       \end{cases}                                                         \tag{7}
\]
近零由 \((\cos r-e^{-r})/r\) 的径向展开可知，一阶导有界，弱二阶导无点质量。其余 \(r\ge1,\ |z|\le T\) 直接求导即可。远段 \(|z|>T\) 上，\(r-|z|=|x|^2/(r+|z|)\) 及至二阶导数均为 \(O(T/|z|)\)。因此
\((\cos r-\cos z)/r\) 及至二阶导均为 \(O(T/|z|^2)\)，可将余弦差写成 \(r-|z|\) 乘一个正弦平均。另有
\[
 \frac1r-\frac1{\sqrt{T^2+z^2}}
 =\frac{T^2-|x|^2}{r\sqrt{T^2+z^2}\,(r+\sqrt{T^2+z^2})}.
\]
右侧及至二阶导为 \(O(T^2/|z|^3)\)，在远段已足够。指数衰减项直接吸收。

在 \(\langle q,R*q\rangle\) 两侧用 (6) 分部积分。支撑位于 \(\Omega_j,\Omega_l\) 的两输入，其纵坐标差在 \(j-l\) 的六邻域内。令 \(W_m=\sup_{|z-m|\le6}w_T(z)\)，则 \(\sum_m W_m\le C\log(2+T)\)。故 (7) 所控部分按离散 Young 不等式至多
\[
              C\eta\sum_{j,l}W_{j-l}n_j n_l
                        \le C\eta\log B\, N^2 .
\]
对二阶奇性，固定 \(0<\tau<1\)。在 \(\tau\le r<1\) 内仍可用两侧的一范数，只有 \(|j-l|\le7\) 的项，至多 \(C\eta\tau^{-1}N^2\)。在 \(r<\tau\) 内，二阶导只用在两个 \(A_1\) 之间，以三维 Young 不等式和 \(\|{\bf1}_{r<\tau}/r\|_1=2\pi\tau^2\) 得到 \(C\tau^2 N^2\)。这里在估计已求出的导数时分区，不对分区指标求导。双侧分部积分可先将核在两个有界支撑的差集附近作紧支截断，再取光滑逼近。该核的至二阶弱导均局部可积，故卷积从紧支 \(H^{-1}\) 到局部 \(H^1\) 连续，见第 321 轮 §1。逼近仅用于确定配对恒等式。

先选小 \(\tau\)，再选绝对小的 \(c_0\) 和 \(\eta\) 上界，可得 \(|\langle q,R*q\rangle|\le N^2/2\)。实偶核 \(\Im\Phi\) 的二次配对为实数，对 \(\Re\langle q,\Phi*q\rangle\) 没有贡献。补零的总场满足 \(U=p-\Phi*q\)，在 \(\Gamma\) 上有 \(\Phi*q=p\)，故
\[
     F=\Re\langle q,\Phi*q\rangle
         \ge N^2/2+\langle q,K_T*q\rangle .
\]
另一方面，用 (6) 对 \(e^{-id\cdot y}\) 配对给 \(F\le C\sqrt\eta\sum n_j\le C\sqrt{\eta L}\,N\)，证明 (2)。这部分未用 \(\eta\log L\) 的限制。

对 (3)，将 \(\chi\) 在 \([0,1]\) 两端各按端点值作常值延拓。得到有界 Lipschitz 测试，配对可先在紧集上磨光或直接用一阶弱导数。与源分解的支撑相遇且测试不恒为零的片至多 \(C(1+\epsilon L)\) 个。只对这些片应用 (6)，再用 Cauchy 和 (2)，左侧至多
\[
     C(\|\chi\|_\infty+L^{-1}\|\chi'\|_\infty)
                \sqrt{\eta(1+\epsilon L)}\,N .
\]
代入 \(N\) 的上界即得 (3)。

## 4　从局部场能量得到全壁总变差

置 \(V_j=\operatorname{supp}\xi_j,\ V=\bigcup_j V_j\)，有 \(|V_j|\le C\eta^3\)。先估计 \(U\) 及其一阶弱导在 \(V\) 上的二范数。入射项代价至多 \(C\eta^{3/2}\sqrt L\)，\(Y_0*q\) 的代价至多 \(N\)。对于
\[
                         W=(\Phi-Y_0)*q ,
\]
核及至二阶导可用 \(C/(1+|z|)\) 控制，仍仅对二阶导另加 \(C{\bf1}_{r<1}/r\)。这是未减去 \(K_T\) 时的直接绝对值估计，虚部 \(\sin r/r\) 在零也光滑。仅在输入侧使用 (6)。二阶奇项只乘 \(A_1\)，全空间二范数代价至多 \(C N\)，由三维 Young 不等式得出。具体可把每个二阶导在 \(r<1\) 的部分全归入此项，其余部分与一、零阶导使用纵向界。

对输出 \(X\in V_j\)，纵向界所控部分的场和梯度逐点至多
\[
                      C\sqrt\eta\sum_l\frac{n_l}{1+|j-l|} .
\]
故其在 \(V_j\) 上的二范数至多 \(C\eta^2\sum_l n_l/(1+|j-l|)\)。以平方求和，离散核只需 \(|j-l|\le L+3\)，其一范数为 \(O(\log(2+L))\)。从而
\[
   \|U\|_{L^2(V)}+\|\nabla U\|_{L^2(V)}
          \le C\left[\eta^{3/2}\sqrt L+
                        (1+\eta^2\log(2+L))N\right]
          \le C_P\sqrt{\eta L}.                                             \tag{8}
\]
最后一步甚至只需 \(\eta^2\log(2+L)\) 有固定上界。

由第 28 轮的补零 Kato 正号，\((\Delta+1)|U|\ge |q|\) 作为测度成立。用非负的 \(\xi\) 测试，因在整张壁上等于一，有
\[
    \|q\|_{\rm TV}
        \le\int_V (\xi |U|-\nabla\xi\cdot\nabla |U|)
        \le C\sqrt{\eta L}\,(\|U\|_{L^2(V)}+\|\nabla U\|_{L^2(V)}).
\]
结合 (8) 即得 (4)。这一步无需单层势跳跃的统一边界正则性。整个引理只约束真实单件的源量和实部，不给出同测对的存在或原题全称证明。项目内纸笔推导，未作完整 PDE 形式化或外部同行评审。
