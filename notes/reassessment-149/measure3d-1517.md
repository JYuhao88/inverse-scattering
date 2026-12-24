# 第 1517 轮　非旋转三维正测度势与真实场界

[二维引理和静态解](static-1517.md) · [1516 静态角判据](arbitrary-1516.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

纸笔候选，需独立逆查。本稿不要求物体或极限有任何旋转对称。得到一种三维正测度势的开集唯一延拓，适用于任一开球内均不形有界、甚至一维 Morrey 商无界的某些势。仅假设正势局部有限的全称命题仍未解决。物理推论只需一件真实散射体，不需要预给远幅界或存在同测对手。

## 一　判据

设 \(\Omega\subset\mathbb R^3\) 连通开，\(\mu\ge0\) 为局部有限测度，不荷 Sobolev \(H^1\) 容量零集。若对每个点都有相对紧球邻域 B 使
\[
 \liminf_{\tau\to\infty} \mathcal D_B(\tau) < \epsilon_*,
 \qquad
 \mathcal D_B(\tau)=
    \sup_{x\in B}\int_B\frac{\tau}{(1+\tau|x-y|)^{3/2}}\,d\mu(y),    \tag{1}
\]
其中 \(\epsilon_*>0\) 为足够小的绝对常数，则下列实方程有开集唯一延拓
\[
  -\Delta u=q u-\widehat u\,\mu,\qquad
  q\in L^\infty_{\rm loc},\quad
  u\in H^1_{\rm loc}\cap L^\infty_{\rm loc},\quad
  |\widehat u|\mu\in H^{-1}_{\rm loc}.                               \tag{2}
\]
帽为 Sobolev 代表。最后一条只约束该解诱导的荷，在静态极限中自动成立。复值解分实虚部即可。条件 (1) 只看一列尺度，各点可选不同列。若局部 \(\sup_x \mu(B_r(x))/r\to0\)，则 (1) 左边为零，按 \(r=\tau^{-1},2\tau^{-1},\ldots\) 分层，依次有 \(2^{-j/2}\) 的权重。第五节给出不满足上述 Morrey 界的例子。

关键是只取带权 Newton 核对实源荷的二次型下界。用正定核去掉近对角奇性，再靠两个传播方向抵消远离对角的一维尾。取绝对值或只看单向核都会失去所需估计。

## 二　带权核的两个界

令 \(t=x_3-y_3\)，\(\rho=|x'-y'|\)，\(D=(t^2+\rho^2)^{1/2}\)。定义
\[
 G_\tau(t,\rho)=e^{\tau t}\left(\frac1D-
            \int_0^\tau e^{-st}J_0(s\rho)\,ds\right),\qquad
 H_\tau=\tfrac12(G_\tau(t,\rho)+G_\tau(-t,\rho)).
\]
对 \(D>0,\tau>0\) 证明
\[
 |G_\tau|\le C/D,\qquad
 \left|H_\tau-\frac{e^{-\tau D}}D\right|
      \le C\frac{\tau}{(1+\tau D)^{3/2}} .                           \tag{3}
\]
这里 \(J_0(v)=(2/\pi)\int_0^1 \cos(vs)(1-s^2)^{-1/2}ds\)。以此公式做 Laplace 积分，换 \(s=\sin\theta\) 后再以 \(\tan\theta\) 代换，得
\(\int_0^\infty e^{-a s}J_0(\rho s)\,ds=(a^2+\rho^2)^{-1/2}\) 对 \(a>0\) 成立。故 \(a=|t|>0\) 时
\[
 \begin{split}
 G_\tau(a,\rho)&=\int_0^\infty e^{-a s} J_0((\tau+s)\rho)\,ds,\\
 G_\tau(-a,\rho)&=\frac{e^{-\tau a}}D-
          \int_0^\tau e^{-a s} J_0((\tau-s)\rho)\,ds\\
    &=\frac{2e^{-\tau a}}D-
          \int_0^\infty e^{-a s} J_0((\tau-s)\rho)\,ds .
 \end{split}                                                       \tag{4}
\]
对 \(a\ge\rho\) 直接给 \(C/D\)。对 \(\rho\ge a\)，\(J_0\) 在任意实区间的积分一致有界。确实其从零积分到 T 等于
\((2/\pi)\int_0^1 \sin(Ts)/(s\sqrt{1-s^2})\,ds\)，减去正弦积分后余幅可积。于是 (4) 作分部积分给 \(C/\rho\)。

若 \(\tau D\le2\)，(3) 第二式直接由定义，两个 Coulomb 项的系数差为 \(\cosh(\tau t)-e^{-\tau D}=O(\tau D)\)，余积分为 \(O(\tau)\)。以下设 \(\tau D>2\)，只须证明 \(|H_\tau|\le C\tau^{-1/2}D^{-3/2}\)。将 (4) 第一式和末式平均，用 \(J_0\) 的积分公式得
\[
 H_\tau=\frac{e^{-\tau a}}D-
    \frac2\pi\int_0^1\sin(\tau\rho v)\,
          \frac{\rho v}{a^2+\rho^2v^2}\frac{dv}{\sqrt{1-v^2}} .       \tag{5}
\]
当 \(a\ge\rho\)，积分至多
\(C(\rho/a^2)(1+\tau\rho)^{-1/2}\)。这是因为抽出 \(\rho/a^2\) 后余幅为一致 \(C^1\) 函数乘 \((1-v)^{-1/2}\)。频率 \(T=\tau\rho\ge2\) 时最后 \(1/T\) 的区间直接积分，之前分部一次即可。此界至多 \(C\tau^{-1/2}a^{-3/2}\)，首项指数衰减。

当 \(\rho\ge a>0\)，令 \(b=a/\rho\)，\(T=\tau\rho>1\)。从 (5) 的积分项中减去
\[
 \frac{2}{\pi\rho}\int_0^\infty\sin(Tv)\frac{v}{b^2+v^2}\,dv
               =e^{-\tau a}/\rho .
\]
上式可对指数函数在上半平面取留数。它与首项之差至多 \(C e^{-Tb} b^2/\rho\le C/(\rho T^2)\)。在 \([0,1/2]\) 上，余幅
\[
           \frac{v}{b^2+v^2}\big((1-v^2)^{-1/2}-1\big)
\]
为 \(O(v)\) 且导数一致有界，故积分为 \(O(1/T)\)。在 \([1/2,1]\) 上保留的根号项用前述端点分部给 \(O(1/\sqrt T)\)，减去的 \([1/2,\infty)\) 一项有一致有界变差，给 \(O(1/T)\)。恢复 \(1/\rho\) 即得 (3)。\(a=0,\rho>0\) 用原始有限区间表达式的连续性。

## 三　二次型估计与局部传播

先在单位尺度考虑紧支 \(f\in H^1\cap L^\infty\)，所有源荷在某直径至多 2 的球 E 内，满足
\[
       -\Delta f=\sigma=-\widehat f\,\mu+r\,dx,\quad
       r\in L^2(E),\quad |\widehat f|\mu\in H^{-1},\quad \mu(E)\le1 .
\]
这里 \(\mu\) 已限制到 E。对 \(F=e^{\tau x_3}f,\ R=e^{\tau x_3}r,\ d\beta=e^{\tau x_3}d\sigma\)，有
\[
   4\pi F(x)=\int G_\tau(x_3-y_3,|x'-y'|)\,d\beta(y).               \tag{6}
\]
确实 Newton 表达式对紧支 f 精确成立。扣除项对 y 为整调和函数，例如
\(e^{s y_3}J_0(s|x'-y'|)\) 是横向平面波乘垂直指数后取圆平均。与 \(-\Delta f\) 配对为零。等式用于体积分和对 \(\beta\) 的配对均成立。说明后一项的细节，紧支正测度 \(|\beta|\) 属于 \(H^{-1}\)，故其 Newton 能量有限。可见于 Fourier 空间，高频由 \(H^{-1}\) 控制，低频由总质量及三维 \(|\xi|^{-2}\) 局部可积控制。以光滑径向概率帽卷积逼近时 Coulomb 核的径向平均不超过原核，故能量有限性和双积分配对可先做光滑近似再由 Fatou 及支配收敛得出。乘光滑权在定紧集上不改变此论证。Sobolev 配对与帽值积分一致，因正荷的 \(H^{-1}\) 性给绝对值的一范数迹界。

记 \(A=\|\widehat F\|_{L^2(\mu)},\ B_0=\|F\|_{L^2(E)},\ C_0=\|R\|_2\)。由 (3) 第一式和
\(\sup_y\int_E |x-y|^{-2}dx\le C\)，Hilbert–Schmidt 估计给
\[
                        B_0\le C(A+C_0).                            \tag{7}
\]
这里只需输出到体积测度，不从 \(L^2(\mu)\) 估到自身。将 (6) 对 \(\beta\) 配对并交换两个变量，有
\[
 4\pi\left(-A^2+\int F R\,dx\right)
         =\iint H_\tau(x-y)\,d\beta(x)d\beta(y)
         \ge-C\big(\mathcal D_E(\tau)+C/\sqrt\tau\big)(A^2+C_0^2).   \tag{8}
\]
证明下界时，\(e^{-\tau D}/D\) 是正定核，Fourier 乘子为 \(4\pi/(|\xi|^2+\tau^2)\)。余核用 (3) 第二式，对 \(\mu+\mathbf1_E dx\) 作 Schur 估计，体积部分积分至多 \(C/\sqrt\tau\) 对 \(\tau\ge1\) 成立。因 \(\beta=-\widehat F\mu+Rdx\)，相对该和测度的密度二范数平方至多 \(A^2+C_0^2\)，即使二者不互奇异也成立。正势的符号恰用于 (8) 左边的负平方。

当 \(\mathcal D_E(\tau)\) 足够小且 \(\tau\) 足够大，由 (7)、(8) 吸收得到绝对常数界
\[
                         A+B_0\le C C_0 .                            \tag{9}
\]
若 \(r=q f+\xi\)，\(\|q\|_\infty\) 足够小，右端可换成 \(C'\|e^{\tau x_3}\xi\|_2\)。

现在从 (9) 推开集唯一延拓。若最大零开集有内部边界点，在它附近固定一个满足 (1) 的球 B。取零开集中的中心 c，令 h 为 c 到非零本质支集的距离，且 \(B(c,4h)\subset B\)，h 任意小。先将球缩放为单位，再绕 c 作 Kelvin 反演，转动使某相切点映至 \(p=e_3\)。记 \(x=c+h y/|y|^2,\ v(y)=|y|^{-1}u(x)\)，省略该正交变换。于是 v 在 \(B_{1/4}(p)\) 内支于 \(|y|\le1\)，p 属于其本质支集。新方程仍为 (2)，系数成为 \(h^2|y|^{-4}q(x)\)，测度为
\[
               d\mu'(y)=h^{-1}|y|^2\,d(x\mapsto y)_*\mu(y).
\]
公式由 Kelvin 恒等式及 Jacobian 得到，也可先按测试验证。帽与局部 \(H^{-1}\) 条件由此光滑微分同胚保留。对 \(E=B_{1/4}(p)\)，
\[
                    \mathcal D'_E(\tau)\le C\mathcal D_B(\tau/h) .   \tag{10}
\]
这是 \(|x(y)-x(z)|=h|y-z|/(|y||z|)\) 的直接结果。

此处 \(\mu'(E)\) 可能大于一。固定 c、h 后可将 E 换为 \(B_\delta(p)\) 使 \(\mu'(E)\le1\)，因点容量零。式 (9) 对直径小于 2 的球有统一常数。先取 h 使变换后的有界系数足够小，后取 \(\delta\)。以光滑帽 \(\chi\) 支于 E，在 \(B_{\delta/2}(p)\) 为一，置 \(f=\chi v\)。新右项余量 \(\xi=-2\nabla\chi\cdot\nabla v-v\Delta\chi\) 支于
\[
        |y|\le1,\quad |y-p|\ge\delta/2,\quad
        y_3\le1-\delta^2/8 .
\]
故由 (1)、(9)、(10) 在某列 \(\tau\to\infty\) 上，
\[
  \|e^{\tau y_3}\chi v\|_2\le C e^{\tau(1-\delta^2/8)}\|\xi\|_2 .
\]
这使 v 在 p 的一个邻域内为零，与相切矛盾。证明只需沿该列，不需把极限下确界换成上确界。

## 四　真实单件的场界和同测传递

取任意合法光滑物体列 \(I_j\subset B_b\)，无需关于内外球、曲率或材料容量的一致条件。真实入射为 \(k_j\to k>0\) 的单位平面波，方向任意。固定 \(L>b+6\)，记球内补零总场为 \(U_j\)。若 \(\|U_j\|_{L^2(B_L)}=M_j\to\infty\)，则下述必要条件成立。

如 [static-1517 第二节](static-1517.md) 抽取静态逆 \(T_j\to T\)，\(Y=T1\)，\(\lambda=1+\Delta Y-Y\)，\(\nu=\lambda/\widehat Y\)。不要求 Y 旋转。令
\[
 \mathcal O=\bigcup\{B\Subset B_L:\ B\text{ 是开球},\
                 \nu(B)<\infty,\quad
                 \liminf_{\tau\to\infty}\mathcal D_B^\nu(\tau)
                              <\epsilon_*\},\qquad
 K_*=B_L\setminus\mathcal O .
\]
则 \(K_*\subset\bar B_b\) 紧。其填充体 \(A_*\) 是 \(K_*\) 与补集的所有有界分量之并。必有非零 \(W\in H^1_0(B_L)\) 满足
\[
 \operatorname{supp}W\subset A_*,\quad |W|\le C Y,\quad
 \|\nabla W\|_2^2\le k^2\|W\|_2^2,\qquad TW=(1+k^2)^{-1}W .         \tag{11}
\]
故 \(A_*\) 的某个连通分量与 \(\{Y>0\}\) 的交至少有半径 \(\pi/k\) 的球体积，证明同 [static-1517 第五节](static-1517.md)。若 \(K_*\) 空，或它不分割空间且 \(Y=0\) 几乎处处于其上，或上述体积条件失败，就得到真实场有界。对每个静态子极限均排除 (11) 即得全列有界。

**证明。** 将 \(U_j\) 按 \(M_j\) 归一。先指出不需预先控制散射远幅。取 \(b+1<r_0<b+2\)，归一化场在其附近依内估计有一致的各阶界，取光滑收敛子列。在该球外归一化入射趋零，出射修正由球面 Cauchy 数据经 Green 表示，在球外的紧环上光滑收敛到出射解。又对每个 j，真实 Dirichlet 条件及实波数给
\(\Im\int_{|x|=r_0}\overline{U_j}\partial_r U_j\,dS=0\)。
归一后传到极限。出射极限的虚通量为 k 乘远幅二范数平方，故由 Rellich 必为零。外环上的内部正则性及唯一延拓使整个 \(b<|x|<L\) 上的归一场趋零。更确切地，对 \(r_0+\eta\le|x|\le L\) 直接用 Green 表示得到一致收敛，故没有 L 球面层的质量遗漏。

内部取帽后以归一场自身乘帽平方作测试，Dirichlet 补零和 Caccioppoli 给任何相对紧子球上一致 \(H^1\) 界。故有局部弱一阶、整球强二范数极限 W，支于 \(\bar B_b\)，范数为一。取 \(\chi\) 在 \(B_{b+2}\) 为一，支于 \(B_{b+3}\)，交换子位于固定外环趋零，得
\[
 \chi U_j/M_j=T_j\big((1+k_j^2)\chi U_j/M_j+o_{L^2}(1)\big).
\]
静态能量等式和弱下半连续性给 (11) 的末两项。Kato 凸截断及次调和提升给 W 局部有界，因有紧支便在球内有界。渐近外球上无归一质量已单独证明，此处只需内部均值估计。

[static-1517 第二节](static-1517.md) 的交叉恒等式和测度结论完全不需转动性，遂有 \(|W|\le C Y\) 且在 \(\mathcal O\) 满足
\[
             -\Delta W=k^2 W-\widehat W\,\nu,\qquad
             |\widehat W|\nu\le C\lambda\in H^{-1}_{\rm loc}.
\]
在每个参与并集的球上，\(\nu\ll\lambda\) 不荷容量零集。由第一节至第三节，在 \(\mathcal O\) 含外环的分量上，W 必为零。即得 (11)。

**同测后果。** 若 \(I_j\Subset O_j\) 真同测，且仅对内件的上述静态极限排除 (11)，则两件的总场都一致局部有界于 \(L^2\) 及 \(H^1\)。事实上内场二范数有界后，同一固定球外的 Green 表示给 \(|U_j-p_j|\le C/|x|\) 的一致界。外件的真壁在内件真实零集内，故外件也在一个统一大球中。两场各自补零后，外件场是内件场在外件外域的限制再补零，二范数只会减小。一阶界同样由零迹及内估计给出。这里未要求外件紧族。

对一般相交或互不包含异对，受控侧的界仅直接传到无界公共外域，隐藏口袋中不能援用该等场。若两件均在固定球内且各自静态极限均排除 (11)，则逐件适用。单个固定合法光滑件本来就有正向适定性，所增内容是对完全自由退化列的统一场界，不能单凭它否定某一固定异对。

## 五　反查

**不形有界且每个小球内都不形有界的例子。** 在单位球取一列中心 \(x_n\)，使其每个尾都稠密。取 \(0<b_1<1/16,\ b_{n+1}=b_n^{16}\)，令 \(\mu_n\) 在 \(B_{b_n}(x_n)\) 内为常密度，总质量 \(m_n=b_n^{1/2}\)，并令 \(\mu=\sum_n\mu_n\)。这是有限非负 \(L^1\) 势。每个非空子球中都有无穷多个完整的小球。取其上为一、二倍球外为零的帽，一阶范数平方至多 \(C b_n\)，势能至少 \(b_n^{1/2}\)。所以连局部有限的相对形界也没有。用小球中心作 Newton 势测试也直接否定 Kato 条件，且 \(\mu(B_{b_n}(x_n))/b_n\to\infty\)。

然而对每个 n 取 \(\tau_n=b_n^{-4}\)。核至多 \(\tau^{-1/2}|x-y|^{-3/2}\)，对任意球的该幂核积分在同心时最大。因此
\[
 \sup_x\int\frac{\tau_n\,d\mu(y)}{(1+\tau_n|x-y|)^{3/2}}
 \le C\tau_n^{-1/2}\sum_{i\le n}m_i b_i^{-3/2}
                 +\tau_n\sum_{i>n}m_i
 \le C(b_n+b_n^4)\longrightarrow0 .
\]
同理可将每个球内的常密度换为球面上的均匀面积荷，因 \(|x-y|^{-3/2}\) 在二维球面上可积且缩放给同一上界。两种例子都允许 (1) 的传播。没有在此声称某个预指定势必由原题合法连通物体列实现。

**局部有限不自动给 (1)。** 另取稠密可数点 \(p_0,p_1,\dots\)，第 n 个球以 \(p_{v_2(n)}\) 为心，半径 \(2^{-4n}\)，质量 \(2^{-n}\)，常体密度。这里 \(v_2(n)\) 为整数 n 的 2 进赋值。任给子球 B，固定其中一点 \(p_j\)，指标 \(v_2(n)=j\) 的间距恒为 \(2^{j+1}\)。令 \(2^N\le\tau<2^{N+1}\)，大 N 时总有这种指标落在 \([N/2,3N/4]\) 中，故 \(\mathcal D_B(\tau)\ge c 2^{N/4}\)。这是一份对推理的反例，只证明条件不能由总质量推出。没有给出违反唯一延拓的正势。

**文献界限。** [Ruiz–Vega，1991，定理 1](https://mat.uab.cat/pubmat/fitxers/download/FileType%3Apdf/FolderName%3Av35%281%29/FileName%3A35191_15.pdf#page=2) 研究带小 Morrey 条件的微分不等式，主定理的解类为 \(H^2_{\rm loc}\)。[Koch–Tataru，Sharp counterexamples](https://math.berkeley.edu/~tataru/papers/counter.pdf#page=1) 的次临界 \(L^p\) 紧支解结论没有给出这里要求的正吸收符号。仅靠一般 \(L^1\) 反例不能推出原题静态正势也失败。本稿独立推演 (3)–(9)，没有引用普通加权二范数双向映射定理，也不判断文献首创性。
