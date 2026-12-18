# 第 786 轮　任意严格分离平面的局部场估计

[784](planes-784.md) · [785](sections-785.md) · [平面表述](slicemode-376.md) · [旧容量](separation-315.md)

## 一　哪一种去限制有意义

取真件 \(I\) 及任何同测件，仍用填充体 \(H\) 和指定入射 \(p\)。若允许使用 \(Q=\int_{\partial I}|q_I|/(4\pi)\)，任何正交平面投影都满足 \(|\pi H|\le4\pi Q^2\)。每条投影纤维的顶端在 \(\partial H\)，真散射场模为一，单层取绝对值后向平面投影只会减小分母。投影面积 \(A\) 上 \(1/|x-y|\) 的积分至多 \(2\sqrt{\pi A}\)，用同心圆盘比较即可。这一推论也来自 315，不能当成单球二范数的推广。

下面只读单件散射场 \(V\) 在外域一条窄带上的体积二范数。对平面 \(\Pi=\{e\cdot x=t\}\) 假设
\(\operatorname{dist}(\bar I,\Pi)=\delta>0\)，取朝向使 \(I\) 在下侧。令 \(A=|H\cap\Pi|,\ m=d\cdot e,\ D=\operatorname{diam} I\)。则对绝对常数 \(C_0\)
\[
 |m|^2 A
   \le \frac{C_0}{\delta}(1+D/\delta)^4(1+(k\delta)^{-1})^2
        \int_{\delta/16<\operatorname{dist}(x,I)<\delta/2}|V(x)|^2\,dx .  \tag{1}
\]
无包围球和频率下限，代价在窄缝处增长。当 \(k\delta\ge1\) 时常数不再随频率增长。若只用平面处的总荷绝对值则没有这里的相干抵消。这个判据并不自动优于 785 或总荷界。

## 二　分成小球后仍须一起分部积分

先设 \(V=\sum_j V_j\) 在平面附近，每项是球 \(B(c_j,R_j)\) 外出射解，平面在各球上方，\(t_j=t-e\cdot c_j\ge8R_j\)。记 \(M_j\) 为各球面平方积分，\(n_j=(x-c_j)/r_j,\ \mu_j=t_j/r_j,\ \alpha_j=1+1/(kR_j)\)。选 \(T\ge\max t_j\) 和距平面 \(T\) 的下侧中心 \(c\)，使 \(|c-c_j|\le2T\)。对 \(c\) 仍用 \(n,r,\mu=T/r\)。置
\[
                N=\sum_j\sqrt{T/t_j}\,\alpha_j\sqrt{M_j}.
\]
则 \(|m|^2 A\le C N^2\)。以下 \(C\) 都是绝对常数。

784 证明中 \(kR_j<1\) 时，截止能量中 \(k^2+4/R_j^2\le5 k^2\alpha_j^2\)。故 (1) 的两项导数估计可加 \(\alpha_j^2\)，而场本身的正权估计不变。设 \(\mathcal D_j=(ikr_j-1)V_j-r_j\partial_{r_j}V_j\)，则 785 §六给
\[
 \int_\Pi(\mu_j|\nabla_{S^2}V_j|^2+
             \mu_j^{-1}|\mathcal D_j|^2)\le C(kR_j\alpha_j)^2 M_j .
\]
角导数各自以 \(c_j\) 为心。由 \(r_j\le3r,\ r\le r_j+2T\) 得 \(\mu_j\le3\mu,\ \mu\le 3(T/t_j)\mu_j\)。三角不等式给
\[
          \|\sqrt\mu V\|_2+\|(\sqrt\mu k)^{-1}\partial_e V\|_2\le C N .
\]

使用 785 §六以 \(c\) 为心的同一个 \(X\)，令 \(h=|m|>0\)。它满足 \(|X|\le2/\mu,\ |P_{n^\perp}X|\le2,\ X\cdot(n-d)=h-\mu\)。在 \(H\cap\Pi\) 的边界只有**总和** \(\Im\bar p V\) 有零迹。对总和一次分部后将 \(V_j\) 逐项拆开，得到
\[
 \begin{split}
 h\int\Re(\bar p V)
  =\sum_j\int &(\mu+X\cdot(n-n_j))\Re(\bar p V_j)\\
   &-k^{-1}(\operatorname{div}_\Pi X-X\cdot n_j/r_j)\Im(\bar p V_j)\\
   &+(kr_j)^{-1}\Im\big[\bar p\{(X\cdot n_j)\mathcal D_j-
                                    X\cdot\nabla_{S^2}V_j\}\big].
 \end{split}                                                         \tag{2}
\]
每行积分都在同一截面上。核对前三项，有
\[
 \begin{gathered}
 |n-n_j|\le4\mu,\quad |X\cdot(n-n_j)|\le24\mu,\quad
 |P_{n_j^\perp}X|\le10,\quad |X\cdot n_j|\le6/\mu_j,\\
 |\operatorname{div}_\Pi X-X\cdot n_j/r_j|
      \le \mu/r+|X|\frac{|c-c_j|}{r r_j}\le7/r_j .
 \end{gathered}
\]
第二项用 \(n\cdot(n-n_j)=|n-n_j|^2/2\)。末式用球反演的距离恒等式。故第一行由 \(\sqrt\mu V_j\) 控制，第二行用 \(1/(k r_j)=\mu_j/(k t_j)\)，第三行对 \(\mathcal D_j\) 和角导分别用相反权重。结论为 \(h|\int\Re(\bar pV)|\le C N\sqrt A\)。再用 785 §三的真实零净流，得 \(h A\le C(N\sqrt A+N^2)\)，即所需界。各小球不要求单独对应物理试验。

## 三　从局部实场构造小球

取 \(l=\delta/64\)。以尺度 \(\delta/64\) 的光滑非负核卷积 \(\{\operatorname{dist}(x,I)<\delta/4\}\) 的示性函数得 \(\chi\)。内侧恒一。于是
\(F=(-\Delta-k^2)((1-\chi)V)\) 支于宽度 \(2l\) 的过渡带。以半径 \(l\) 球有限有界重叠覆盖（取极大分离点集），中心在过渡带；分割 \(F=\sum F_j\)。球心数至多 \(C(1+D/\delta)^3\)。令 \(R_j=2l,\ V_j=\Phi_k*F_j\)，有 \(t_j\ge8R_j\)。由出射唯一性，在平面附近得到所需分解。

在内源球和两倍球之间有
\[
  \|V_j\|_{L^2(\partial B_{2l})}
                  \le C l^{3/2}\min(1,(kl)^{-1})\|F_j\|_2.
\]
缩放为半径一至二，低频由有界核。高频在源变量乘光滑截止，支于半径 \(3/2\) 内。算子乘自身伴随后的相位 \(|x-y|-|x'-y|\) 对 \(y\) 的梯度长度至少 \(c|x-x'|\)。因由 \(y\) 向半径二球的射线交点关于方向一致 Lipschitz，所有高导数差也为 \(O(|x-x'|)\)。重复分部后核至多 \(C_N(1+kl|x-x'|)^{-N}\)，球面 Schur 估计及开方给结论。交换子和半径 \(2l\) 球内的 Caccioppoli 估计给
\(\|F_j\|_2\le C l^{-1}(k+l^{-1})\|V\|_{L^2(B_{2l}(c_j))}\)。所以 \(M_j\le C l^{-1}\|V\|_{L^2(B_{2l}(c_j))}^2\)。球均在 (1) 的带内，重叠有界。取 \(T=2(D+\delta)\)，中心 \(c\) 在 \(I\) 最近点向下的垂线上。用 \(T/t_j\le C(1+D/\delta)\) 和球数作 Cauchy 即得 (1)。

两条独立 AI 反查了 784–785 的角导符号、系数及平面零延拓。785 使用 642 的单次常数时按其规定取球心在两件闭包交内并按直径归一。以上局部版本是新增纸笔推导，尚无独立全链复核。
