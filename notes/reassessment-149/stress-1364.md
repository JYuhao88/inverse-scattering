# 第 1364 轮　任意内件的球面能量与两侧严格谱窗

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1363 球外横向应力](source-1363.md) · [1363 角窗](window-1363.md) · [642 真束光学截断](scale-642.md) · [1309 严格上根](window-1309.md)

## 一　几何结论

将内件的一个包围球缩放为单位球，故以下 k 是无量纲波数。只要 \(\bar I\subset B_1\)，不要求星形、内壁法向符号、谱隙或任何统一正则性。设
\[
       U=P+V,\qquad P=e^{ikd\cdot x},\qquad
       V(rn)=r^{-1}e^{ikr}A(n)+O(r^{-2})
\]
是 I 的真实单次散射，原点平移带来的入射常相已去掉。取一个 \(R>1\)。假设同测将给出
\[
                  \|V\|_{S_R}\ge m,\qquad
                     m>(1-R^{-2})^{-1/4}.                         \tag{1}
\]
所有面积、体积积分均乘 \(1/(4\pi)\)，特别是球面范数含半径因子，即 \(\|V\|_{S_R}^2=R^2\int_{S^2}|V(Rn)|^2\,dn/(4\pi)\)。

下列方法可只用固定对的几何给 m。取[角窗稿式 (2)](window-1363.md)中 \(a=R\)，选合法角集 E 和半径 b，选点须是 I 的外域中可由同测推出 \(U=0\) 的点。以该稿的 M 取
\[
                  m^2=\int_E b^2(1-M)\,\frac{dn}{4\pi}.             \tag{2}
\]
由该稿式 (3) 即得 (1) 第一项。只需这一片，别处可以折回。以下两个充分例子都适用于严格嵌套。

* 若 O 是正径向图 \(b\ge2\)，\(\gamma=n\cdot\nu_O>0\)，\(\sqrt{1-\gamma^2}\le1-1/b\)，则可固定 \(R=\sqrt2,\ E=S^2,\ m=\sqrt2\)。这是[球外横向应力稿](source-1363.md)的外壁倾角条件，不要求该稿的压力比较。确实角窗的斜率条件为 \(\sqrt{1-\gamma^2}\le 1-R^2/b^2\)，由 \(b\ge2\) 成立。等价地 \(|\nabla_S\Theta(b)|\le1\)，沿大圆弧积分即有两点条件。由 \(M\le1/2\) 得所列 m。
* 对任一 \(B>\sqrt{(1+\sqrt5)/2}\)，可取 O 为充分靠近半径 B 球面的任意 \(C^1\) 小光滑径向扰动。因为 \(B>(1-B^{-2})^{-1/4}\)，先固定 \(1<R<B\) 使严格余量仍在，再令扰动足够小，(2) 右端趋于 \(B^2\)。同样对整个小邻域可固定 m。无需对二阶以上导数、对称性或凸性作要求。

在 \(D_t=B_t\setminus\bar I\) 取两套 Laplace 谱，内壁一律 Dirichlet，球面分别为 Dirichlet 与 Neumann，记 \(\sigma_D(t),\sigma_N(t)\)。

**结论。** 给定 (1) 的 \(R,m\)。有只依赖它们的 \(1<t_0<t_1<R,\ k_0,c>0\)，使对每个 \(k\ge k_0\)，同测必迫使对**每个** \(t\in[t_0,t_1]\) 同时成立
\[
 \boxed{\quad
 \begin{aligned}
   \sigma_D(t)&\cap (k^2,k^2+e^{-ck}]\ne\varnothing,\\
   \sigma_N(t)&\cap [k^2-e^{-ck},k^2)\ne\varnothing .
 \end{aligned}\quad}                                               \tag{3}
\]
即使 \(k^2\) 本身是根，也不能充当所需的根。无需预先固定 I 的形状，方向 d 也任意。两套根不要求有相同的序号。只要一个辅助半径的一侧失败，就排除该束同测。**第二至四节给出单个有限 k 可直接代入的版本**，不依赖未知的 \(k_0,c\)。

出发点是把[1363](source-1363.md)要求的内壁压力符号换成真实球面能量。先由光学定理迫使在每个所用小球上大幅度且以高角阶为主。因球内留有一段无源带，高角阶 Cauchy 数据可以从人工球面向内作指数衰减提升。在 Dirichlet 和 Neumann 两种提升中，实际球面负能量留下相反的符号，因而得到严格的两侧窗。只截断体场构造近似本征函数一般不保留这两个符号。

## 二　有限波数的角阶检验

用单位球概率测度下的正交球谐分层，记 \(A_\ell\) 为第 \(\ell\) 层，\(p=\|A\|_{S^2}\)。设
\[
 G_\ell(x)=x^2|h_\ell^{(1)}(x)|^2
        =\sum_{j=0}^{\ell}c_{\ell j}x^{-2j},\quad c_{\ell0}=1,\quad
 \frac{c_{\ell,j+1}}{c_{\ell j}}
   =\frac{2j+1}{2j+2}\{\ell(\ell+1)-j(j+1)\}.
\]
展开和递推见[1307 第二节](order-1307.md)，也可由径向解 y 满足 \(y''+(1-\ell(\ell+1)/x^2)y=0\) 后对 \(|y|^2\) 取三阶方程得到。各系数非负，\(G_\ell\) 随 \(\ell\) 不减。出射分离变量及该归一化下的光学公式给
\[
           \|V\|_{S_s}^2=\sum_\ell G_\ell(ks)\|A_\ell\|^2,\qquad
                       k p^2=\Im A(d) .                             \tag{4}
\]
第二式来自真实 Dirichlet 问题，不能对任一出射波使用。

固定 \(1<t<R\)，取非负整数 N。设
\[
 \begin{gathered}
 X=\|V\|_{S_t},\qquad C=(N+1)/k,\qquad D=\sqrt{G_N(kR)},\\
 J_*=\left(\sum_{\ell>N}\frac{2\ell+1}{G_\ell(kt)}\right)^{1/2},
 \qquad B_*=\sup_{\ell>N}
               \sqrt{\frac{G_\ell(kR)}{G_\ell(kt)}} .
 \end{gathered}
\]
其中两个尾量都可用上界。球谐加法公式与 Cauchy 给 \(kp^2\le(N+1)p+J_* X\)，因而
\[
          p\le C+\sqrt{J_*X/k},\qquad
       m\le D C+D\sqrt{J_*X/k}+ B_* X .                             \tag{5}
\]
末式分别对 (4) 的低阶与高阶取二范数上界。若 \(\delta=m-DC>0\)，则
\[
          X\ge X_*=
     \left(\frac{2\delta}{D\sqrt{J_*/k}+
                   \sqrt{D^2 J_*/k+4 B_*\delta}}\right)^2.          \tag{6}
\]
尾量核算也可完全有限化。对 \(\ell\) 充分大，
\[
 \frac1{G_\ell(kt)}
       \le\frac{(kt)^{2\ell}}{((2\ell-1)!!)^2},\qquad
 \frac{G_\ell(kR)}{G_\ell(kt)}
       \le(t/R)^{2\ell}\exp(2(kR)^2/(\ell+1)).
\]
前式只留最高项；后式用 \(c_{\ell,j+1}/c_{\ell j}\ge(\ell-j)(\ell+1)/2\) 从最高项倒推分子。首个上界乘 \(2\ell+1\) 后的相邻比最终任意小，可用几何级数界。

另选整数 \(J\ge0\)，下标 lo 表示 \(\ell\le J\)，hi 为其余。记
\(h=U|_{S_t},\ H=\|h\|_{S_t},\ g=\partial_r U|_{S_t}\)。在 \(X_*>t\) 时，置
\[
 \begin{aligned}
 Y&=\frac{t+\sqrt{G_J(kt)}\left(C+\sqrt{J_*X_*/k}\right)}
                      {X_*-t},\\
 \lambda&=\frac{1+3kt}{X_*-t}.
 \end{aligned}                                                      \tag{7}
\]
则
\[
     H\ge X_*-t,\qquad
     \|h_{\rm lo}\|\le Y H,\qquad
     g=\Lambda h+q_t,\qquad \|q_t\|\le\lambda H .                    \tag{8}
\]
第一式用 \(\|P\|_{S_t}=t\)，第二式用 (4)(5) 和 \(X\mapsto(\alpha+\beta\sqrt X)/(X-t)\) 在 \(X>t\) 递减。这里 \(\Lambda\) 是向外径向的球外出射法导算子，
\(q_t=\partial_r P-\Lambda(P|_{S_t})\)。其乘子满足
\[
       -(\ell+1)/t\le\Re\Lambda_\ell\le-1/t,\qquad
                0<\Im\Lambda_\ell=k/G_\ell(kt)\le k.                \tag{9}
\]
实部由正系数多项式取对数导数，即 \(-1/t\) 减去 \(j/t\) 的加权均值，虚部由 Wronskian。故
\(\|\Lambda P\|\le(k+1/t)\|P\|+t^{-1}\|\nabla_S P\|\le 2kt+1\)，这里 \(\nabla_S\) 为单位球角导数，范数仍在 \(S_t\) 计算。加 \(\|\partial_rP\|\le kt\) 即证 (8)。特别地，令
\[
        \mathcal Q(u)=\int_{D_t}(|\nabla u|^2-k^2|u|^2)\,\frac{dx}{4\pi},
\]
有
\[
                   \mathcal Q(U)=\Re\langle g,h\rangle
                     \le -(1/t-\lambda)H^2 .                        \tag{10}
\]

## 三　从球面向内的两种提升

要求
\[
        \sigma=\sqrt{(J+1)(J+2)/t^2-k^2}>1/t,\qquad w=(t-1)/2 .
\]
设
\[
 \begin{aligned}
 A_0&=\max\left\{1,\frac{kt+J+2+t\lambda}{t\sigma-1}\right\},\\
 B_0&=Y+(1+t)\{(k+(J+1)/t)Y+\lambda\},\\
 C_0&=\sqrt{t-1}\,(A_0+B_0),\\
 E_0&=\sqrt{t-1}\left\{\frac{14}{w^2}A_0 e^{-\sigma w/2}
       +\left(\frac6{w^2}+\frac4w+J(J+1)+k^2\right) B_0\right\}.
 \end{aligned}                                                      \tag{11}
\]
分别构造 \(l_D,l_N\)，在 \(r\le1\) 为零，球面满足
\[
            l_D=h,\qquad \partial_r l_N=g .
\]
对任一提升 l 都有
\[
   \|l\|_2\le C_0 H,\qquad
   \|(-\Delta-k^2)l\|_2\le E_0 H,\qquad
                \mathcal Q(l)\ge -(t-1) k^2 B_0^2 H^2.               \tag{12}
\]

具体地，在第 \(\ell\) 层写提升为 \((t/r)\eta(r)u_\ell(r,n)\)，取 \(\eta=0\) 于 \(r\le1\)，在 \([1,1+w]\) 取 \(3s^2-2s^3,\ s=(r-1)/w\)，随后恒一。\(|\eta'|\le2/w,\ |\eta''|\le6/w^2\) 几乎处处。径向二范数积分恰为 \(dr\) 乘以在 \(S_t\) 上对 \(\eta u_\ell\) 的平方范数积分，算子变为
\(-\partial_{rr}+\ell(\ell+1)/r^2-k^2\)。

低阶分别令 \(u_\ell=h_\ell\) 和 \(u_\ell=(r-t)g_\ell\)，此处下标是迹的球谐层投影。由 (8)(9)，低阶整组的 \(u,u'\) 在每个半径的范数均至多 \(B_0H\)，二阶导数为零。故得 (11)(12) 各式中低阶部分。

高阶令 \(\sigma_\ell=\sqrt{\ell(\ell+1)/t^2-k^2}\)，取
\[
   y_\ell''=(\ell(\ell+1)/r^2-k^2)y_\ell,\qquad
           y_\ell(1)=0,\quad y_\ell(t)=1 .
\]
一维最大值原理给 \(0\le y_\ell(r)\le e^{-\sigma_\ell(t-r)}\)，从而
\(y_\ell'(t)\ge\sigma_\ell\)。又 y 非减且凸，故在 \([1,1+w]\)
\[
                    0\le y_\ell'\le (2/w)e^{-\sigma w/2}
\]
可由长 \(w/2\) 的前向差商得到。两种提升分别取
\[
      u_\ell=y_\ell h_\ell,\qquad
      u_\ell=y_\ell\,g_\ell/(y_\ell'(t)-1/t).
\]
由 (9)，高阶整组乘 y 之前的系数范数都至多 \(A_0H\)。确实
\((t\sigma_\ell-1)/(\ell+1)\) 随 \(\ell\) 不减，因为
\(\ell/(\ell+1)-(kt)^2/(\ell+1)^2\) 递增。再用 (8) 控制 \(q_t\) 即可。高阶未截断部分解精确方程，误差只含 \(-\eta''y_\ell-2\eta'y_\ell'\)，给出 \(14 w^{-2} e^{-\sigma w/2}\) 界。高阶角梯度能量已大于 \(k^2\) 乘质量，故其 \(\mathcal Q\) 非负。所有计算可按层截断后相加，迹在 \(S_t\) 光滑，\(y_\ell''\) 由方程至多按角阶平方增长，\(y_\ell'\) 也至多多项式增长，接合处 \(\eta,\eta'\) 连续。故提升属于 \(H^2\) 且无额外的分布面荷。这证完 (12)。

## 四　严格的上下谱窗

给定固定对与 k，按第二、三节取参数。只要 \(\delta>0,\ X_*>t,\ \sigma>1/t\)，并且
\[
       b_0=\frac1t-\lambda-(t-1)k^2B_0^2-2C_0 E_0>0 ,              \tag{13}
\]
则 (3) 中两处 \(e^{-ck}\) 均可换成**显式** \(E_0^2/b_0\)，不要求 k 超过渐近门槛。

证明记 \(f=(-\Delta-k^2)l\)。对 \(v_D=U-l_D\)，由 \(U\) 的方程和 \(v_D\) 的零迹，
\[
          \mathcal Q(v_D)=\mathcal Q(l_D)-\mathcal Q(U)
                                              \ge b_0H^2.
\]
对 \(v_N=U-l_N\)，球面上 \(\partial_r v_N=0\)。利用
\(\Re\langle g,l_N\rangle=\mathcal Q(l_N)-\Re(f,l_N)\) 得
\[
           \mathcal Q(v_N)=\mathcal Q(U)-\mathcal Q(l_N)
                                     +2\Re(f,l_N)\le-b_0H^2 .
\]
两式均只用到 (10)(12)。分别在对应的自伴算子 \(T_D,T_N\) 下有
\((T-k^2)v=-f\)。因此对每个本征值 \(\lambda_j\ne k^2\)，展开系数为
\(-(f,\phi_j)/(\lambda_j-k^2)\)，使用第一槽线性内积。等根部分对 \(\mathcal Q\) 无贡献。于是
\[
               \mathcal Q(v)=
             \sum_{\lambda_j\ne k^2}\frac{|(f,\phi_j)|^2}{\lambda_j-k^2}.
\]
正号须由严格上根给出，负号须由严格下根给出。由 \(\|f\|^2\le E_0^2H^2\) 即得两个窗。此处只取球内物理场，未假设球面上有零迹，也未把球外出射算子当作实自伴算子。

## 五　几何常数如何给出统一指数

固定 (1) 的 \(R,m\)。由严格余量，选
\[
       1<\rho<R,\qquad
              \rho(1-\rho^2/R^2)^{-1/4}<m,\qquad
                    1<t_0<t_1<\rho.
\]
取 \(N=\lfloor \rho k\rfloor\)。由正系数递推，
\[
            G_N(kR)\longrightarrow (1-\rho^2/R^2)^{-1/2}.
\]
确实固定 j 的项趋于 \(\binom{2j}j(\rho/R)^{2j}/4^j\)，且相邻比至多 \(N(N+1)/(kR)^2\)，最终一致离一。故 \(\delta\) 一致为正。

对 \(\ell>N\)，有 \(\ell/(kt)>\rho/t_1>1\)。于是存在 \(\eta>0,\ b>1\)，使 \(0\le j\le\eta\ell\) 时
\[
        \{\ell(\ell+1)-j(j+1)\}/(kt)^2\ge b .
\]
把递推中余下的 \((2j+1)/(2j+2)\) 连乘至 p 项，乘积为 \(\binom{2p}p/4^p\ge1/(2p+1)\)。因此取 \(p=\lfloor\eta\ell\rfloor\)，\(G_\ell(kt)\ge b^p/(2p+1)\)。又将 j 求和在 \(p/2\) 分开。分子 \(G_\ell(kR)\) 中 \(j\le p/2\) 的每项至多为分母第 p 项的 \((2p+1)b^{-p/2}\) 倍，后半各项至多为分母对应项的 \((t_1/R)^p\) 倍。于是存在 \(c_1>0\) 使
\[
                    J_*+B_*\le e^{-c_1 k}
\]
对全部充分大 k 和整个 t 区间成立。由 (6)，\(X_*\ge e^{c_2 k}\)，其中 \(c_2>0\)。

最后取 \(J=\lfloor(t+\epsilon)k\rfloor\)，固定小 \(\epsilon>0\)。递推中相邻比至多 \(J(J+1)/(kt)^2\)，故 \(\sqrt{G_J(kt)}\le\sqrt{J+1}\exp(C\epsilon k+C)\)，C 可独立于小 \(\epsilon\) 和 t。先将 \(\epsilon\) 选小，由 (7) 可知 \(Y,\lambda\) 一致指数小。此时 \(\sigma\ge c_3 k\)，\(w\ge(t_0-1)/2\)，所以 (11) 的 \(A_0,C_0\) 一致有界，\(B_0,E_0\) 一致指数小。(13) 成立，第四节给 (3)。

## 六　可变 Robin 条件及只依赖内件的覆盖

**球面参数也可变化。** (3) 的第二行同时适用于球面上
\(\partial_r u+\beta u=0\) 的每个实常数 \(0\le\beta\le c_4 k\)，只需重选统一的指数和高频门槛。这里 \(c_4>0\) 也只依赖 \(R,m\)。

事实上，对 \(\ell>J=\lfloor(t+\epsilon)k\rfloor\)，第五节中第 p 项压住前半段的论证可原样用在 \(G_\ell(kt)\) 内部，因为 \(\ell/(kt)>1+\epsilon/t_1\)。取适当固定小 \(\eta'>0\)，令 \(p=\lfloor\eta'\ell\rfloor\)，则 \(j<p/2\) 各项之和至多占 \(G_\ell(kt)\) 的一半。故 (9) 中 j 的加权均值至少为 \(p/4\)，有
\(\Re\Lambda_\ell\le-c_5 k\) 对高阶一致成立。由 (8) 及低阶比例 Y 的指数小，
\[
     \mathcal Q_\beta(U):=\mathcal Q(U)+\beta\|h\|^2
                                     \le -c_5 k H^2/2
\]
对 \(0\le\beta\le c_5 k/4\) 和充分大 k 成立。

第三节中 Neumann 提升的低阶改取 \((r-t)(g_\ell+\beta h_\ell)\)，高阶改取
\[
     y_\ell(r)\,(g_\ell+\beta h_\ell)/(y_\ell'(t)-1/t+\beta).
\]
这样 \(v=U-l\) 满足球面齐次 Robin 条件。低阶系数仍指数小，高阶系数除以 H 后仍一致有界。于是 \(\|f\|/H\) 指数小，\(\|l\|/H\) 有界，且 \(\mathcal Q_\beta(l)\ge-e^{-c_6k}H^2\) 对某 \(c_6>0\) 成立。第四节 Neumann 恒等式对 \(\mathcal Q_\beta\) 同样成立，因为分部产生的球面荷均改为 \(g+\beta h\)。其负号给所称严格下根。

**波数覆盖。** 固定任意一个 I 和允许的一个 t。对 \(K\ge k_0\) 足够大，给定 (1) 的 \(R,m\)，所有可能同测的 \(K\le k\le K+1\)，即使方向、对手和所选角片均随 k 改变，也被只用 \(\sigma_D(t)\) 的一组显式区间覆盖。对每个 \(K^2<\lambda_j\le (K+1)^2+e^{-cK}\) 取
\[
              [\sqrt{\lambda_j-e^{-cK}},\sqrt{\lambda_j}) .
\]
由 (3) 足够。总长度至多 \(C K^2 e^{-cK}\)，因为按补零极小极大原理，Dirichlet 根数不超过固定包围立方体在相同上限下的 \(O(K^3)\)，每个区间长至多 \(e^{-cK}/K\)。此界对 I 一致，但区间位置依赖 I。还可与每个允许半径及 Robin 参数给出的反向覆盖取交。

**范围和区别。** [642](scale-642.md) 已用光学截断给形状依赖的远距界，[1309](window-1309.md) 在固定无量纲频带由球迹放大给严格上根。[1363](source-1363.md) 的内壁符号成立时可在其范围内直接排除，不需要任何谱检验。本稿对 I 没有法向或拓扑条件，代价是只能在任一单侧谱窗为空时判否。没有证明两窗不能同时命中，没有把两套根视为两个不同 Dirichlet 模，也没有判定任意固定同测对。
