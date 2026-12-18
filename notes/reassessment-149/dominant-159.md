# 第 159 轮　占优原子的差室投影与真空重叠下界

[第 156 轮的原子代价](witness-156.md) · [第 149 轮测度核](filters.md) · [第 30 轮方向能量](../audit-20261212/round-thirty-audit.md) · [第 29 轮重叠和口袋](../audit-20261212/round-twenty-nine-glue.md)

## 1　结果

固定不同的原题三维光滑声软体 \(D_1,D_2\)，不限制包含关系，真空、全复远幅。只在本稿将坐标乘以原波数 \(k\)，使波数为一。写 \(p_\omega(x)=e^{i\omega\cdot x}\)。\(K\) 为[方向测度核](filters.md)。为检验它允许同一有限测度整入射
\[
  P=\int p_\omega\,d\mu(\omega),\qquad
  \mu=\delta_d+\eta\ne0,\qquad \rho=\|\eta\|_{\rm TV}\le1.       \tag{1}
\]
\(\rho=0\) 就是原题，\(\rho<1\) 给 \(|P|\ge1-\rho\)。下面**包括 \(\rho=1\)**，无需 \(P\) 处处非零。总场为 \(U_i=P+s_i\)，\(s_i\) 是各自的真实出射修正。\(G\) 为两外域的无界公共分支，\(\mathcal P\) 为全部有界公共分支之并。取
\[
   K_*= (\bar D_1\cap\bar D_2)\cup\overline{\mathcal P},\quad
   c=\operatorname{cap}K_*,\quad
   \bar D_1\cup\bar D_2\subset B_R,\quad R\ge1.
\]
容量按单位球为一，故 \(c\) 等于原坐标的容量乘 \(k\)。

**定理。** 若 \(\mu\in K\)，在任一侧任一非空差室 \(\Omega\) 上，令 \(\Pi\) 投到 \(\Omega\) 的整个频率一 Dirichlet 空间，\(Q=1-\Pi\)，则
\[
 \begin{aligned}
 \sqrt{1+\tau_d}\,\|Q s_i\|_{L^2(\Omega)}
   &\ge \sqrt{|\Omega|}\left(1-\rho+\gamma_R
                  \int|\omega-d|^2\,d|\eta|(\omega)\right),\\
 \|P\|_{L^2(B_{R+2})}&\le A_R\|Q s_i\|_{L^2(\Omega)} .
 \end{aligned}                                                       \tag{2}
\]
\[
                1\le (1+A_R)(C_R\sqrt c+D c).                        \tag{3}
\]
其中 \(\tau_d<1\) 只用差室本征空间，\(\gamma_R>0,A_R,C_R,D\) 在 §§2–4 显式给出。即使 \(\eta\) 几乎抵消主原子，第二行仍将**整个入射**与出射修正的正交余量按比例比较。式 (3) 完全去掉未测场，固定外包尺度下，若其右边小于一，则每个非零 \(\mu\in K\) 的每个原子均严格小于总变差的一半。特别地[第 156 轮式 (2)](witness-156.md) 对每个方向的代价都等于一。§5 另给不要求小重叠的单件层势检验。

第 29 轮对纯单束的 \(12/25\) 下界不依赖 \(R\)，在纯束时应优先用它。本稿的增量是完整投影和对**一个原子至少占一半总变差**的统一排除，未排掉一般不同对上的单原子。没有把方向变化当作新增实验。

## 2　不损失主原子的投影

差室是 \(X_i\setminus\bar G\) 的开连通分支，\(X_i=\mathbb R^3\setminus\bar D_i\)。不同对至少有一个差室。若匹配，按[第 149 轮 §2](filters.md)有 \(U_i|_\Omega\in E=\ker(-\Delta^D_\Omega-1)\)，且非零。此处也可直接用零迹截断和唯一延拓，整个入射若是出射解则恒零。写 \(V=|\Omega|\)。只用第一本征值的 Faber–Krahn 界
\[
                         V\ge V_0=4\pi^4/3 .
\]
不要求两实相独立。以下在 \(L^2(\Omega;\mathbb C)\) 取第一槽线性，记
\[
  T:E\to L^2(\Omega),\quad Tf=-i\partial_d f,\quad
  \tau_d=\|T\|^2,\qquad Bf=(Qf,T^*f).
\]
对 \(f,g\in E\)，交叉以 \((d\cdot x)g,(d\cdot x)f\) 测试并分部得 \(\langle\partial_d f,g\rangle=0\)。每个非零 \(f\) 满足 \(\|\partial_d f\|<\|\nabla f\|=\|f\|\)，否则补零后横向导数全为零，和紧支非零矛盾。有限维给 \(\tau_d<1\)，且
\[
 B\Pi=0,\qquad \|Bf\|\le\sqrt{1+\tau_d}\|Qf\|,\qquad
 T^*p_\omega=(d\cdot\omega)\Pi p_\omega .
\]
末式只对零迹模态分部，得到
\[
    \|Bp_\omega\|^2=V-(1-(d\cdot\omega)^2)\|\Pi p_\omega\|^2,
        \qquad \|Bp_d\|^2=V.                                      \tag{4}
\]
因而对 \(Bs_i=-BP\) 直接用三角不等式已有 \((1-\rho)\sqrt V\) 下界。关键是剩余项也经同一个 \(B\) 处理。若先用纯束的 \(\|Qp_d\|\) 下界再扣掉 \(\rho\sqrt V\)，会在 \(\rho\) 接近一时失效。

### 两个方向的严格区分

给出只依赖包围球的间隙。先取 \(B_R\) 邻域内满足 \(\partial_e L=i\beta L\) 的光滑函数 \(L\)，其中 \(e\) 是单位方向，\(\beta\) 为实数。下面证明
\[
       \|L\|\le\sqrt{1+4R^2(1+\beta^2)}\,\|QL\|.                   \tag{5}
\]
令 \(f=\Pi L\)。对 \((e\cdot x)L\bar f\) 作 \(e\) 向分部，取实部，
\[
 0=\|f\|^2+\Re\int (e\cdot x)L\overline{(\partial_e-i\beta)f}
  =\tfrac12\|f\|^2+\Re\int(e\cdot x)QL\overline{(\partial_e-i\beta)f}.
\]
用 \(\partial_e f\perp f\) 即得 (5)。特别对 \(p_\omega-\xi p_d,\ |\xi|=1\)，取同时垂直于两个方向的 \(e\)，有 \(\beta=0\)。

设
\[
 a=\min\{\pi/2,\ V_0/[4\pi R^2(2R/\pi+2)]\},\quad
 \gamma_R=\frac{a^2}{\pi^2(1+4R^2)},\qquad
 H_d(\omega)=V^{-1}\langle Bp_\omega,Bp_d\rangle .
\]
则
\[
                    |H_d(\omega)|\le1-\gamma_R|\omega-d|^2.         \tag{6}
\]
确实，令 \(t=|\omega-d|>0\)，在 \(B_R\) 内相位 \((\omega-d)\cdot x-\arg\xi\) 距 \(2\pi\mathbb Z\) 小于 \(at\) 的部分含于至多 \(2R/\pi+2\) 个厚 \(2a\) 的平板内，体积至多 \(V_0/2\)。其余部分 \(|p_\omega-\xi p_d|\ge2at/\pi\)。故
\[
  2V(1-|H_d(\omega)|)\ge\min_{|\xi|=1}\|B(p_\omega-\xi p_d)\|^2
                    \ge\frac{2Va^2t^2}{\pi^2(1+4R^2)}
\]
由 (4)、(5) 得到。特别在反足点也有严格损失。以 \(w_d=B^*Bp_d=Qp_d+T\Pi p_d\) 检验，记 \(m_2=\int|\omega-d|^2\,d|\eta|\)，则
\[
 -\Re\langle s_i,w_d\rangle=\Re\langle P,w_d\rangle
             \ge V(1-\rho+\gamma_R m_2).                            \tag{7}
\]
这给 (2) 第一行。\(H_d\) 是对整入射的函数，尚未减去出射修正，不能直接当成第 156 轮的核见证。

## 3　接近完全抵消时仍控制整个入射

记 \(r=R+2,\ b=|B_r|\)。把 \(P\) 写成
\[
  P=L+Z,\qquad L=p_d(u+v\cdot x),\quad
      u=1+\eta(S^2),\quad v=i\int(\omega-d)\,d\eta .
\]
实指数的二阶余项给 \(\|Z\|_{L^2(B_r)}\le\sqrt b\,r^2 m_2/2\)。由 (6)–(7) 的入射一侧，直接用 \(\|BP\|\le\sqrt2\|QP\|\)，故
\[
          \|Z\|_{L^2(B_r)}\le J\|QP\|,\qquad
           J=\frac{\sqrt{2b}\,r^2}{2\gamma_R\sqrt{V_0}} .
\]
在三维中取 \(e\) 同时垂直 \(\Re v,\Im v\)，则 (5) 适用于 \(L\) 且 \(|\beta|\le1\)。最后把一次多项式的室内范数传回固定球。设
\[
   \epsilon=\min\{1/2,V_0/(16\sqrt2\pi r^3)\},\quad
   M=\sup_{B_r}|u+v\cdot x|.
\]
若 \(|v|<M/(4r)\)，则整球上模长至少 \(M/2\)。否则实虚某一行的梯度模长至少 \(M/(4\sqrt2 r)\)，模长低于 \(\epsilon M\) 的点全在厚度不超过 \(8\sqrt2 r\epsilon\) 的平板里，体积至多 \(V_0/2\)（\(M=0\) 直接略过）。因此
\[
 \|P\|_{L^2(B_r)}\le A_R\|QP\|_{L^2(\Omega)},\qquad
 A_R=J+\epsilon^{-1}\sqrt{2b/V_0}\sqrt{1+8R^2}(1+J).                \tag{8}
\]
这个不等式只用 (1)、室的尺度和零迹本征空间，未要求已经匹配。匹配时 \(QP=-Qs_i\) 给 (2) 第二行。这里控制了抵消后的场本身。用 \(1-\rho\) 控制整入射的上界则连 \(\delta_d-\delta_{-d}\) 都会出错。

## 4　用口袋和重叠的容量直接控制真实出射项

这里给出 (3) 的独立估计，不对两个 \(U_i\) 分别假设先验界。把 \(U_i\) 向各自实体补零，写 \(u_i\)；把 \(G\) 上共同场向外补零写 \(u_G\)。令
\[
  W=u_1+u_2-u_G,\qquad
  N=\max_i\|u_i\|_{L^2(B_r)}>0,\qquad \sigma=(\Delta+1)W .
\]
\(u_G\) 的延零在每个固定球内属于 \(H^1\)，实虚部按非零小阈值截断再取极限即可，因为共同场在 \(\partial G\) 连续取零。其一阶导数就是相应限制的补零。\(\sigma\) 支于 \(K_*\)。在其外每点属于至少一个 \(X_i\)，附近没有口袋，在该小球 \(W\) 正是 \(U_i\)。在 \(\mathcal P\) 内 \(W\) 却是**两支之和**。以下用容量控制这个区别。

令 \(B'=B_{R+1}\)。在单件真实弱方程中以 \(\theta^2 u_i\) 测试，\(\theta\) 在 \(B'\) 为一，向 \(\partial B_r\) 线性降到零，则
\[
 \|\nabla(\theta u_i)\|_2^2=\int(\theta^2+|\nabla\theta|^2)|u_i|^2
               \le2N^2,\qquad \|W\|_{H^1(B')}\le3\sqrt3 N .          \tag{9}
\]
采用 \(\|v\|_6\le C_S\|\nabla v\|_2\)，可取 \(C_S=4\)。例如对 \(g=|v|^4\) 沿三个坐标轴分别以上下游整线的 \(|\partial_j g|\) 积分控制，三式开平方相乘后对三个坐标依次用 Cauchy，得到 \(\|g\|_{3/2}\le\prod_j\|\partial_jg\|_1^{1/3}\)。再用 Hölder 即得。这给 \(\|u_i\|_{L^6(B')}\le C_S\sqrt2 N\)。由容量的能量定义，在 \(K_*\) 邻域为一的紧支截断 \(\zeta\) 可取 \(\|\nabla\zeta\|_2\le\sqrt{4\pi(c+o(1))}\)，故 \(|\mathcal P|^{1/3}\le4\pi C_S^2 c\)。于是
\[
           \|1_{\mathcal P}u_i\|_2\le D cN,\qquad
                         D=4\pi\sqrt2 C_S^3.                         \tag{10}
\]

### 一个对偶估计

取 \(\Phi(x)=e^{i|x|}/(4\pi |x|)\)，满足 \((\Delta+1)\Phi=-\delta_0\)。\(W-P\) 在无穷远出射，故 \(W-P=-\Phi*\sigma\)，因为差为整空间出射齐次解。对 \(f\in C_c^\infty(B_r),\ \|f\|_2=1\)，置 \(z=\Phi*f\)。写
\[
 L_0=\sqrt{2r/(4\pi)},\qquad
 L_1=\|(1+|x|)/(4\pi|x|^2)\|_{L^{6/5}(B_{2r})}.
\]
则 \(\|z\|_{L^\infty(B')}\le L_0\)，\(\|\nabla z\|_{L^3(B')}\le L_1\)，直接用 Cauchy 及截断核 Young 不等式。令 \(\chi=\zeta\chi_0\)，其中 \(\chi_0\) 在 \(B_R\) 为一，向 \(\partial B'\) 降到零，\(0\le\chi_0\le1,\ |\nabla\chi_0|\le2\)。因 \(K_*\Subset B_R\)，用支撑性和 (9) 得双线性配对的界
\[
 \begin{aligned}
 \left|\int_{B_r}(W-P)f\right|
 &=|\langle\sigma,\chi z\rangle|\le3\sqrt3 N\|\chi z\|_{H^1(B')} ,\\
 \|\chi z\|_{H^1(B')}&\le
       [(1+3 C_S b^{1/3})L_0+C_S L_1]\|\nabla\zeta\|_2.
 \end{aligned}
\]
第二行的 \(b^{1/3}\) 来自 \(\|\zeta\|_{L^2(B')}\le b^{1/3}\|\zeta\|_6\)，乘 \(\nabla z\) 的一项用 \(6,3\) 两指数。取截断极限再对 \(f\) 取上确界，
\[
   \|W-P\|_{L^2(B_r)}\le C_R\sqrt c N,\qquad
     C_R=3\sqrt{12\pi}[(1+3 C_S b^{1/3})L_0+C_S L_1].            \tag{11}
\]
只用了合并源的支撑、一阶弱范数和真实辐射号。没有给非光滑口袋假设法导密度或正则边界。

### 回到单侧实际场

在 \(X_i\) 内 \(U_i=W-1_{\mathcal P}u_{3-i}\) 几乎处处。由 (10)–(11) 置 \(Z_c=C_R\sqrt c+Dc\)，便有
\[
 \|s_i\|_{L^2(B_r\cap X_i)}\le Z_c N,\qquad
             N\le\|P\|_{L^2(B_r)}+Z_c N .                          \tag{12}
\]
因而 \(Z_c<1\) 时已得到 \(Z_c/(1-Z_c)\) 倍整入射的真实散射上界。任取一侧的一个差室代入 (8)，即 \(N\le(1+A_R)Z_cN\)，证明 (3)。若没有口袋可删去 \(Dc\)。这一推导允许 \(D_1,D_2\) 各自很复杂，没有要求其中任何一件容量小、星形、无内共振或散射预解式一致受控。

### 改用差室模长，容量损失降到一次

在 (3)、(12) 中，\(c<1\) 时还可取
\[
           Z'_c=\frac{7c}{1-c}\sqrt{4\pi r}
                        +3\sqrt{4\pi/3}\ c^{3/2}.                   \tag{12a}
\]
这里要额外使用可达相切排除。设 \(v_i=u_i-u_G\)，即各自全部差室的场补零，\(M=\max_i\|v_i\|_\infty\)。令 \(\mathcal L=\Delta+1\)。按[第 29 轮 §2](../audit-20261212/round-twenty-nine-glue.md) 的非负次解延零，对每个单位复数 \(\alpha\)，
\(\mathcal L(|v_i|+\Re(\alpha v_i))\ge0\)。于是 \(\mathcal L v_i\) 为复测度，\(|\mathcal L v_i|\le\mathcal L|v_i|\)（取相反相位，再用可数稠密相位）。对 \(u_G\) 同理。
有更局部的支配
\[
       |\sigma|\le\mathcal L(|v_1|+|v_2|).                          \tag{12b}
\]
在填充体内部 \(W=v_1+v_2\)，在 \(G\) 内 \(\sigma=0\)。余下的 \(\partial G\) 上，避开两张真壁公共点后 \(W\) 局部就是一个真解。这些公共点至多为有限条横交闭圈，依[第 15 轮 §§2–3](../audit-20261212/round-fifteen-patch.md) 的接触论证。此处只需一个在 \(G\) 不恒零的实相，故即使 \(\rho=1\) 也适用。该相在各自连通外域均非平凡，光滑 Dirichlet 壁的有限阶结论按同一调和提升应用，薄缝差商及同向接触沿壁传播与入射无关。最后 \(\sigma=\mathcal L(v_1+v_2+u_G)\) 为测度，沿圈无质量。确实以任一光滑测试乘半径 \(\epsilon\) 的圈管截断，梯度项至多为 \(O(\epsilon^{-1})O(\epsilon^2)\)，因为固定两场梯度有界。令 \(\epsilon\to0\) 即得限制测度为零。得 (12b)。

令 \(\nu=|\sigma|/(4\pi),\ S_*=\nu(\mathbb R^3),\ Q_* = |x|^{-1}*\nu\)。对半径 \(t\) 的截断作同样一阶估计，上述各正测度 \(\mathcal L|v_i|\) 在小球的质量为 \(O(t^2)\)，常数可依赖固定解。故 \(Q_*\) 连续。取 \(g(x)=(|x|^{-1}-1)_+\)，有 \(\Delta g=4\pi(\sigma_1-\delta_0)\)，\(\sigma_1\) 是单位球面概率测度，\(\int g=2\pi/3\)。由 (12b)，先卷积正规化再取极限，
\[
       Q_*\le S_*+g*\nu\le S_*+\tfrac73 M.
\]
事实上 \(g*\nu\le(\Delta g+g)*(|v_1|+|v_2|)/(4\pi)\)，丢去原点负项即得。容量能量原理给 \(S_*^2\le c\int Q_*\,d\nu\)，故 \(S_*\le 7c M/[3(1-c)]\)。

四维次调和函数 \(e^t|v_i(x)|\) 在单位球的均值不等式及 Cauchy 给
\[
     M\le\frac{2e\sqrt{4\pi/3}}{\pi^2/2}N<3N .
\]
按径向递减重排，任意平移的 \(1/|x|\) 在 \(B_r\) 的二范数至多 \(\sqrt{4\pi r}\)，故 \(\|W-P\|_{L^2(B_r)}\le\sqrt{4\pi r} S_*\)。口袋内直接用 \(M\sqrt{|\mathcal P|}\)，再用等容量不等式 \( |\mathcal P|\le 4\pi c^3/3\)，得到 (12a)。这个改进仍不认同两支。

**离开完全抵消的无尺度补充。** 若 \(\rho<1\)，还可直接沿用[第 29 轮 §§2–3](../audit-20261212/round-twenty-nine-glue.md) 的配平核，得
\[
                  c>\frac{12}{25}\frac{1-\rho}{1+\rho}.             \tag{12c}
\]
为核对常数，记 \(\xi=(1-\rho)/(1+\rho)\)。先将全场除以 \(1+\rho\)，则原证明的入射模上界一不变。下界换为 \(\xi\)，故该文 \(Q\ge\xi\) 于填充体外壁、由超调和性亦于填充体内。两实相仍独立，因沿 \(d\) 取相应实投影到主波最大值的远点列，余项模严格小于一。原证明 \(S\ge 2^{1/3}\pi\) 改为 \(S\ge 2^{1/3}\pi\xi\)。若 \(c\le(12/25)\xi\)，把该文 (2) 乘以 \(\xi\)，其中 \(3.958\) 换成 \(3.958\xi\)，口袋等体积半径至多 \(c\le12/25\)，右侧不超过原文在 \(12/25\) 的上界，左侧至少 \(25/12\)，照旧矛盾。这个直接推论在 \(\rho\to1\) 失去全部余量，(8) 与 (12a) 才提供端点控制。

## 5　固定单壁可独立验算的检验

这里不限制 \(c\)。选一个差室和所属侧 \(D=D_i\)，在实际壁 \(\Sigma=\partial D\) 用指向外域法向 \(n\)。令 \(q_\omega=\partial_n U_i(\cdot,\omega)\)，\(q_\mu=\int q_\omega\,d\mu\)。对 \(w\in E^\perp\) 取
\[
     Z_w(y)=\int_\Omega\Phi(x-y)\bar w(x)\,dx,
          \qquad h(\omega)=\langle p_\omega,w\rangle .
\]
\(Z_w\in L^2(\Sigma)\)，因核平方在有界三维集可积。单层表示 \(s_i=-\mathcal S q_\mu\) 给必要条件
\[
       \int h\,d\mu=\int_\Sigma q_\mu Z_w .                         \tag{13}
\]
取 \(w=w_d\) 时，左边实部至少为 (7) 右侧。以下给无需预先知道 \(q_\mu\) 的上界。

**直接的几何压力界。** 若关于 \(z_0\) 严格星形，令 \(Y_0=y-z_0\)，\(a=Y_0\cdot n>0\)，\(M=Y_0\cdot\nabla+1-i|Y_0|\)，\(y_T=Y_0-a n\)，并设
\[
 \begin{aligned}
 b_\omega&=y_T\cdot\nabla_T p_\omega+(1-i|Y_0|)p_\omega,\qquad
 q^0_\omega=Mp_\omega/a ,\\
 r_\omega^2&=\int_\Sigma \big[|b_\omega|^2/a
                         -a(|p_\omega|^2-|\nabla_T p_\omega|^2)\big]\,dS .
 \end{aligned}
\]
则 \(\|\sqrt a(q_\omega-q^0_\omega)\|_2\le r_\omega\)。确实，对出射散射场 \(s_\omega\) 用[第 24 轮 §1 的乘子](../audit-20261212/round-twenty-four-count.md)。无穷远通量为零，壁上按实体法向的通量非正。记 \(z=\partial_n s_\omega\)，壁值 \(-p_\omega\)，即
\[
 \int_\Sigma \big[a(|z|^2+|p_\omega|^2-|\nabla_T p_\omega|^2)
                         -2\Re(\bar b_\omega z)\big]\,dS\le0 .
\]
平方配齐后加回入射法导就是所需界。对任一试验 \(g\in L^2(\Sigma)\) 用壁单层算子 \(S\) 定义
\[
 Y=Z_w-Sg,\quad
 H(\omega)=h(\omega)-\int_\Sigma g p_\omega-\int_\Sigma q^0_\omega Y,
       \qquad e(\omega)=r_\omega\|Y/\sqrt a\|_2 .
\]
这里 \(S q_\omega=p_\omega\) 来自真零迹，\(S\) 核双线性对称。故 (13) 强制
\[
     |H(d)|\le e(d)+\rho\sup_\omega(|H(\omega)|+e(\omega)).         \tag{14}
\]
全部量在给定几何上都有明确积分式，可直接取 \(g=0\) 或以近似解减少余项。若选用同一入射的已知完整远幅，还可从 \(Y\) 中再扣 \(\sum_j c_j e^{-i\beta_j\cdot y}\)，按扣除后的 \(Y\) 重算 \(H,e\)，并把左端改为 \(|H(d)+4\pi\sum_j c_j A_\mu(\beta_j)|\)，因为这些矩恰给 \(-4\pi\) 倍真实远幅。未声称有限方向无误差地恢复整片压力。

**一般光滑壁。** 若不星形，不用 \(a\)。以 \(\mathcal A=\tfrac12 I+K'-iS\) 代替 \(S\)，其中 \(K'\) 是单层的平均法导算子。由内侧跳跃关系
\[
               \mathcal A q_\omega=(\partial_n-i)p_\omega=:f_\omega.
\]
因为 \(\mathcal S q_\omega\) 在实体内正是整入射，这一步无需内 Dirichlet 唯一性。\(\mathcal A\) 在 \(L^2(\Sigma)\) 可逆。两核均为 \(O(|x-y|^{-1})\)，截去对角条带的余项按 Schur 估计趋零，故为恒等倍加紧。若右端零，内侧单层满足齐次阻抗条件，Green 公式虚部给零迹，再由零法导给内解零，外侧出射唯一性和法导跳跃给原密度零。参见[组合层及跳跃约定](../relative-factorization.md)。

取任一已验上界 \(C\ge\|\mathcal A^{-1}\|\)，将 (14) 中的量改为
\[
  Y=Z_w-\mathcal A^{\mathsf T}g,\quad H(\omega)=h(\omega)-\int_\Sigma g f_\omega,
  \qquad e(\omega)= C\|f_\omega\|_2\|Y\|_2 .
\]
转置用双线性配对。同一证明给 (14)。可取 \(\mathcal A_N=I/2+\)有限秩核，给出 \(C_N\ge\|\mathcal A_N^{-1}\|\)，按核差的绝对行列积分给 \(\varepsilon_N\ge\|\mathcal A_N-\mathcal A\|\)。若 \(C_N\varepsilon_N<1\)，则 \(C=C_N/(1-C_N\varepsilon_N)\) 有效。可先连续截掉对角，再用有限可分和一致逼近，故存在这种检验。有限秩逆只在核的行列向量张成空间上算矩阵，正交补上取二倍恒等。未给任意输入曲面的自动积分算法。

对于指定 \(\rho<1\)，允许用所有差室试验的有限和，先加各 \(H\)，误差 \(e\) 逐项相加。若不存在 \(\|\eta\|\le\rho\) 的 (1) 匹配，则[第 156 轮式 (2)](witness-156.md)与[第 149 轮 §2](filters.md)给某个这样的总场测试，其在 \(d\) 处模严格大于其上确界的 \(\rho\) 倍。这里允许整室 \(w\in E^\perp\)，因为小球正交测试补零后也属于该类。取 \(g\) 逼近逆转置解，(14) 的误差一致趋零，严格违反终能保留。这个完备性沿用已有对偶论证，新增的是检验实际出射项时可带入的显式误差。

## 6　失败测试及止步处

* 若去掉占优条件，即使 \(R\) 固定，(3) 类的正下界也会失败。取波数一，同心内球半径 \(a\downarrow0\)，外球半径 \(a+\pi\)，整入射 \(j_0(r)=\sin r/r\) 为常球面概率密度所生。外域总场 \(e^{-ia}\sin(r-a)/r\) 的入射型径向项与 \(j_0\) 相同，差为纯出射，且两壁严格取零。两球确实同测，重叠容量 \(a\to0\)，\(R=4\) 可固定。这个例子还说明仅有整个入射与径向解的局部接近不足以给 (8)。
* (3) 的常数损失很大。若 \(R\) 也趋于无穷，(6) 的平板面积界和 (8) 的一次多项式传递均无统一余量。一般重叠时，(14) 允许真实出射修正补足 (7) 的负投影，尚无独立理由强制 (14) 失败。
* 下一步可在 \(R\) 很大时，寻找差室内一块固定大小的窗口，使压缩后的两个方向仍有统一的分离量。直接截断 (5) 会产生测试函数的导数项，也会失去整室所用的导数正交，不能预设这一局部版本成立。
